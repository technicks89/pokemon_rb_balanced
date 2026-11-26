#!/usr/bin/env python3
"""Headless scenario tests: check specific events later in the game in PyBoy.

Works for Red, Blue and Green; the version comes from the ROM header.

Each scenario starts from a game that has just received its starter (Normal
mode with a starter from Oak's table, or Pick Starter mode with a picked
Pokémon) and, except for the rival's comments, played the first rival
battle. It adjusts a few RAM values and uses the game's own scripted-warp
mechanism to enter the map, then checks the result.

- Oak's lab: the rival comments on a picked EEVEE by naming the type counter
  he took from his ball, and on a pick that can't attack yet (MAGIKARP)
  before his first battle. The starter, type and legendary comments are
  covered by the smoke test.
- Rival battles: in Normal mode, the rival's ace in Cerulean City and Pokémon
  Tower is the starter that beats the player's (SQUIRTLE's line against a
  CHARMANDER), as in Red/Blue. In Pick Starter mode a type counter replaces
  his starter's line and evolves by level, with a trade evolution counted
  from RIVAL_COUNTER_ITEM_EVO_LEVEL (30): MACHOP in Cerulean City, MACHAMP in
  Pokémon Tower (Lv35) against a RATTATA; GASTLY then GENGAR against an ABRA.
  A starter-line pick keeps the usual counter (WARTORTLE against a CHARMANDER).
- Saving (START -> SAVE saves at once, without a YES/NO prompt): the save
  copies the player's name, main data and party to the cartridge RAM, and the
  checksum is valid.
- With the Virtual Console ROM (optional second argument), a new game reaches
  the starter and saves.

Usage: scenario_tests.py ROM_PREFIX [VC_ROM_PREFIX]
IDs come from the .sym (constants/ci_exports.asm), so the script can run from
any directory. On failure a screenshot is saved to smoke_test_failures/ (if
Pillow is installed).
"""

import io
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from smoke_test import (  # noqa: E402
    Game, TestFailure, get_starter, new_game, rival_battle_and_exit, rom_version, walk_to_oaks_lab)


# --- starting points -------------------------------------------------------

def dex_buttons(number):
    """Picker buttons that highlight Pokédex number (pages of 7 rows, the last
    page starts at #145)."""
    top = min((number - 1) // 7 * 7, 151 - 7)
    return ['right'] * ((number - 1) // 7) + ['down'] * (number - 1 - top)


def starter_state(prefix, difficulty, pick_buttons, ball, expected, after_rival=True):
    """Plays a new game up to receiving the starter and, with after_rival, the
    first rival battle (the rival's counter is set when he takes his ball).
    Returns a saved state."""
    g = Game(prefix, f'setup {expected}')
    try:
        new_game(g, difficulty, pick_buttons)
        walk_to_oaks_lab(g)
        _, received = get_starter(g, ball)
        if expected not in received:
            g.fail(f'setup: expected {expected}, got "{received}"')
        if after_rival:
            rival_battle_and_exit(g)
        else:
            for _ in range(15):  # let the remaining lab text finish
                g.press('b', 25)
        state = io.BytesIO()
        g.pb.save_state(state)
        return state.getvalue()
    finally:
        g.stop()


def load(prefix, state, label):
    g = Game(prefix, label)
    g.pb.load_state(io.BytesIO(state))
    return g


def warp(g, map_name, came_from, warp_id=0):
    """Enter map_name at warp warp_id (its order in the map's warp_event list),
    as if walking in from came_from."""
    mem = g.pb.memory
    mem[g.syms['hWarpDestinationMap']] = g.const(map_name)
    mem[g.syms['wDestinationWarpID']] = warp_id
    mem[g.syms['wLastMap']] = g.const(came_from)
    mem[g.syms['wStatusFlags3']] |= 1 << g.const('BIT_WARP_FROM_CUR_SCRIPT')
    g.run(300)
    if g.mem('wCurMap') != g.const(map_name):
        g.fail(f'warp to {map_name} failed (on map {g.mem("wCurMap"):#x})')


def dialog_rows(g):
    t = g.text()
    return [t[i * 20:(i + 1) * 20].strip() for i in range(12, 17)]


# --- Oak's lab: the rival's comment ------------------------------------------

def rival_comment(prefix, state, label, expect):
    """Walks toward the exit and returns once the rival's challenge text
    before the battle has shown all of expect, in order."""
    g = load(prefix, state, label)
    try:
        challenge = g.const('SCRIPT_OAKSLAB_RIVAL_CHALLENGES_PLAYER')
        for _ in range(100):  # the rival takes his ball
            if g.mem('wOaksLabCurScript') == challenge and g.mem('wJoyIgnore') == 0:
                break
            g.press('b', 20)
        for _ in range(60):  # row 6 triggers him; go along row 5 to column 5 (see smoke_test.py)
            if g.mem('wOaksLabCurScript') == challenge and g.mem('wJoyIgnore'):
                break  # the rival has noticed the player
            _, x, y = g.pos()
            g.press('down' if y < 5 or x == 5 else 'left' if x > 5 else 'right', 10, hold=12)
        seen, found = [], []
        for _ in range(80):
            if g.mem('wIsInBattle'):
                break
            seen.append(' '.join(' '.join(dialog_rows(g)).split()))
            if len(found) < len(expect) and expect[len(found)] in seen[-1]:
                found.append(seen[-1])
                if len(found) == len(expect):
                    return f'rival: "{" | ".join(found)}"'
            g.press('a', 25)
        g.fail(f'expected the rival to say {expect}, text was "{" | ".join(dict.fromkeys(seen))}"')
    finally:
        g.stop()


# --- Rival's team ----------------------------------------------------------

# map, warp to enter it by (map it leads from, warp ID), the rival's trigger spot
RIVAL_BATTLES = {
    'Cerulean City': ('CERULEAN_CITY', 'CERULEAN_TRASHED_HOUSE', 7, (21, 6)),  # back door (27, 9)
    'Pokémon Tower': ('POKEMON_TOWER_2F', 'POKEMON_TOWER_1F', 1, (15, 5)),  # stairs (18, 9)
}


def rival_battle(prefix, state, label, where, expect_ace):
    """Enter the map of a rival battle (RIVAL_BATTLES), put the player on the
    rival's trigger spot and check his last Pokémon in battle."""
    map_name, came_from, warp_id, (x, y) = RIVAL_BATTLES[where]
    g = load(prefix, state, label)
    try:
        warp(g, map_name, came_from, warp_id)
        g.press('up', 12, hold=10)
        g.press('up', 12, hold=10)
        g.run(60)  # finish the step, then stand on the trigger
        g.pb.memory[g.syms['wXCoord']] = x
        g.pb.memory[g.syms['wYCoord']] = y
        for _ in range(120):
            if g.mem('wIsInBattle'):
                break
            g.press('a', 30)
        else:
            g.fail(f'the {where} rival battle never started')
        count = g.mem('wEnemyPartyCount')
        party = [g.mem('wEnemyPartySpecies', i) for i in range(count)]
        if not party or party[-1] != g.const(expect_ace):
            g.fail(f'expected the rival\'s ace to be {expect_ace} ({g.const(expect_ace):#04x}), '
                   f'party was {[hex(x) for x in party]} (team {g.mem("wTrainerNo")})')
        return f'rival team {g.mem("wTrainerNo")}, ace {expect_ace}'
    finally:
        g.stop()


# --- Saving ----------------------------------------------------------------

def save_game(g):
    """START -> SAVE, until the game says it saved. The message only shows
    briefly, so poll for it; answer YES if there is a prompt."""
    for _ in range(10):
        g.pb.button('start', 4)
        g.run(40)
        if 'SAVE' in g.text():
            break
    else:
        g.fail('the START menu never opened')
    for _ in range(8):
        t = g.text()
        if t[t.find('>') + 1:t.find('>') + 5] == 'SAVE':
            break
        g.press('down', 15)
    g.press('a', 5)
    for _ in range(120):
        t = g.text()
        if 'saved' in t:
            return
        if 'YES' in t:
            g.press('a', 5)
        g.run(10)
    g.fail('the game never said it saved')


def save(prefix, state, label):
    """Save, then read the cartridge RAM: the player's name, the main data and
    the party must match WRAM, and the checksum must be valid."""
    g = load(prefix, state, label)
    try:
        warp(g, 'REDS_HOUSE_2F', 'REDS_HOUSE_1F')
        save_game(g)
        mem, syms = g.pb.memory, g.syms

        def sram(sym, offset=0):
            return mem[1, syms[sym] + offset]

        def wram(start, end):
            return [mem[a] for a in range(syms[start], syms[end])]

        name = [sram('sPlayerName', i) for i in range(11)]
        if name != [mem[syms['wPlayerName'] + i] for i in range(11)]:
            g.fail('the saved player name does not match WRAM')
        # these change after saving: the play time keeps counting, and the
        # text engine sets wLetterPrintingDelayFlags while it prints
        start = syms['wMainDataStart']
        volatile = set(range(syms['wPlayTimeHours'], syms['wPlayTimeFrames'] + 1))
        volatile.add(syms['wLetterPrintingDelayFlags'])
        main = wram('wMainDataStart', 'wMainDataEnd')
        differ = [f'${start + i:04x}' for i, v in enumerate(main)
                  if start + i not in volatile and sram('sMainData', i) != v]
        if differ:
            g.fail(f'the saved main data does not match WRAM at {", ".join(differ[:10])}')
        party = wram('wPartyDataStart', 'wPartyDataEnd')
        if [sram('sPartyData', i) for i in range(len(party))] != party:
            g.fail('the saved party does not match WRAM')
        size = syms['sGameDataEnd'] - syms['sGameData']
        checksum = ~sum(sram('sGameData', i) for i in range(size)) & 0xff
        if checksum != sram('sMainDataCheckSum'):
            g.fail(f'save checksum {sram("sMainDataCheckSum"):#04x}, data sums to {checksum:#04x}')
        return f'name, main data ({len(main)} bytes) and party saved; checksum valid'
    finally:
        g.stop()


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    prefix = sys.argv[1]
    vc_prefix = sys.argv[2] if len(sys.argv) > 2 else None
    print(f'{rom_version(prefix)}: {prefix}.gbc', flush=True)
    print('Setting up: Normal (CHARMANDER) and Pick Starter (CHARMANDER, EEVEE, MAGIKARP, RATTATA, ABRA)…', flush=True)
    try:
        normal = starter_state(prefix, 0, None, 0, 'CHARMANDER')
        pick = starter_state(prefix, 2, dex_buttons(4), 0, 'CHARMANDER')
        eevee = starter_state(prefix, 2, dex_buttons(133), 1, 'EEVEE', after_rival=False)
        magikarp = starter_state(prefix, 2, dex_buttons(129), 2, 'MAGIKARP', after_rival=False)
        rattata = starter_state(prefix, 2, dex_buttons(19), 0, 'RATTATA')
        abra = starter_state(prefix, 2, dex_buttons(63), 1, 'ABRA')
    except TestFailure as e:
        print(f'FAIL  setup: {e}')
        return 1
    p = prefix
    tests = [
        ('Rival comment: Pick Starter, EEVEE',
         lambda: rival_comment(p, eevee, 'Rival eevee', ['Your EEVEE', 'My MACHOP', 'handle that'])),
        ('Rival comment: Pick Starter, MAGIKARP',
         lambda: rival_comment(p, magikarp, 'Rival magikarp', ['even attack'])),
        ('Rival: Cerulean City, Normal CHARMANDER',
         lambda: rival_battle(p, normal, 'Rival Cerulean normal', 'Cerulean City', 'WARTORTLE')),
        ('Rival: Pokémon Tower, Normal CHARMANDER',
         lambda: rival_battle(p, normal, 'Rival Tower normal', 'Pokémon Tower', 'WARTORTLE')),
        ('Rival: Cerulean City, Pick Starter CHARMANDER',
         lambda: rival_battle(p, pick, 'Rival Cerulean pick', 'Cerulean City', 'WARTORTLE')),
        ('Rival: Cerulean City, Pick Starter RATTATA',
         lambda: rival_battle(p, rattata, 'Rival Cerulean rattata', 'Cerulean City', 'MACHOP')),
        ('Rival: Pokémon Tower, Pick Starter RATTATA',
         lambda: rival_battle(p, rattata, 'Rival Tower rattata', 'Pokémon Tower', 'MACHAMP')),
        ('Rival: Cerulean City, Pick Starter ABRA',
         lambda: rival_battle(p, abra, 'Rival Cerulean abra', 'Cerulean City', 'GASTLY')),
        ('Rival: Pokémon Tower, Pick Starter ABRA',
         lambda: rival_battle(p, abra, 'Rival Tower abra', 'Pokémon Tower', 'GENGAR')),
        ('Save: Normal', lambda: save(p, normal, 'Save normal')),
        ('Save: Pick Starter', lambda: save(p, pick, 'Save pick')),
    ]
    if vc_prefix:
        print(f'Setting up the Virtual Console ROM ({vc_prefix}.gbc)…', flush=True)
        try:
            vc_normal = starter_state(vc_prefix, 0, None, 1, 'SQUIRTLE')
        except TestFailure as e:
            print(f'FAIL  VC setup: {e}')
            return 1
        tests.append(('VC: new game to the starter, then save', lambda: save(vc_prefix, vc_normal, 'VC save')))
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
