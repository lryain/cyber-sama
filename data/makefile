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
SETS = default none anticurry
ALL = $(patsubst %,recipes/%.yaml,$(SETS)) book.json
all: $(ALL)
graphs: recipes/default.svg

JSR = deno run

recipes/none.yaml:
	echo > $@
recipes/anticurry.yaml: recipes/default.yaml
	recipes/anticurry.sed < $< > $@~ && cp $@~ $@
recipes/default.yaml: recipes/default.js
	DENO_NO_UPDATE_CHECK=1 $(JSR) $< > $@~ && cp $@~ $@

recipes/%.gv.txt: recipes/%.yaml
	{ pushd .. >/dev/null; cargo $(CARGOFLAGS) run --release --bin hurrycurry-tools -- graph; popd >/dev/null; } > $@~ && cp $@~ $@
book.json:
	{ pushd .. >/dev/null; cargo $(CARGOFLAGS) run --release --bin hurrycurry-tools -- book; popd >/dev/null; } > $@~ && cp $@~ $@

recipes/%.svg: recipes/%.gv.txt
	dot -Tsvg -Kdot < $< > $@~ && cp $@~ $@

clean:
	$(RM) $(ALL)
