# CI checks

Every pull request and every push to `master` runs `.github/workflows/ci.yml`. Each job is a separate check on the PR, so a failure says which check failed. The smoke and scenario tests run once per version (Red, Blue, Green), each as its own check.

| Check | What it does | Can fail? |
|---|---|---|
| **Build** | Builds `Pokemon_Red_Balanced.gbc`, `Pokemon_Blue_Balanced.gbc`, `Pokemon_Green_Balanced.gbc`, the debug ROM (`pokeblue_debug.gbc`) and the three Virtual Console patches (and their `_vc` ROMs) with RGBDS 1.0.4. | yes |
| **Warnings** | Fails on any build warning (`.github/scripts/check_warnings.py`; the build currently prints none). | yes |
| **Tracked files** | Fails if the build modified any tracked file. | yes |
| **Smoke test** (per version) | Plays the opening in PyBoy (`.github/scripts/smoke_test.py`): new game in Normal (left and middle balls), Hard (right ball) and Pick Starter (Charmander, Squirtle, Pikachu, the list wrap to Mew, paging), with the picker in the intro before the boy/girl and name screens; each ball gives its own starter in Normal/Hard, and any ball gives the picked Pokémon in Pick Starter; the rival takes the counter starter (Squirtle against Charmander, Bulbasaur against Squirtle, Charmander against Bulbasaur), or in Pick Starter a type counter (Geodude against Pikachu and Pidgey, Gastly against Mew), comments on the pick and uses that Pokémon in the lab battle; Oak's line after the battle; the version's default names for a boy and a girl (RED/FIRE in Red, BLUE/WATER in Blue, GREEN/LEAF in Green); the weak-starter warning for Magikarp; the picker's SELECT pages (types, base stats, moves). The Blue job also checks that the debug ROM reaches its menu. | yes |
| **Scenario tests** (per version) | Warps to specific events and checks them (`.github/scripts/scenario_tests.py`): the rival's comment on a picked Eevee (he names Machop) and Magikarp; the rival's ace in Cerulean City and Pokémon Tower (Wartortle against a Charmander, in Normal and Pick Starter; Machop then Machamp against a Rattata; Gastly then Gengar against an Abra, as trade evolutions count from level 30); saving (the name, main data and party land in the cartridge RAM and the checksum is valid); and a new game and save on the version's VC ROM. | yes |
| **Build base** | Builds the base commit (the PR's base, or the previous `master` commit) for the comparison checks. | no |
| **ROM changes** | Reports whether each ROM (Red, Blue, Green and debug) is identical to the base build. | only with the `expect-identical-rom` label |
| **Save layout** | Fails if any saved WRAM or SRAM variable (compared by name) or saved range moved in Red, Blue or Green, which would break old saves. Renames are listed but allowed. | yes, unless the `save-layout-change` label was added by someone with push access |
| **Bank space** | Free ROM space per version (including empty banks), the tightest bank the PR changed, and a table of changed banks. | no |
| **Lint workflows** | actionlint (plus shellcheck) on the workflow files. | yes |
| **Lint Python** | ruff on the CI scripts (rules in `.github/ruff.toml`), and their unit tests: `.github/scripts/test_ci_scripts.py`, plus `test_data_tables.py`, which checks the type chart, the learnset order, the Hard mode level caps, the rival's Pick Starter counters, and the version exclusives (each version's wild Pokémon and in-game trades, with its `IF DEF(_RED)`/`_BLUE`/`_GREEN` blocks applied). | yes |

The comparison checks are skipped, with a note, if there is no base commit or it doesn't build. When a smoke or scenario test fails, screenshots are uploaded as the `smoke-test-failures-<version>` or `scenario-test-failures-<version>` artifact.

The emulator tests read every map, script and species ID they need from the `.sym` file: `constants/ci_exports.asm` (and the `EXPORT` line in `scripts/OaksLab.asm`) export them, so the tests never parse assembly source. `EXPORT` only adds `.sym` entries; the ROMs are unchanged. To use a new ID in a test, export it there. The tests read the version from the ROM header, so the same scripts run on all three ROMs.

## Labels

- **`expect-identical-rom`**: for refactors and renames. The ROM changes check fails if any ROM differs from the base build.
- **`save-layout-change`**: when a PR is meant to change the save layout. The Save layout check then passes and says so. It only counts if the person who last added it has write, maintain or admin access (`.github/scripts/label_check.py`); a label added by someone with only triage access is ignored, and the summary says who added it.

The comparison jobs read the PR's labels when they run. After adding or removing a label, use **Re-run jobs** on the PR (label changes don't start a run).

## Running the checks locally

```sh
pip install -r .github/requirements.txt
make test    # builds, then unit tests, smoke and scenario tests for each version, and ruff
```

One version's emulator tests: `python3 .github/scripts/smoke_test.py Pokemon_Green_Balanced` and `python3 .github/scripts/scenario_tests.py Pokemon_Green_Balanced pokegreen_vc` (build with `make green green_vc` first).

The comparison checks need a build of the base commit:

```sh
git worktree add --detach ../base master    # or a commit, e.g. the merge base: $(git merge-base HEAD master)
make -C ../base red blue green blue_debug
for v in red:Red blue:Blue green:Green; do for ext in gbc sym map; do f=../base/poke${v%%:*}.$ext; [ -e "$f" ] && mv "$f" "../base/Pokemon_${v##*:}_Balanced.$ext"; done; done    # bases from before the ROM rename (ad6f1827)
mkdir -p base-out && cp ../base/Pokemon_*_Balanced.{gbc,sym,map} ../base/pokeblue_debug.{gbc,sym,map} base-out/
python3 .github/scripts/compare_builds.py roms base-out .    # also: save, banks
git worktree remove ../base
```

To check for new warnings: `make all red_vc blue_vc green_vc 2>&1 | tee build.log` then `python3 .github/scripts/check_warnings.py build.log`.

## Dependencies

- Actions are pinned by commit SHA (with the version in a comment), and checkouts don't keep the token (`persist-credentials: false`).
- The CI's Python packages (PyBoy, Pillow for failure screenshots, ruff) are hash-locked in `.github/requirements.txt`, generated from `.github/requirements.in` with `pip-compile --generate-hashes --strip-extras .github/requirements.in`.
- Dependabot (`.github/dependabot.yml`) opens weekly PRs for both.

## Safeguards

- The ROMs are passed between jobs through the Actions cache instead of being uploaded as artifacts. A PR runs its own copy of the workflow, so a malicious PR could still try to publish a ROM. The real controls are:
  - Workflows from outside contributors' PRs only run after a maintainer approves them (repository setting: *Require approval for all external contributors*).
  - Review changes to `.github/`, `tools/` and the `Makefile` before approving a run or merging: a PR can change what the checks do.
- A PR could fill the Actions cache quota and evict another run's build. That can only make checks fail (`fail-on-cache-miss`), never pass falsely.
