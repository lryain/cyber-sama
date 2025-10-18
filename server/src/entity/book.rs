/*
    Hurry Curry! - a game about cooking
    Copyright (C) 2025 Hurry Curry! Contributors

    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU Affero General Public License as published by
    the Free Software Foundation, version 3 of the License only.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU Affero General Public License for more details.

    You should have received a copy of the GNU Affero General Public License
    along with this program.  If not, see <https://www.gnu.org/licenses/>.

*/
use super::{Entity, EntityContext};
use anyhow::Result;
use hurrycurry_locale::TrError;
use hurrycurry_protocol::{ItemLocation, Menu, PacketC, PlayerID, glam::IVec2};

#[derive(Debug, Clone)]
pub struct Book(pub IVec2);

impl Entity for Book {
    fn interact(
        &mut self,
        c: EntityContext<'_>,
        pos: Option<ItemLocation>,
        _player: PlayerID,
    ) -> Result<bool, TrError> {
        if pos == Some(ItemLocation::Tile(self.0)) {
            if let Some(r) = c.replies {
                r.push(PacketC::Menu(Menu::Book(c.serverdata.book.clone())));
            }
            return Ok(true);
        }
        Ok(false)
    }
}
