#!/usr/bin/env python3
"""Headless smoke tests: play the start of the game in PyBoy.

Works for Red, Blue and Green; the version comes from the ROM header.

For each case: new game -> Oak stops you in the grass and takes you to his lab
-> take a Poké Ball from the table -> first rival battle -> rival leaves ->
talk to Oak.
- Normal and Hard: each ball gives its own starter, and the rival takes the
  ball of the starter that beats it (CHARMANDER -> SQUIRTLE -> BULBASAUR ->
  CHARMANDER), as in Red/Blue. He says nothing about the player's starter.
- Pick Starter: the picker must open in the intro, right after the mode is
  confirmed and before the boy/girl and name screens. Any ball in the lab
  then holds the picked Pokémon. Before the battle the rival comments on the
  pick and names the Pokémon he took: the usual counter starter for a
  BULBASAUR/CHARMANDER/SQUIRTLE pick, otherwise a type counter
  (PickStarterRivalCounterPicks), which he then uses in the battle. A
  legendary pick gets its own comment.
Two more Pick Starter cases cover the picker's list wrap (UP from the top
gives MEW) and paging (RIGHT moves a page).
- Boy/girl: the name screen offers the version's own default names (boy:
  RED, BLUE or GREEN; girl: FIRE, WATER or LEAF), and the choice is saved in
  wPlayerGender.
SELECT in the picker must cycle the preview: types, base stats, level-5 moves.
Highlighting a Pokémon that can't attack yet (MAGIKARP) must warn about it.
The debug ROM must reach its debug menu.

Usage: smoke_test.py ROM_PREFIX [DEBUG_ROM_PREFIX]
       (a prefix is the ROM path without .gbc; the .sym next to it is used)
Map, script and other IDs come from the .sym (constants/ci_exports.asm), so the
script can run from any directory. On failure a screenshot is saved to
smoke_test_failures/ (if Pillow is installed).
"""

import os
import re
import sys

from pyboy import PyBoy

FAIL_DIR = 'smoke_test_failures'

# The Poké Balls on Oak's table, left to right, and the Normal mode starter in each
BALLS = ['CHARMANDER', 'SQUIRTLE', 'BULBASAUR']
# The starter the rival takes against each starter line (as in Red/Blue)
RIVAL_STARTER = {'CHARMANDER': 'SQUIRTLE', 'SQUIRTLE': 'BULBASAUR', 'BULBASAUR': 'CHARMANDER'}

# Default names per version (constants/player_constants.asm)
DEFAULT_NAMES = {
    'RED': {'boy': 'RED', 'girl': 'FIRE', 'rival': 'BLUE'},
    'BLUE': {'boy': 'BLUE', 'girl': 'WATER', 'rival': 'RED'},
    'GREEN': {'boy': 'GREEN', 'girl': 'LEAF', 'rival': 'BLUE'},
}

# (label, difficulty, picker buttons or None, ball, expected starter)
CASES = [
    ('Normal: left ball', 0, None, 0, 'CHARMANDER'),
    ('Normal: middle ball', 0, None, 1, 'SQUIRTLE'),
    ('Hard: right ball', 1, None, 2, 'BULBASAUR'),
    ('Pick Starter: Charmander', 2, ['down'] * 3, 1, 'CHARMANDER'),
    ('Pick Starter: Squirtle', 2, ['down'] * 6, 0, 'SQUIRTLE'),
    ('Pick Starter: Pikachu', 2, ['down'] * 24, 2, 'PIKACHU'),
    ('Pick Starter: wrap to Mew', 2, ['up'], 0, 'MEW'),
    ('Pick Starter: paging', 2, ['right', 'right', 'down'], 1, 'PIDGEY'),  # #1 -> #8 -> #15 -> #16
]

# The rival's comments on a picked starter (text() drops punctuation)
RIVAL_COMMENTS = {'CHARMANDER': ['Your CHARMANDER', 'My SQUIRTLE', 'handle that'], 'SQUIRTLE': ['My BULBASAUR'],
                  'PIKACHU': ['Your PIKACHU', 'My GEODUDE'], 'MEW': ['legendary'], 'PIDGEY': ['My GEODUDE']}
RIVAL_COMMENT_MARKERS = ('legendary', 'even attack', 'handle that')
# The rival's Pokémon in the lab battle
RIVAL_LAB_MON = {**RIVAL_STARTER, 'PIKACHU': 'GEODUDE', 'MEW': 'GASTLY', 'PIDGEY': 'GEODUDE'}


class TestFailure(Exception):
    pass


def rom_version(prefix):
    """RED, BLUE or GREEN, from the cartridge header title ("POKEMON RED", ...)."""
    with open(prefix + '.gbc', 'rb') as f:
        f.seek(0x134)
        title = f.read(15).split(b'\0')[0].decode('ascii')
    return title.split()[-1]


class Game:
    def __init__(self, prefix, name):
        self.name = name
        self.version = rom_version(prefix)
        self.syms = {}    # label -> address ("bank:address name" lines)
        self.consts = {}  # exported constant -> value ("value name" lines)
        with open(prefix + '.sym') as f:
            for line in f:
                parts = line.split(';')[0].split()
                if len(parts) != 2:
                    continue
                if ':' in parts[0]:
                    self.syms[parts[1]] = int(parts[0].split(':')[1], 16)
                else:
                    self.consts[parts[1]] = int(parts[0], 16)
        self.pb = PyBoy(prefix + '.gbc', window='null', sound_emulated=False)
        self.pb.set_emulation_speed(0)
        self.saw_attack_warning = False
        self.names_offered = []  # the default names on each name screen
        self.rival_mon = None

    def mem(self, sym, offset=0):
        return self.pb.memory[self.syms[sym] + offset]

    def const(self, name):
        if name not in self.consts:
            raise TestFailure(f'{name} is not in the .sym; export it in constants/ci_exports.asm')
        return self.consts[name]

    def run(self, frames):
        # nothing reads the screen except failure screenshots, so skip rendering
        self.pb.tick(frames, False)

    def press(self, button, wait=30, hold=6):
        self.pb.button(button, hold)
        self.run(wait)

    def text(self):
        """The tilemap decoded to ASCII (letters, digits and '>' only)."""
        start = self.syms['wTileMap']
        upper, lower = self.const('CI_CHAR_A'), self.const('CI_CHAR_LOWER_A')
        digit, cursor = self.const('CI_CHAR_0'), self.const('CI_CHAR_CURSOR')
        out = []
        for i in range(20 * 18):
            c = self.pb.memory[start + i]
            if upper <= c < upper + 26:
                out.append(chr(c - upper + ord('A')))
            elif lower <= c < lower + 26:
                out.append(chr(c - lower + ord('a')))
            elif digit <= c < digit + 10:
                out.append(chr(c - digit + ord('0')))
            elif c == cursor:
                out.append('>')
            else:
                out.append(' ')
        return ''.join(out)

    def text_box(self, first=13, last=16):
        """The rows of the screen's text box, joined."""
        t = self.text()
        return ' '.join(t[i * 20:(i + 1) * 20].strip() for i in range(first, last + 1))

    def pos(self):
        return self.mem('wCurMap'), self.mem('wXCoord'), self.mem('wYCoord')

    def fail(self, message):
        path = os.path.join(FAIL_DIR, re.sub(r'\W+', '_', f'{self.version} {self.name}') + '.png')
        self.pb.tick(1, True)  # run() skips rendering
        try:
            image = self.pb.screen.image
            os.makedirs(FAIL_DIR, exist_ok=True)
            image.save(path)
        except Exception as e:  # PyBoy needs Pillow for screenshots
            raise TestFailure(f'{message} (no screenshot: {e})') from None
        raise TestFailure(f'{message} (screenshot: {path})')

    def stop(self):
        self.pb.stop(save=False)


def choose_mode(g, mode_index):
    """From power-on to the confirmed difficulty."""
    for _ in range(3000):
        t = g.text()
        if 'NORMAL' in t and 'HARD' in t and 'STARTER' in t:
            for _ in range(mode_index):
                g.press('down', 20)
            g.press('a', 60)
            return
        g.press('a', 25)
    g.fail('difficulty menu never appeared')


def open_intro_picker(g):
    """After choosing Pick Starter: confirm it and wait for the picker, which
    must open before the boy/girl and name screens."""
    for _ in range(100):
        t = g.text()
        if 'TYPE1' in t:
            return
        if 'NEW NAME' in t or 'GIRL' in t:
            g.fail('the intro went on without opening the Pick Starter picker')
        g.press('a', 25)
    g.fail('the Pick Starter picker never opened in the intro')


def highlight_and_confirm(g, pick_buttons):
    """In the picker: press pick_buttons, then A. Returns the confirm text."""
    if 'TYPE1' not in g.text():
        g.fail('the Pick Starter picker is not open')
    g.run(60)
    for button in pick_buttons:
        g.press(button, 16, hold=8)
    g.run(120)
    for _ in range(10):  # confirm, retrying while the sprite loads
        if 'you want' in g.text():
            break
        g.press('a', 60)
    else:
        g.fail('the confirm prompt never appeared')
    return g.text_box(12, 16)


def pick(g, pick_buttons):
    """In the picker: highlight and take a Pokémon (YES at the prompt).
    Sets g.saw_attack_warning."""
    highlight_and_confirm(g, pick_buttons)
    g.saw_attack_warning = False
    for _ in range(10):
        g.saw_attack_warning |= 'attack' in g.text()
        if 'you want' not in g.text():
            return
        g.press('a', 60)
    g.fail('the picker never closed')


def new_game(g, mode_index, pick_buttons=None, girl=False):
    """From power-on to the player's room, choosing the given difficulty and,
    in Pick Starter mode, the starter."""
    choose_mode(g, mode_index)
    g.saw_attack_warning = False
    if pick_buttons is not None:
        open_intro_picker(g)
        pick(g, pick_buttons)
    finish_intro(g, girl)


def finish_intro(g, girl=False):
    """From the end of the mode menu (or the picker) to the player's room.
    Takes the first default name on each name screen and records the names
    offered in g.names_offered."""
    chose_gender = False
    for _ in range(3000):
        t = g.text()
        if not chose_gender and 'BOY' in t and 'GIRL' in t:
            if girl:
                g.press('down', 20)
            g.press('a', 60)
            chose_gender = True
            continue
        if 'NEW NAME' in t:
            menu = t[:20 * 11]
            names = re.findall(r'[A-Z]+', menu[menu.find('NEW NAME') + 8:])
            g.names_offered.append(names[:3])
            g.press('down', 20)
            g.press('a', 60)
            continue
        if 'unfold' in t:  # Oak's last line
            g.press('a', 400)
            return
        g.press('a', 25)
    g.fail('intro never finished')


# Player's room -> downstairs -> Pallet Town -> the grass, where Oak stops you
WAYPOINTS = {
    'REDS_HOUSE_2F': [(7, 1)],
    'REDS_HOUSE_1F': [(7, 6), (3, 6), (3, 7), (3, 8)],
    'PALLET_TOWN': [(10, 6), (10, 0)],
}


def walk_to_oaks_lab(g):
    waypoints = {g.const(name): targets for name, targets in WAYPOINTS.items()}
    oaks_lab = g.const('OAKS_LAB')
    reached = {}
    last = None
    stuck = 0
    for _ in range(3000):
        mp, x, y = g.pos()
        if mp == oaks_lab:
            return
        targets = waypoints.get(mp)
        if not targets or reached.get(mp, 0) >= len(targets):
            g.press('b', 25)  # scripted scene: let it play
            continue
        tx, ty = targets[reached.get(mp, 0)]
        if (x, y) == (tx, ty):
            reached[mp] = reached.get(mp, 0) + 1
            continue
        stuck = stuck + 1 if (mp, x, y) == last else 0
        last = (mp, x, y)
        horiz = 'right' if x < tx else 'left' if x > tx else None
        vert = 'up' if y > ty else 'down' if y < ty else None
        dirs = [d for d in (horiz, vert) if d]
        g.press(dirs[(stuck // 3) % len(dirs)], 12, hold=20)
        if stuck >= 2:
            g.press('b', 40)
        if stuck > 60:
            reached[mp] = reached.get(mp, 0) + 1
            stuck = 0
    g.fail(f'never reached Oak\'s lab (stuck at map {mp:#x} ({x}, {y}))')


def walk_to(g, tx, ty):
    for _ in range(40):
        _, x, y = g.pos()
        if (x, y) == (tx, ty):
            return
        g.press('up' if y > ty else 'down' if y < ty else ('left' if x > tx else 'right'), 15, hold=10)
        g.press('b', 10)
    g.fail(f'could not walk to ({tx}, {ty}), stuck at {g.pos()[1:]}')


def take_ball(g, ball):
    """In Oak's lab, after his speech: walk below Poké Ball `ball` (0-2, left
    to right) and check it."""
    for i in range(120):  # Oak's arrival scene and speech
        if g.mem('wJoyIgnore') == 0 and i > 20:
            break
        g.press('a', 30)
    else:
        g.fail('Oak\'s speech in the lab never finished')
    walk_to(g, 5, 4)
    walk_to(g, 6 + ball, 4)
    g.press('up', 20, hold=3)
    g.press('a', 60)


def get_starter(g, ball):
    """In Oak's lab: take Poké Ball `ball` and receive the starter. Returns the
    "So! You want ..." text and the "received" text."""
    take_ball(g, ball)
    prompt = received = ''
    for _ in range(600):
        t = g.text()
        if 'TYPE1' in t:
            g.fail('the picker opened in Oak\'s lab')
        if 'You want' in t:  # keep the last version: the text prints a letter at a time
            prompt = g.text_box(12, 16)
        if 'received' in t:
            received = g.text_box()
        if g.mem('wPartyCount') and g.mem('wPartyMon1Level'):
            return prompt, received
        g.press('b' if 'nickname' in t else 'a', 25)
    g.fail(f'never received a starter (text: "{g.text_box()}")')


def rival_battle_and_exit(g):
    """Walk toward the exit to trigger the rival's challenge, play through the
    battle (win or lose) until the rival has left and the player is free.
    Records the rival's first Pokémon in g.rival_mon and returns the text shown
    before the battle (the rival's challenge)."""
    for _ in range(40):  # let the gift text finish
        g.press('b', 20)
    challenge = g.const('SCRIPT_OAKSLAB_RIVAL_CHALLENGES_PLAYER')
    noop = g.const('SCRIPT_OAKSLAB_NOOP')
    challenge_text = []

    def read_box():
        if not g.mem('wIsInBattle'):
            challenge_text.append(g.text_box())

    for _ in range(100):  # the rival takes his ball
        if g.mem('wOaksLabCurScript') == challenge and g.mem('wJoyIgnore') == 0:
            break
        g.press('b', 20)
    else:
        g.fail(f'the rival never finished taking his ball (lab script {g.mem("wOaksLabCurScript")})')
    # He challenges the player on row 6. He stands below the ball he took (row
    # 4), and (6, 6) and (8, 6) are bookshelves, so go along row 5 to column 5.
    for _ in range(60):
        if g.mem('wIsInBattle') or g.mem('wOaksLabCurScript') != challenge:
            break
        _, x, y = g.pos()
        g.press('down' if y < 5 or x == 5 else 'left' if x > 5 else 'right', 10, hold=12)
        read_box()
        g.press('b', 15)
    g.rival_mon = None
    for step in range(1500):
        if step < 100:
            read_box()
        if g.mem('wIsInBattle') and g.rival_mon is None and g.mem('wEnemyPartyCount'):
            g.rival_mon = g.mem('wEnemyPartySpecies')
        if (g.mem('wOaksLabCurScript') == noop and step > 50
                and g.mem('wJoyIgnore') == 0 and not g.mem('wIsInBattle')):
            for _ in range(30):  # finish any open text box
                g.press('b', 20)
            return ' | '.join(challenge_text)
        g.press('a', 20)
    g.fail(f'the rival battle and exit never finished (lab script {g.mem("wOaksLabCurScript")})')


def talk_to_oak(g):
    """Walk below Oak (5, 2), talk to him and return his text."""
    for _ in range(40):
        _, x, y = g.pos()
        if (x, y) == (5, 3):
            break
        g.press('b', 15)
        g.press('left' if x > 5 else 'right' if x < 5 else ('up' if y > 3 else 'down'), 15, hold=10)
    else:
        g.fail(f'could not walk to Oak (at {g.pos()[1:]})')
    g.press('up', 20, hold=3)
    g.press('a', 150)
    return g.text_box()


def test_case(prefix, label, difficulty, pick_buttons, ball, expected):
    g = Game(prefix, label)
    try:
        new_game(g, difficulty, pick_buttons)
        if g.mem('wDifficulty') != difficulty:
            g.fail(f'difficulty byte is {g.mem("wDifficulty")}, expected {difficulty}')
        if pick_buttons and g.mem('wPlayerStarter') != g.const(expected):
            g.fail(f'wPlayerStarter is {g.mem("wPlayerStarter")} after the intro, expected {expected}')
        walk_to_oaks_lab(g)
        prompt, received = get_starter(g, ball)
        if expected not in received:
            g.fail(f'expected to receive {expected}, text was "{received}"')
        if pick_buttons and expected not in prompt:
            g.fail(f'expected Oak to offer {expected} in the ball, he said "{prompt}"')
        if g.mem('wPartyCount') != 1 or g.mem('wPartyMon1Level') != g.const('STARTER_LEVEL'):
            g.fail(f'party count {g.mem("wPartyCount")}, level {g.mem("wPartyMon1Level")}')
        if g.mem('wPartySpecies') != g.mem('wPlayerStarter') or g.mem('wPartySpecies') != g.const(expected):
            g.fail(f'party species {g.mem("wPartySpecies")}, wPlayerStarter {g.mem("wPlayerStarter")}, '
                   f'expected {expected}')
        if g.saw_attack_warning:
            g.fail(f'the "can\'t attack yet" warning appeared for {expected}')
        challenge_text = rival_battle_and_exit(g)
        comment = RIVAL_COMMENTS.get(expected) if difficulty == 2 else None
        said = ' '.join(challenge_text.replace(' |', ' ').split())
        if comment and not all(c in said for c in comment):
            g.fail(f'expected the rival to say {comment}, he said "{challenge_text}"')
        if not comment and any(m in said for m in RIVAL_COMMENT_MARKERS):
            g.fail(f'the rival commented on {expected}: "{challenge_text}"')
        rival_mon = RIVAL_LAB_MON[expected]
        if g.rival_mon != g.const(rival_mon):
            g.fail(f'expected the rival to use {rival_mon} in the lab, got species {g.rival_mon}')
        oak = talk_to_oak(g)
        if 'raise your' not in oak:
            g.fail(f'expected Oak to say "raise your young...", he said "{oak}"')
        rival = f'rival said {comment}' if comment else 'no rival comment'
        return f'received {expected}, level 5; {rival}; rival used {rival_mon}; battle done; Oak: "raise your..."'
    finally:
        g.stop()


def test_gender(prefix, girl):
    """The name screen offers the version's default names for the chosen
    gender, and the gender is saved."""
    g = Game(prefix, 'Girl' if girl else 'Boy')
    try:
        new_game(g, 0, girl=girl)
        names = DEFAULT_NAMES[g.version]
        want_player = names['girl' if girl else 'boy']
        if len(g.names_offered) != 2:
            g.fail(f'expected 2 name screens, saw {g.names_offered}')
        player, rival = g.names_offered
        if not player or player[0] != want_player:
            g.fail(f'expected the player names to start with {want_player}, got {player}')
        if not rival or rival[0] != names['rival']:
            g.fail(f'expected the rival names to start with {names["rival"]}, got {rival}')
        if g.mem('wPlayerGender') != int(girl):
            g.fail(f'wPlayerGender is {g.mem("wPlayerGender")}, expected {int(girl)}')
        return f'{g.version}: player names {player}, rival names {rival}, wPlayerGender {int(girl)}'
    finally:
        g.stop()


def test_weak_starter_warning(prefix):
    """Highlighting MAGIKARP (only knows SPLASH) must warn that it can't attack."""
    g = Game(prefix, 'Weak starter warning')
    try:
        choose_mode(g, 2)
        open_intro_picker(g)
        # 18 pages down puts #127 on top, then 2 rows down
        prompt = highlight_and_confirm(g, ['right'] * 18 + ['down'] * 2)
        if 'MAGIKARP' not in prompt:
            g.fail(f'expected the MAGIKARP prompt, got "{prompt}"')
        for _ in range(10):  # show the second paragraph
            if 'attack' in g.text():
                break
            g.press('a', 40)
        else:
            g.fail('no "can\'t attack" warning for MAGIKARP')
        return 'MAGIKARP prompt warns it can\'t attack yet'
    finally:
        g.stop()


def test_picker_info(prefix):
    """SELECT in the picker must cycle CHARMANDER's preview through its types,
    base stats and level-5 moves, and back; the confirm prompt must still name
    CHARMANDER after the moves page."""
    g = Game(prefix, 'Picker info pages')
    try:
        choose_mode(g, 2)
        open_intro_picker(g)
        g.run(60)
        for _ in range(3):
            g.press('down', 16, hold=8)
        g.run(120)
        pages = (('stats', ('HP', 'ATTACK', 'DEFENSE', 'SPEED', 'SPECIAL', '52')),
                 ('moves', ('SCRATCH', 'GROWL')),
                 ('types', ('TYPE1', 'FIRE')))
        for page, words in pages:
            g.press('select', 30)
            preview = g.text()[:20 * 9]
            if 'CHARMANDER' not in preview or not all(w in preview for w in words):
                g.fail(f'expected the {page} page with {words}, got "{" ".join(preview.split())}"')
        g.press('select', 30)
        g.press('select', 30)  # moves page again
        for _ in range(10):
            if 'you want' in g.text():
                break
            g.press('a', 60)
        else:
            g.fail('the confirm prompt never appeared')
        g.run(60)
        if 'CHARMANDER' not in g.text()[20 * 12:]:
            g.fail(f'the confirm prompt after the moves page does not name CHARMANDER: "{g.text()[20 * 12:].strip()}"')
        return 'SELECT shows base stats (ATTACK 52), moves (SCRATCH, GROWL), then types; prompt names CHARMANDER'
    finally:
        g.stop()


def test_debug_menu(prefix):
    """The debug ROM opens its menu when the title screen is left with SELECT held."""
    g = Game(prefix, 'Debug menu')
    try:
        g.run(300)
        g.press('a', 120)  # skip the intro
        g.pb.button_press('select')
        for _ in range(100):
            g.press('start', 30)
            if 'FIGHT' in g.text() and 'DEBUG' in g.text():
                return 'debug menu shown'
        g.fail('debug menu never appeared')
    finally:
        g.pb.button_release('select')
        g.stop()


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    prefix = sys.argv[1]
    print(f'{rom_version(prefix)}: {prefix}.gbc', flush=True)
    tests = [(case[0], lambda case=case: test_case(prefix, *case)) for case in CASES]
    tests.append(('Boy: default names', lambda: test_gender(prefix, False)))
    tests.append(('Girl: default names', lambda: test_gender(prefix, True)))
    tests.append(('Pick Starter: weak starter warning', lambda: test_weak_starter_warning(prefix)))
    tests.append(('Pick Starter: picker info pages', lambda: test_picker_info(prefix)))
    if len(sys.argv) > 2:
        tests.append(('Debug menu', lambda: test_debug_menu(sys.argv[2])))
    failed = 0
    for label, test in tests:
        try:
            print(f'PASS  {label}: {test()}', flush=True)
        except TestFailure as e:
            failed += 1
            print(f'FAIL  {label}: {e}', flush=True)
    print(f'{len(tests) - failed}/{len(tests)} passed')
    return 1 if failed else 0


if __name__ == '__main__':
    sys.exit(main())
