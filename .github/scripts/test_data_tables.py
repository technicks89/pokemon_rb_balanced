#!/usr/bin/env python3
"""Checks on the game data tables, read straight from the assembly (no ROM or emulator needed).

- The type chart lists each (attacking type, defending type) pair once, because the battle code
  multiplies every matching entry, and has the Steel, Dark and Fairy matchups.
- Every Pokémon's level-up learnset is sorted by level, because the code that gives a new Pokémon
  its moves stops at the first entry above its level.
- The Hard mode level caps (HardLevelCaps) rise with each badge.
- Pick Starter mode: a Bulbasaur/Charmander/Squirtle-line pick gets the rival's usual Red/Blue
  counter starter (PickStarterRivalCounters), and none of the other counters
  (PickStarterRivalCounterPicks) is already in one of the rival's teams.
- Version exclusives in the wild (data/wild, with each version's IF DEF blocks applied): Red and
  Blue keep their own exclusives; Green has every exclusive line of both, plus FARFETCH'D,
  LICKITUNG, MR. MIME and JYNX, and none of the PONYTA, KOFFING, GRIMER and TANGELA lines.
- In-game trades: Green's trades give the lines it can't catch, Red and Blue's give Green's four.

Run: python3 -m unittest discover -s .github/scripts -p 'test_*.py'
"""

import collections
import glob
import os
import re
import unittest

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
VERSIONS = ('RED', 'BLUE', 'GREEN')

# The classic version exclusives, by evolution line (first stage first)
RED_ONLY = [('EKANS', 'ARBOK'), ('ODDISH', 'GLOOM', 'VILEPLUME'), ('MANKEY', 'PRIMEAPE'),
            ('GROWLITHE', 'ARCANINE'), ('SCYTHER',), ('ELECTABUZZ',)]
BLUE_ONLY = [('SANDSHREW', 'SANDSLASH'), ('VULPIX', 'NINETALES'), ('BELLSPROUT', 'WEEPINBELL', 'VICTREEBEL'),
             ('MEOWTH', 'PERSIAN'), ('MAGMAR',), ('PINSIR',)]
# Green: wild instead of trade-only, and trade-only instead of wild
GREEN_WILD = {'FARFETCHD', 'LICKITUNG', 'MR_MIME', 'JYNX'}
GREEN_TRADE_ONLY = [('PONYTA', 'RAPIDASH'), ('KOFFING', 'WEEZING'), ('GRIMER', 'MUK'), ('TANGELA',)]


def read(path):
    with open(os.path.join(ROOT, path), encoding='utf-8') as f:
        return f.read()


def version_lines(text, version):
    """The lines rgbasm assembles for a version (RED, BLUE or GREEN): applies
    IF DEF(_X) / ELIF DEF(_X) / ELSE / ENDC blocks. Comments are stripped."""
    out, stack = [], []  # per open IF: [this branch is taken, a branch was taken]
    for line in text.splitlines():
        s = line.split(';')[0].strip()
        m = re.match(r'(IF|ELIF)\s+DEF\(_(\w+)\)$', s)
        if m and m.group(1) == 'IF':
            hit = m.group(2) == version
            stack.append([hit, hit])
        elif m:
            hit = not stack[-1][1] and m.group(2) == version
            stack[-1] = [hit, stack[-1][1] or hit]
        elif s == 'ELSE':
            stack[-1] = [not stack[-1][1], True]
        elif s == 'ENDC':
            stack.pop()
        elif all(taken for taken, _ in stack):
            out.append(s)
    return out


def wild_species(version):
    """Every species in a version's grass, water and Super Rod tables."""
    species = set()
    for path in glob.glob(os.path.join(ROOT, 'data/wild/maps/*.asm')):
        with open(path, encoding='utf-8') as f:
            for line in version_lines(f.read(), version):
                m = re.match(r'db\s+\d+,\s*(\w+)$', line)
                if m:
                    species.add(m.group(1))
    for line in version_lines(read('data/wild/super_rod.asm'), version):
        if line.startswith('db '):
            species.update(p.strip() for p in line[3:].split(',')[1::2])  # map, then species/level pairs
    return species


def trade_species(version):
    """{species given: species received} for a version's in-game trades."""
    trades = {}
    for line in version_lines(read('data/events/trades.asm'), version):
        m = re.match(r'npctrade\s+(\w+),\s*(\w+),', line)
        if m:
            trades[m.group(1)] = m.group(2)
    return trades


def type_chart():
    return [m.groups() for m in re.finditer(
        r'^\s*db\s+(\w+),\s*(\w+),\s*(\w+)', read('data/types/type_matchups.asm'), re.MULTILINE)]


def learnsets():
    """{label: [(level, move), ...]} for every <Species>EvosMoves block."""
    sets, label, in_learnset = {}, None, False
    for line in read('data/pokemon/evos_moves.asm').splitlines():
        m = re.match(r'(\w+EvosMoves):', line)
        if m:
            label, in_learnset = m.group(1), False
            sets[label] = []
        elif label and line.strip().startswith('; Learnset'):
            in_learnset = True
        elif label and in_learnset:
            m = re.match(r'\s*db\s+(\d+),\s*(\w+)', line)
            if m:
                sets[label].append((int(m.group(1)), m.group(2)))
    return sets


def label_table(path, label):
    """The `db A, B` rows after `label:` up to `db -1`, as (A, B) pairs."""
    block = read(path).split(f'\n{label}:')[1].split('db -1')[0]
    return re.findall(r'^\s*db\s+(\w+),\s*(\w+)', block, re.MULTILINE)


class TypeChartTest(unittest.TestCase):
    def test_no_duplicate_pairs(self):
        counts = collections.Counter((a, d) for a, d, _ in type_chart())
        self.assertEqual([k for k, n in counts.items() if n > 1], [])

    def test_new_type_matchups(self):
        chart = {(a, d): e for a, d, e in type_chart()}
        self.assertEqual(chart[('FIGHTING', 'STEEL')], 'SUPER_EFFECTIVE')
        self.assertEqual(chart[('FLYING', 'STEEL')], 'NOT_VERY_EFFECTIVE')
        self.assertEqual(chart[('PSYCHIC_TYPE', 'DARK')], 'NO_EFFECT')
        self.assertEqual(chart[('DARK', 'GHOST')], 'SUPER_EFFECTIVE')
        self.assertEqual(chart[('FIGHTING', 'FAIRY')], 'NOT_VERY_EFFECTIVE')
        self.assertEqual(chart[('DRAGON', 'FAIRY')], 'NO_EFFECT')


class LearnsetTest(unittest.TestCase):
    def test_found_all_species(self):
        self.assertGreaterEqual(len(learnsets()), 151)

    def test_sorted_by_level(self):
        unsorted = [label for label, moves in learnsets().items()
                    if [lv for lv, _ in moves] != sorted(lv for lv, _ in moves)]
        self.assertEqual(unsorted, [])


class HardLevelCapTest(unittest.TestCase):
    def test_nine_increasing_caps(self):
        block = read('engine/battle/experience.asm').split('HardLevelCaps:')[1]
        caps = [int(m.group(1)) for m in re.finditer(r'^\tdb (\d+)', block, re.MULTILINE)][:9]
        self.assertEqual(len(caps), 9)
        self.assertEqual(caps, sorted(set(caps)))


class PickStarterRivalTest(unittest.TestCase):
    PATH = 'engine/menus/pick_starter.asm'

    def starters(self):
        """STARTER1-3 -> species (constants/pokemon_constants.asm)"""
        return dict(re.findall(r'DEF (STARTER\d) EQU (\w+)', read('constants/pokemon_constants.asm')))

    def test_starter_lines_keep_red_blue_counters(self):
        starters = self.starters()
        table = {starters.get(pick, pick): starters.get(rival, rival)
                 for pick, rival in label_table(self.PATH, 'PickStarterRivalCounters')}
        want = {}
        for line, rival in ((('BULBASAUR', 'IVYSAUR', 'VENUSAUR'), 'CHARMANDER'),
                            (('CHARMANDER', 'CHARMELEON', 'CHARIZARD'), 'SQUIRTLE'),
                            (('SQUIRTLE', 'WARTORTLE', 'BLASTOISE'), 'BULBASAUR')):
            want.update(dict.fromkeys(line, rival))
        self.assertEqual(table, want)

    def test_counters_not_already_in_rival_teams(self):
        parties = read('data/trainers/parties.asm')
        in_teams = set()
        for label in ('Rival1Data', 'Rival2Data', 'Rival3Data'):
            block = re.split(r'\n\w+Data:', parties.split(f'\n{label}:')[1])[0]
            block = '\n'.join(line.split(';')[0] for line in block.splitlines())
            in_teams |= set(re.findall(r'\b[A-Z][A-Z_]+\b', block))
        self.assertIn('PIDGEY', in_teams)
        starters = set(self.starters())
        counters = [species for species, _ in label_table(self.PATH, 'PickStarterRivalCounterPicks')
                    if species not in starters]
        self.assertTrue(counters)
        self.assertEqual([c for c in counters if c in in_teams], [])


class VersionExclusiveTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.wild = {v: wild_species(v) for v in VERSIONS}

    def test_red_and_blue_keep_their_exclusives(self):
        red_only = {s for line in RED_ONLY for s in line}
        blue_only = {s for line in BLUE_ONLY for s in line}
        self.assertEqual(sorted(self.wild['BLUE'] & red_only), [])
        self.assertEqual(sorted(self.wild['RED'] & blue_only), [])
        self.assertEqual([line[0] for line in RED_ONLY if line[0] not in self.wild['RED']], [])
        self.assertEqual([line[0] for line in BLUE_ONLY if line[0] not in self.wild['BLUE']], [])

    def test_green_has_both_versions_exclusive_lines(self):
        missing = [line[0] for line in RED_ONLY + BLUE_ONLY if line[0] not in self.wild['GREEN']]
        self.assertEqual(missing, [])

    def test_green_wild_swap(self):
        self.assertEqual(sorted(GREEN_WILD - self.wild['GREEN']), [])
        for version in ('RED', 'BLUE'):
            self.assertEqual(sorted(GREEN_WILD & self.wild[version]), [], version)
        trade_only = {s for line in GREEN_TRADE_ONLY for s in line}
        self.assertEqual(sorted(trade_only & self.wild['GREEN']), [])
        self.assertEqual([line[0] for line in GREEN_TRADE_ONLY[:3] if line[0] not in self.wild['RED']], [])

    def test_trades_give_what_the_version_cannot_catch(self):
        green = set(trade_species('GREEN').values())
        self.assertEqual([line for line in GREEN_TRADE_ONLY if not green & set(line)], [])
        for version in ('RED', 'BLUE'):
            got = set(trade_species(version).values())
            self.assertEqual(sorted(GREEN_WILD - got), [], version)


if __name__ == '__main__':
    unittest.main()
