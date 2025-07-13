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
.PHONY: all client pixel-client test-client server clean data book
all: data server client test-client book

data:
	make -C data all
server: data
	make -C server all
client:
	make -C client all
pixel-client:
	make -C pixel-client all
test-client:
	make -C test-client all
book:
	make -C book most

clean:
	make -C data clean
	make -C server clean
	make -C client clean
	make -C pixel-client clean
	make -C test-client clean
	cargo $(CARGOFLAGS) clean
