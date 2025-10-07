# Hurry Curry! - a game about cooking
# Copyright (C) 2025 Hurry Curry! contributors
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
.PHONY: all clean
all: main.js locales
locales: $(patsubst ../locale/%.ini,locale/%.json,$(wildcard ../locale/*.ini))
clean:
	$(RM) main.js
	$(RM) -r locale

main.js: main.ts $(wildcard *.ts)
	esbuild $< --bundle --outfile=$@ --target=esnext --format=esm

LT = ../target/release/localetool

$(LT): $(shell find ../server/locale-export -type f)
	{ cd ..; cargo $(CARGOFLAGS) build --release --bin localetool; }

# include ../book/locale/%.ini when it works again
locale/%.json: $(LT) ../locale/%.ini ../locale/en.ini ../book/locale/en.ini
	@mkdir -p locale
	$(LT) export-json $@ $(wordlist 2,99,$(^))
