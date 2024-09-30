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

SERVER = ../target/release/hurrycurry-server
REPLAYTOOL = ../target/release/hurrycurry-replaytool

.PHONY: all
all: $(SERVER) $(REPLAYTOOL)
clean:

$(SERVER): $(shell find protocol src -type f)
	cargo $(CARGOFLAGS) build --release
$(REPLAYTOOL): $(shell find protocol replaytool -type f)
	{ cd replaytool; cargo $(CARGOFLAGS) build --release; }

