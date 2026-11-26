#!/usr/bin/env python3
"""Unit tests for the CI scripts (no ROM or emulator needed).

Run: python3 -m unittest discover -s .github/scripts -p 'test_*.py'
"""

import os
import sys
import tempfile
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import check_warnings  # noqa: E402
import label_check  # noqa: E402
import compare_builds  # noqa: E402
import smoke_test  # noqa: E402
import test_data_tables  # noqa: E402


def syms(**extra):
    """A minimal symbol table with every saved range compare_builds expects."""
    s = {
        'wPlayerName': (0, 0xd158),
        'wMainDataStart': (0, 0xd300), 'wMainDataEnd': (0, 0xd310),
        'wSpriteDataStart': (0, 0xc100), 'wSpriteDataEnd': (0, 0xc200),
        'wPartyDataStart': (0, 0xd163), 'wPartyDataEnd': (0, 0xd170),
        'wBoxDataStart': (0, 0xda80), 'wBoxDataEnd': (0, 0xda90),
        'sGameData': (1, 0xa598),
    }
    s.update(extra)
    return s


class SaveLayoutTest(unittest.TestCase):
    def test_unchanged(self):
        base = syms(wA=(0, 0xd300), wB=(0, 0xd301))
        self.assertEqual(compare_builds.save_layout_changes(base, dict(base)), ([], []))

    def test_insert_and_shrink_padding_is_caught(self):
        # wNew inserted before wA; a later pad shrinks, so the range end stays
        base = syms(wA=(0, 0xd300), wB=(0, 0xd301), wC=(0, 0xd302))
        head = syms(wNew=(0, 0xd300), wA=(0, 0xd301), wB=(0, 0xd302), wC=(0, 0xd303))
        problems, _ = compare_builds.save_layout_changes(base, head)
        self.assertTrue(any('`wA` moved' in p for p in problems), problems)
        self.assertEqual(len(problems), 3)

    def test_rename_is_a_note(self):
        base = syms(wd472=(0, 0xd305))
        head = syms(wRivalCounterMon=(0, 0xd305))
        problems, notes = compare_builds.save_layout_changes(base, head)
        self.assertEqual(problems, [])
        self.assertTrue(any('renamed' in n for n in notes), notes)

    def test_removed_variable_is_a_problem(self):
        base = syms(wA=(0, 0xd300), wB=(0, 0xd301))
        head = syms(wA=(0, 0xd300))
        problems, _ = compare_builds.save_layout_changes(base, head)
        self.assertTrue(any('`wB`' in p and 'gone' in p for p in problems), problems)

    def test_moved_range_is_a_problem(self):
        base = syms()
        head = syms(wMainDataEnd=(0, 0xd311))
        problems, _ = compare_builds.save_layout_changes(base, head)
        self.assertTrue(any('wMainDataStart' in p for p in problems), problems)



class CheckWarningsTest(unittest.TestCase):
    def check(self, text):
        with tempfile.NamedTemporaryFile('w', suffix='.log', delete=False) as f:
            f.write(text)
        try:
            sys.argv = ['check_warnings.py', f.name]
            return check_warnings.main()
        finally:
            os.unlink(f.name)

    def test_clean_log_passes(self):
        self.assertEqual(self.check('rgbasm -o main_red.o main.asm\nrgbfix -v Pokemon_Red_Balanced.gbc\n'), 0)

    def test_new_warning_fails(self):
        self.assertEqual(self.check('warning: scripts/Foo.asm(12): [-Wobsolete]\n    deprecated\n'), 1)


class LabelCheckTest(unittest.TestCase):
    LABEL = 'save-layout-change'

    def ev(self, event, login, name=None):
        return {'event': event, 'actor': {'login': login}, 'label': {'name': name or self.LABEL}}

    def run_check(self, events, perms):
        return label_check.check(self.LABEL, events, lambda login: perms.get(login, 'none'))

    def test_maintainer_label_counts(self):
        ok, reason = self.run_check([self.ev('labeled', 'owner')], {'owner': 'admin'})
        self.assertTrue(ok)
        self.assertIn('@owner', reason)

    def test_triage_label_is_ignored(self):
        ok, reason = self.run_check([self.ev('labeled', 'helper')], {'helper': 'triage'})
        self.assertFalse(ok)
        self.assertIn('triage', reason)

    def test_last_labeler_decides(self):
        events = [self.ev('labeled', 'owner'), self.ev('unlabeled', 'owner'), self.ev('labeled', 'helper')]
        self.assertFalse(self.run_check(events, {'owner': 'admin', 'helper': 'read'})[0])
        events = [self.ev('labeled', 'helper'), self.ev('unlabeled', 'owner'), self.ev('labeled', 'owner')]
        self.assertTrue(self.run_check(events, {'owner': 'write', 'helper': 'read'})[0])

    def test_removed_label_does_not_count(self):
        events = [self.ev('labeled', 'owner'), self.ev('unlabeled', 'owner')]
        ok, reason = self.run_check(events, {'owner': 'admin'})
        self.assertFalse(ok)
        self.assertIn('not on this PR', reason)

    def test_other_labels_are_ignored(self):
        events = [self.ev('labeled', 'helper', 'bug'), self.ev('labeled', 'owner')]
        self.assertTrue(self.run_check(events, {'owner': 'maintain'})[0])
        self.assertFalse(self.run_check([self.ev('labeled', 'owner', 'bug')], {'owner': 'admin'})[0])


class VersionLinesTest(unittest.TestCase):
    TEXT = """\
\tdb 1, PIDGEY
IF DEF(_RED)
\tdb 2, EKANS
ELIF DEF(_BLUE)
\tdb 2, SANDSHREW
ELSE
\tdb 2, JYNX ; Green
ENDC
IF DEF(_GREEN)
\tdb 3, MR_MIME
ENDC
"""

    def test_each_version_gets_its_branch(self):
        species = {v: [line.split(', ')[1] for line in test_data_tables.version_lines(self.TEXT, v)]
                   for v in ('RED', 'BLUE', 'GREEN')}
        self.assertEqual(species, {'RED': ['PIDGEY', 'EKANS'], 'BLUE': ['PIDGEY', 'SANDSHREW'],
                                   'GREEN': ['PIDGEY', 'JYNX', 'MR_MIME']})


class RomVersionTest(unittest.TestCase):
    def test_reads_the_header_title(self):
        with tempfile.TemporaryDirectory() as d:
            rom = bytearray(0x150)
            rom[0x134:0x134 + 13] = b'POKEMON GREEN'
            with open(os.path.join(d, 'x.gbc'), 'wb') as f:
                f.write(rom)
            self.assertEqual(smoke_test.rom_version(os.path.join(d, 'x')), 'GREEN')


if __name__ == '__main__':
    unittest.main()
