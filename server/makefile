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

SERVER = ../target/release/hurrycurry-server
REPLAYTOOL = ../target/release/hurrycurry-replaytool
DISCOVER = ../target/release/hurrycurry-discover
BOT = ../target/release/hurrycurry-bot
EDITOR = ../target/release/hurrycurry-editor

.PHONY: all clean server replaytool discover bot editor
all: server replaytool discover bot editor
server: $(SERVER)
replaytool: $(REPLAYTOOL)
discover: $(DISCOVER)
bot: $(BOT)
editor: $(EDITOR)
clean:

$(SERVER): $(shell find protocol src -type f)
	cargo $(CARGOFLAGS) build --release
$(REPLAYTOOL): $(shell find protocol replaytool -type f)
	{ cd replaytool; cargo $(CARGOFLAGS) build --release; }
$(BOT): $(shell find protocol bot client-lib -type f)
	{ cd bot; cargo $(CARGOFLAGS) build --release; }
$(DISCOVER): $(shell find protocol discover -type f)
	{ cd discover; cargo $(CARGOFLAGS) build --release; }
$(EDITOR): $(shell find protocol client-lib editor -type f)
	{ cd editor; cargo $(CARGOFLAGS) build --release; }

