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
all: $(patsubst %.ts,%.yaml,$(wildcard recipes/*.ts))
graphs: $(patsubst %.ts,%.svg,$(wildcard recipes/*.ts))

recipes/%.yaml: recipes/%.ts
	DENO_NO_UPDATE_CHECK=1 deno run $< > $@

recipes/%.gv.txt: recipes/%.yaml
	{ cd .. && cargo +nightly run --release --bin graph $(patsubst recipes/%.yaml,%,$<); } > $@

recipes/%.svg: recipes/%.gv.txt
	dot -Tsvg -Kdot >$@<$<

clean:
	rm -fr recipes/*.{yaml,gv.txt,svg}
