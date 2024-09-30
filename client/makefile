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
.PHONY: assets clean all locales
all: assets locales
assets: menu/book/book_01.webp
locales: $(patsubst ../locale/%.ini,po/%.po,$(wildcard ../locale/*.ini))

LT = ../target/release/localetool

clean:
	rm -f menu/book/book_*.webp

menu/book/book_01.webp:
	@echo Downloading recipe book...
	@mkdir -p menu/book
	@curl -L https://s.metamuffin.org/static/hurrycurry/book.webp.tar.zst | tar -xC menu/book

$(LT): $(shell find ../locale/tools -type f)
	{ cd ..; cargo $(CARGOFLAGS) build --release --bin localetool; }

po/locales.csv: $(LT)
	@mkdir -p po
	$(LT) export-godot-csv ../locale $@

po/%.po: ../locale/%.ini $(LT) ../locale/en.ini
	@mkdir -p po
	$(LT) export-po $< $@ --fallback ../locale/en.ini
