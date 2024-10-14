# Hurry Curry! - a game about cooking
# Copyright 2024 metamuffin
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as published by
# the Free Software Foundation, version 3 of the License only.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.
#

LOCALES = $(patsubst ../locale/%.ini,po/%.po,$(wildcard ../locale/*.ini))

.PHONY: assets clean all locales
all: .godot/import-finished locales icons/adaptive-background.png icons/adaptive-foreground.png
locales: $(LOCALES)

LT = ../target/release/localetool

clean:
	rm -f menu/book/book_*.webp
	rm -f icons/adaptive-foreground.png icons/adaptive-background.png

.godot/import-finished: $(LOCALES)
	if not test -e $@; then godot --headless --import project.godot; fi
	touch $@

$(LT): $(shell find ../locale/tools -type f)
	{ cd ..; cargo $(CARGOFLAGS) build --release --bin localetool; }

po/locales.csv: $(LT)
	@mkdir -p po
	$(LT) export-godot-csv ../locale $@

po/%.po: $(LT) ../locale/%.ini ../book/locale/%.ini ../locale/en.ini ../book/locale/en.ini 
	@mkdir -p po
	$(LT) export-po $@ $(wordlist 2,99,$(^))

icons/adaptive-background.png: 
	ffmpeg -f lavfi -i "color=color=#E28142,scale=432x432" -frames:v 1 -y $@
icons/adaptive-foreground.png: icons/main.png
	ffmpeg -f image2 -i $< -vf "scale=280x280,pad=432:432:(ow-iw)/2:(oh-ih)/2:0x00000000" -frames:v 1 -y $@
