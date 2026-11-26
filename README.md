# Pokémon Red, Blue and Green Balanced

Red, Blue and Green Balanced bring the balance changes and quality-of-life features of
[Pokémon Yellow Balanced](https://github.com/technicks89/pokemon_yellow_balanced) (a fork of
[Pokémon Yellow Legacy](https://github.com/cRz-Shadows/Pokemon_Yellow_Legacy)) to Pokémon Red and Blue,
and add a third version, **Green**. It is built on [the Pokémon Red/Blue disassembly](https://github.com/pret/pokered).

The goal is to keep the Red/Blue experience (story, maps, version exclusives, trade evolutions,
the three-ball starter choice) while making every Pokémon worth using and the bosses worth fighting.

It builds:

| Make target | ROM | Notes |
|---|---|---|
| `make red` | `Pokemon_Red_Balanced.gbc` | Red Balanced |
| `make blue` | `Pokemon_Blue_Balanced.gbc` | Blue Balanced |
| `make green` | `Pokemon_Green_Balanced.gbc` | Green Balanced |

Build with **RGBDS 1.0.4** (see [**INSTALL.md**](INSTALL.md)). The original SHA-1s in `roms.sha1` no longer match:
these are modified games.

Every pull request and push runs the build, emulator tests on all three versions and data checks; see
[docs/ci.md](docs/ci.md). Run them locally with `make test`.


## Versions

Each version keeps its own Pokémon, like the original games.

| | Red | Blue | Green |
|---|---|---|---|
| Ekans, Oddish, Mankey, Growlithe lines, Scyther, Electabuzz | Yes | Trade | Yes |
| Sandshrew, Vulpix, Meowth, Bellsprout lines, Pinsir, Magmar | Trade | Yes | Yes |
| Farfetch'd, Lickitung, Mr. Mime, Jynx (wild) | Trade | Trade | Yes |
| Ponyta, Koffing, Grimer, Tangela lines (wild) | Yes | Yes | Trade |

**Green Version** has Venusaur on the title screen and the original Japanese Green Super Game Boy border
(with the English footer). Its header title is `POKEMON GREEN`, which the Game Boy Color boot ROM
recognises, so it is shown with Nintendo's green palette, the way Red is red and Blue is blue. Its in-game
trades hand out Ponyta, Koffing, Grimer, Rapidash and Tangela instead of its own exclusives.
Everything else plays like English Red/Blue.

The three versions trade with each other, and use the same Pokémon numbering and move/type data as
Yellow Balanced, so they can trade with it too.


## What changes

From Yellow Balanced / Yellow Legacy:

- **Battle:** Steel, Dark and Fairy types with a modern type chart and retyped Pokémon; new moves
  (Shadow Ball, Draco Meteor, Dragon Claw); rebalanced base stats, learnsets and moves; move priority;
  a smarter trainer AI; many Generation 1 bugs fixed (Focus Energy, 1/256 misses, Psywave, Substitute, etc.).
- **Trainers:** every trainer keeps their Red/Blue team, at Yellow Balanced's levels, with Yellow Balanced's
  custom movesets where the species match. Erika, Koga and Sabrina scale with your badge count, and there are post-game
  rematches for the gym leaders, the Elite Four and your rival.
- **Wild Pokémon:** Yellow Balanced's encounter tables (levels and placements), limited to each version's Pokémon.
  Old Rod from the Viridian Mart fishing guru, Good Rod in Vermilion, and the fossil you didn't choose in Fuchsia.
- **Quality of life:** running shoes (hold B), faster biking and surfing, smart HMs (face a tree or water and
  press A), fast Pokémon Center healing, fast saving, a 59-item bag with sorting (START) and item
  descriptions (INFO), HMs can be forgotten, move relearner and deleter (Cinnabar Lab), an EXP bar,
  DV/stat exp on the status screen (hold SELECT/START), Pokédex learnsets and fishing/static areas,
  unique party icons, caught indicator in battle, auto-reusing Repels and more.
- **Graphics:** new back sprites, new Porygon/Jynx/Ninetales front sprites, unique overworld sprites for
  gym leaders and Pokémon NPCs.
- **Post-game:** Prof. Oak battles (Route 1, and the Pokémon Mansion once your Pokédex is complete), the
  Mew event, a post-game TM shop, and fights against Officer Jenny (Vermilion), Nurse Joy (Fuchsia) and the
  Legacy team's cameo trainers.

### Game modes

A new game asks you to pick a mode (it can't be changed later):

| Mode | Rules |
|---|---|
| **Normal** | Classic rules. Choose Bulbasaur, Charmander or Squirtle in Oak's lab. |
| **Hard** | Battle style always SET, no items in trainer battles, level caps by badge count. |
| **Pick Starter** | Normal rules, but you choose any of the 151 Pokémon right after picking the mode. |

In **Pick Starter** mode, whichever Poké Ball you take in Oak's lab holds the Pokémon you picked. Your rival
counters it: against a Bulbasaur/Charmander/Squirtle-line pick he takes the starter that beats it, as in
Red/Blue; against anything else he takes the Pokémon from his list whose type hits yours hardest (Geodude,
Machop, Magnemite, Drowzee, Gastly, Jynx, Clefairy or a starter), and keeps its line, evolving it, in every
rival battle.

You can also play as a girl (default names FIRE in Red, WATER in Blue, LEAF in Green).


## See also

- pret: [pokered](https://github.com/pret/pokered), [wiki](https://github.com/pret/pokered/wiki), [pret.github.io](https://pret.github.io/)
- [Pokémon Yellow Balanced](https://github.com/technicks89/pokemon_yellow_balanced)
- [Pokémon Yellow Legacy](https://github.com/cRz-Shadows/Pokemon_Yellow_Legacy)


## Credits For Yellow Legacy (the original project):

### Creators:
- TheSmithPlays - Developer
- cRz Shadows - Developer
- Weebra - Video Editor


### Playtesters:
- Aerogod
- Disq
- Karlos
- ZuperZACH
- Regi
- Isona
- Obelisk
- JanitorOPplznerf
- Sable
- Alakadoof
- ReaderDragon
- Rwne
- Talos
- Tiberius
- SoulXCross
- Mogul


### Sprite Artists:
- Backsprites - Anyone is welcome to use any of our backsprites so long as you **credit the artists** listed here
    - ZuperZACH
    - Isona
    - Karlos
    - Reader Dragon
    - Alakadoof
- Pokemon overworld sprites - Anyone is welcome to use any of our overworld sprites so long as you **credit the artists** listed here
    - Isona
    - Alakadoof
    - Karlos
- Pokemon party sprites
    - Chamber
    - Soloo993
    - Blue Emerald
    - Lake
    - Neslug
    - Pikachu25
- Green sprite
    - Madame Frog/Hatun
    - Ghost-MissingNo
- Porygon Front Sprite - Zeta_Null
- Nurse Joy Battle Sprite - ZuperZACH
- Officer Jenny Battle Sprite - Karlos
- Misty overworld sprite - Isona
- (Removed) Leaf sprite - Longlostsoul


### Where you can find all Pret Tutorials:
* https://github.com/pret/pokeyellow/wiki/Tutorials
* https://github.com/pret/pokered/wiki/Tutorials


### Code Credits:
- Rangi42:
    - [Talk to Surf water, Cut trees, and Strength boulders](https://github.com/Rangi42/redstarbluestar/commit/050aae8aa99c33df803f945b8138f9a94c838908)
    - [Item Descriptions (Tutorial written by YakiNeen)](https://github.com/pret/pokered/wiki/Item-Descriptions)
- PlagueVonKarma:
    - KEP’s AI is based on Vortyne’s PureRGB AI, with elements from Jojobear13’s Shinred AI
        - https://github.com/PlagueVonKarma/kep-hack/blob/0af5bd126bd1d1b69bfd9b7fe3da20e1b14f094c/engine/battle/trainer_ai.asm
        - https://github.com/PlagueVonKarma/kep-hack/commit/0af5bd126bd1d1b69bfd9b7fe3da20e1b14f094c
        - https://github.com/PlagueVonKarma/kep-hack/commit/e6763371e4fcb26da70709fe0566ab4a8d1d2083
        - https://github.com/PlagueVonKarma/kep-hack/commit/c8f27d8bce0a0708d347f510694be4fba8158c65
    - [Already Caught Icon](https://github.com/PlagueVonKarma/kep-hack/commit/00efe3c6b461773a20b424fbf548cb38c880c9ac)
    - [Move Relearner & Move Deleter](https://github.com/pret/pokered/wiki/Adding-a-Move-Relearner-&-Move-Deleter)
    - [Safari zone rock buff](https://github.com/PlagueVonKarma/kep-hack/blob/7cd95d15616fb04b2a386b9f4df5e190dbda9a0c/engine/battle/core.asm#L4)
    - [DV / Stat Exp display in stat menu](https://github.com/PlagueVonKarma/kep-hack/commit/98110eddc82ff056a0c8420dc96fe5d9bbd9cb79)
    - [Overworld Strength](https://github.com/PlagueVonKarma/kep-hack/blob/dd5f64ad0644684bf35228362c6edebf37fa51db/home/overworld_text.asm#L4)
    - [Faster Spinners](https://github.com/PlagueVonKarma/kep-hack/commit/7c5c2a3047dd74b9ed014053172e0222b49d486b)
    - [Shorter Exp All Message](https://github.com/pret/pokered/wiki/Experience-System-&-Exp.-All-Enhancements-(Single-message,-etc))
- Jojobear13:
    - [Box full reminder ](https://github.com/jojobear13/shinpokered/commit/7223a046997168913e67444b509ec15462bc7ec1)
    - [Player animation is faster when running](https://github.com/jojobear13/shinpokered/commit/34b1776a54c7617f749e8ca2757721d58a59c150)
    - [Pokemon can now learn more than 1 move per level](https://github.com/jojobear13/shinpokered/commit/d3357ca3b68af11a66e4f60459cd354f65e99e39)
    - [TM names display on pick up](https://github.com/jojobear13/shinpokered/commit/34c4a36a581769a59e45449fd2bdcad31ee54a99)
- YakiNeen:
    - [Item Descriptions (Code by Rangi42)](https://github.com/pret/pokered/wiki/Item-Descriptions)
    - [Remove Redundant TrainerNamePointers](https://github.com/pret/pokered/wiki/Remove-Redundant-TrainerNamePointers)
    - [Remove Redundant Card Key Function](https://github.com/pret/pokered/wiki/Remove-Redundant-Card-Key-Function)
    - [Remove Some Japanese Text Grammar Functions](https://github.com/pret/pokered/wiki/Remove-Some-Japanese-Text-Grammar-Functions)
    - [Remove Unused Tile in gfx overworld fishing_rod.png](https://github.com/pret/pokered/wiki/Remove-Unused-Tile-in-gfx-overworld-fishing_rod.png)
    - [Remove Dakutens and Handakutens feature](https://github.com/pret/pokered/wiki/Remove-Dakutens-and-Handakutens-feature)
    - [Remove Japanese Opening Quote and put BOLD P in gfx font font_battle_extra.png](https://github.com/pret/pokered/wiki/Remove-Japanese-Opening-Quote-and-put-BOLD-P-in-gfx-font-font_battle_extra.png)
    - [Remove Blank Leader Names](https://github.com/pret/pokered/wiki/Remove-Blank-Leader-Names)
    - [Out of Bounds don't Crash the Game](https://github.com/pret/pokered/wiki/Out-of-Bounds-don't-Crash-the-Game)
    - [Fix No Mon Scenarios Softlock](https://github.com/pret/pokered/wiki/Fix-No-Mon-Scenarios-Softlock)
    - [Collision check when Jumping a Ledge](https://github.com/pret/pokered/wiki/Collision-check-when-Jumping-a-Ledge)
- Vortyne:
    - [Multiple-level-up learnset skipping bug fix](https://github.com/Vortyne/pureRGB/commit/9c38ff4a1afb8c0773202b37c8b9068b4b9f4354)
    - [Move overworld tile anim code out of home bank](https://github.com/Vortyne/pureRGB/commit/09c037f5df39cd99fe4e13b4d5fee8ed86206e7b)
- Pgattic:
    - [Running Shoes (This required some extra work for yellow if you want to implement)](https://github.com/pret/pokered/wiki/Running-Shoes)
    - [Remove Artificial Save Delay](https://github.com/pret/pokered/wiki/Remove-Artificial-Save-Delay)
- Xillicis:
    - [Remove 25% chance for enemy stat down moves to miss](https://github.com/pret/pokered/wiki/Remove-25%25-chance-for-enemy-stat-down-moves-to-miss)
    - [Implement move priority system](https://github.com/pret/pokered/wiki/Implement-move-priority-system)
- TwitchPlaysPokemon - [Trainer pokemon nickname](https://github.com/twitchplayspokemon/tppcrystal251pub/blob/public/main.asm)
- Dannye - [Add All Unique Party Menu Sprite Icons](https://github.com/pret/pokered/wiki/Add-All-Unique-Party-Menu-Sprite-Icons)
- SoupPotato/Dannye - [Functioning EXP bar in battle](https://github.com/AhabsStudios/pokekaizen/commit/0332a4d1ca74b4993b2f4bc8d926bac971a0751d)
- Voloved - [Add Item Sorting In Bag](https://github.com/pret/pokered/wiki/Add-Item-Sorting-In-Bag)
- Veganlies2me - [Adding Gender Selection (original tutorial done by Mateo)](https://github.com/pret/pokered/wiki/Adding-Gender-Selection-(original-tutorial-done-by-Mateo))
- etdv-thevoid - [(Removed) Fourth palette for party icons](https://github.com/etdv-thevoid/Pokemon_Yellow_Legacy/tree/mon-icon-pal-fix)
- SatoMew (presumably more people worked on these but satomew is the only page author) - [Bugs and Glitches](https://github.com/pret/pokered/wiki/%5BARCHIVED%5D-Bugs-and-Glitches)
- rjd1922 - [Suggested corrections](https://github.com/cRz-Shadows/Pokemon_Yellow_Legacy/commit/8c927a551da31c750b81fa1baad1c5b376128331)


### Other Credits:
- People that generally helped out with advice or otherwise
    - Idain
    - Nayru62
    - JaaShooUhh
    - Fortello - [The Potential Yellow Legacy - Google Docs](https://docs.google.com/document/d/179pOjVbPf6k09ON6g0s75xE_qRNET9CIuHWa-aSwQlA/edit#heading=h.fd77qy88i9zy)


### Massive thank you to these hacks in particular:
- [Kanto Expansion Pak](https://github.com/PlagueVonKarma/kep-hack)
- [Shinred](https://github.com/jojobear13/shinpokered)
- [RedStar BlueStar](https://github.com/Rangi42/redstarbluestar)
- [PureRGB](https://github.com/Vortyne/pureRGB)


[wiki]: https://github.com/pret/pokeyellow/wiki
[tutorials]: https://github.com/pret/pokeyellow/wiki/Tutorials
[discord]: https://discord.gg/d5dubZ3
[irc]: https://web.libera.chat/?#pret
