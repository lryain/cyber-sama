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
class_name ServerService
extends Service

func name():
	return "Server"

func arguments():
	var args = []
	if Global.get_setting("server.data_path") != "":
		args.push_back("--data-dir")
		args.push_back(Global.get_setting("server.data_path"))
	if Global.get_setting("server.name") != "":
		args.push_back("--server-name")
		args.push_back(Global.get_setting("server.name"))
	if Global.get_setting("server.mdns"):
		args.push_back("--mdns")
	if Global.get_setting("server.upnp"):
		args.push_back("--upnp")
	if Global.get_setting("server.register"):
		args.push_back("--register")
	return args

func exe_path() -> String:
	var path: String = Global.get_setting("server.binary_path")
	if path != "": return path
	else: return "hurrycurry-server"

func test_port():
	return 27032
