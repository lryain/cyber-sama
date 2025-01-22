# Hurry Curry! - a game about cooking
# Copyright 2024 metamuffin
# Copyright 2024 tpart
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
ifdef GODOT
GODOT := $(GODOT)
else
GODOT := godot
endif

.PHONY: assets clean all
all: .godot/import-finished icons/adaptive-background.png icons/adaptive-foreground.png

clean:
	rm -f menu/book/book_*.webp
	rm -f icons/adaptive-foreground.png icons/adaptive-background.png
	rm .godot/import-finished

.godot/import-finished:
	if test ! -e $@; then $(GODOT) --headless --import project.godot; fi
	touch $@

icons/adaptive-background.png: 
	ffmpeg -f lavfi -i "color=color=#E28142,scale=432x432" -frames:v 1 -y $@
icons/adaptive-foreground.png: icons/main.png
	ffmpeg -f image2 -i $< -vf "scale=280x280,pad=432:432:(ow-iw)/2:(oh-ih)/2:0x00000000" -frames:v 1 -y $@
