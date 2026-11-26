roms := \
	Pokemon_Red_Balanced.gbc \
	Pokemon_Blue_Balanced.gbc \
	Pokemon_Green_Balanced.gbc \
	pokeblue_debug.gbc
patches := \
	pokered.patch \
	pokeblue.patch \
	pokegreen.patch

rom_obj := \
	audio.o \
	home.o \
	main.o \
	maps.o \
	ram.o \
	text.o \
	gfx/pics.o \
	gfx/sprites.o \
	gfx/tilesets.o

pokered_obj        := $(rom_obj:.o=_red.o)
pokeblue_obj       := $(rom_obj:.o=_blue.o)
pokegreen_obj      := $(rom_obj:.o=_green.o)
pokeblue_debug_obj := $(rom_obj:.o=_blue_debug.o)
pokered_vc_obj     := $(rom_obj:.o=_red_vc.o)
pokeblue_vc_obj    := $(rom_obj:.o=_blue_vc.o)
pokegreen_vc_obj   := $(rom_obj:.o=_green_vc.o)

# Release ROM names (the %.gbc link rule looks up objects via $(<name>_obj))
Pokemon_Red_Balanced_obj   := $(pokered_obj)
Pokemon_Blue_Balanced_obj  := $(pokeblue_obj)
Pokemon_Green_Balanced_obj := $(pokegreen_obj)


### Build tools

ifeq (,$(shell command -v sha1sum 2>/dev/null))
SHA1 := shasum
else
SHA1 := sha1sum
endif

RGBDS ?=
RGBASM  ?= $(RGBDS)rgbasm
RGBFIX  ?= $(RGBDS)rgbfix
RGBGFX  ?= $(RGBDS)rgbgfx
RGBLINK ?= $(RGBDS)rgblink

RGBASMFLAGS  ?= -Weverything -Wtruncation=1
RGBLINKFLAGS ?= -Weverything -Wtruncation=1
RGBFIXFLAGS  ?= -Weverything
RGBGFXFLAGS  ?= -Weverything


### Build targets

.SUFFIXES:
.SECONDEXPANSION:
.PRECIOUS:
.SECONDARY:
.PHONY: \
	all \
	red \
	blue \
	green \
	blue_debug \
	red_vc \
	blue_vc \
	green_vc \
	clean \
	tidy \
	compare \
	tools \
	test

all: $(roms)
red:        Pokemon_Red_Balanced.gbc
blue:       Pokemon_Blue_Balanced.gbc
green:      Pokemon_Green_Balanced.gbc
blue_debug: pokeblue_debug.gbc
red_vc:     pokered.patch
blue_vc:    pokeblue.patch
green_vc:   pokegreen.patch

clean: tidy
	find gfx \
	     \( -iname '*.1bpp' \
	        -o -iname '*.2bpp' \
	        -o -iname '*.pic' \) \
	     -delete

tidy:
	$(RM) $(roms) \
	      $(roms:.gbc=.sym) \
	      $(roms:.gbc=.map) \
	      $(patches) \
	      $(patches:.patch=_vc.gbc) \
	      $(patches:.patch=_vc.sym) \
	      $(patches:.patch=_vc.map) \
	      $(patches:%.patch=vc/%.constants.sym) \
	      $(pokered_obj) \
	      $(pokeblue_obj) \
	      $(pokegreen_obj) \
	      $(pokered_vc_obj) \
	      $(pokeblue_vc_obj) \
	      $(pokegreen_vc_obj) \
	      $(pokeblue_debug_obj) \
	      rgbdscheck.o
	$(MAKE) clean -C tools/

compare: $(roms) $(patches)
	@$(SHA1) -c roms.sha1

tools:
	$(MAKE) -C tools/

# Runs the CI tests locally (needs: pip install -r .github/requirements.txt).
# See docs/ci.md for the comparison checks, which need a build of the base commit.
PYTHON ?= python3
test: $(roms) $(patches)
	$(PYTHON) -m unittest discover -s .github/scripts -p 'test_*.py'
	$(PYTHON) .github/scripts/smoke_test.py Pokemon_Red_Balanced
	$(PYTHON) .github/scripts/smoke_test.py Pokemon_Blue_Balanced pokeblue_debug
	$(PYTHON) .github/scripts/smoke_test.py Pokemon_Green_Balanced
	$(PYTHON) .github/scripts/scenario_tests.py Pokemon_Red_Balanced pokered_vc
	$(PYTHON) .github/scripts/scenario_tests.py Pokemon_Blue_Balanced pokeblue_vc
	$(PYTHON) .github/scripts/scenario_tests.py Pokemon_Green_Balanced pokegreen_vc
	ruff check --config .github/ruff.toml .github/scripts


RGBASMFLAGS += -Q8 -P includes.asm
# Create a sym/map for debug purposes if `make` run with `DEBUG=1`
ifeq ($(DEBUG),1)
RGBASMFLAGS += -E
endif

$(pokered_obj):        RGBASMFLAGS += -D _RED
$(pokeblue_obj):       RGBASMFLAGS += -D _BLUE
$(pokegreen_obj):      RGBASMFLAGS += -D _GREEN
$(pokeblue_debug_obj): RGBASMFLAGS += -D _BLUE -D _DEBUG
$(pokered_vc_obj):     RGBASMFLAGS += -D _RED -D _RED_VC
$(pokeblue_vc_obj):    RGBASMFLAGS += -D _BLUE -D _BLUE_VC
# Green shares Red's code paths, so it uses Red's VC hooks and patch template
$(pokegreen_vc_obj):   RGBASMFLAGS += -D _GREEN -D _RED_VC

# $1 = VC base name (pokered), $2 = release ROM name (Pokemon_Red_Balanced)
define PATCH
$1.patch: $1_vc.gbc $2.gbc vc/$1.patch.template
	tools/make_patch $1_vc.sym $$^ $$@
endef
$(eval $(call PATCH,pokered,Pokemon_Red_Balanced))
$(eval $(call PATCH,pokeblue,Pokemon_Blue_Balanced))
$(eval $(call PATCH,pokegreen,Pokemon_Green_Balanced))

rgbdscheck.o: rgbdscheck.asm
	$(RGBASM) -o $@ $<

# Build tools when building the rom.
# This has to happen before the rules are processed, since that's when scan_includes is run.
ifeq (,$(filter clean tidy tools,$(MAKECMDGOALS)))

$(info $(shell $(MAKE) -C tools))

# The dep rules have to be explicit or else missing files won't be reported.
# As a side effect, they're evaluated immediately instead of when the rule is invoked.
# It doesn't look like $(shell) can be deferred so there might not be a better way.
preinclude_deps := includes.asm $(shell tools/scan_includes includes.asm)
define DEP
$1: $2 $$(shell tools/scan_includes $2) $(preinclude_deps) | rgbdscheck.o
	$$(RGBASM) $$(RGBASMFLAGS) -o $$@ $$<
endef

# Dependencies for objects (drop _red and _blue from asm file basenames)
$(foreach obj, $(pokered_obj), $(eval $(call DEP,$(obj),$(obj:_red.o=.asm))))
$(foreach obj, $(pokeblue_obj), $(eval $(call DEP,$(obj),$(obj:_blue.o=.asm))))
$(foreach obj, $(pokegreen_obj), $(eval $(call DEP,$(obj),$(obj:_green.o=.asm))))
$(foreach obj, $(pokeblue_debug_obj), $(eval $(call DEP,$(obj),$(obj:_blue_debug.o=.asm))))
$(foreach obj, $(pokered_vc_obj), $(eval $(call DEP,$(obj),$(obj:_red_vc.o=.asm))))
$(foreach obj, $(pokeblue_vc_obj), $(eval $(call DEP,$(obj),$(obj:_blue_vc.o=.asm))))
$(foreach obj, $(pokegreen_vc_obj), $(eval $(call DEP,$(obj),$(obj:_green_vc.o=.asm))))

endif


RGBLINKFLAGS += -d
Pokemon_Red_Balanced.gbc: RGBLINKFLAGS += -p 0x00
Pokemon_Blue_Balanced.gbc: RGBLINKFLAGS += -p 0x00
Pokemon_Green_Balanced.gbc: RGBLINKFLAGS += -p 0x00
pokeblue_debug.gbc: RGBLINKFLAGS += -p 0xff
pokered_vc.gbc:     RGBLINKFLAGS += -p 0x00
pokeblue_vc.gbc:    RGBLINKFLAGS += -p 0x00
pokegreen_vc.gbc:   RGBLINKFLAGS += -p 0x00

RGBFIXFLAGS += -jsv -n 0 -k 01 -l 0x33 -m MBC3+RAM+BATTERY -r 03
Pokemon_Red_Balanced.gbc: RGBFIXFLAGS += -p 0x00 -t "POKEMON RED"
Pokemon_Blue_Balanced.gbc: RGBFIXFLAGS += -p 0x00 -t "POKEMON BLUE"
# "POKEMON GREEN" is in the CGB boot ROM palette table, so it gets the green palette
Pokemon_Green_Balanced.gbc: RGBFIXFLAGS += -p 0x00 -t "POKEMON GREEN"
pokeblue_debug.gbc: RGBFIXFLAGS += -p 0xff -t "POKEMON BLUE"
pokered_vc.gbc:     RGBFIXFLAGS += -p 0x00 -t "POKEMON RED"
pokeblue_vc.gbc:    RGBFIXFLAGS += -p 0x00 -t "POKEMON BLUE"
pokegreen_vc.gbc:   RGBFIXFLAGS += -p 0x00 -t "POKEMON GREEN"

%.gbc: $$(%_obj) layout.link
	$(RGBLINK) $(RGBLINKFLAGS) -l layout.link -m $*.map -n $*.sym -o $@ $(filter %.o,$^)
	$(RGBFIX) $(RGBFIXFLAGS) $@


### Misc file-specific graphics rules

gfx/battle/move_anim_0.2bpp: tools/gfx += --trim-whitespace
gfx/battle/move_anim_1.2bpp: tools/gfx += --trim-whitespace

gfx/intro/blue_jigglypuff_1.2bpp: RGBGFXFLAGS += --columns
gfx/intro/blue_jigglypuff_2.2bpp: RGBGFXFLAGS += --columns
gfx/intro/blue_jigglypuff_3.2bpp: RGBGFXFLAGS += --columns
gfx/intro/red_nidorino_1.2bpp: RGBGFXFLAGS += --columns
gfx/intro/red_nidorino_2.2bpp: RGBGFXFLAGS += --columns
gfx/intro/red_nidorino_3.2bpp: RGBGFXFLAGS += --columns
gfx/intro/gengar.2bpp: RGBGFXFLAGS += --columns
gfx/intro/gengar.2bpp: tools/gfx += --remove-duplicates --preserve=0x19,0x76

gfx/credits/the_end.2bpp: tools/gfx += --interleave --png=$<

gfx/slots/red_slots_1.2bpp: tools/gfx += --trim-whitespace
gfx/slots/blue_slots_1.2bpp: tools/gfx += --trim-whitespace
gfx/slots/green_slots_1.2bpp: tools/gfx += --trim-whitespace

gfx/tilesets/%.2bpp: tools/gfx += --trim-whitespace
gfx/tilesets/reds_house.2bpp: tools/gfx += --preserve=0x48

gfx/trade/game_boy.2bpp: tools/gfx += --remove-duplicates


### Catch-all graphics rules

%.2bpp: %.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) -o $@ $<
	$(if $(tools/gfx),\
		tools/gfx $(tools/gfx) -o $@ $@ || $$($(RM) $@ && false))

%.1bpp: %.png
	$(RGBGFX) --colors dmg $(RGBGFXFLAGS) --depth 1 -o $@ $<
	$(if $(tools/gfx),\
		tools/gfx $(tools/gfx) --depth 1 -o $@ $@ || $$($(RM) $@ && false))

%.pic: %.2bpp
	tools/pkmncompress $< $@


### File extensions that are never generated and should be manually created

%.asm: ;
%.inc: ;
%.png: ;
%.pal: ;
%.bin: ;
%.blk: ;
%.bst: ;
%.rle: ;
