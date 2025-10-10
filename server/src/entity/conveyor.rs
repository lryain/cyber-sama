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
use crate::interaction::interact;
use anyhow::{Result, anyhow, bail};
use hurrycurry_protocol::{ItemLocation, glam::IVec2};

#[derive(Debug, Clone)]
pub struct Conveyor {
    pub(super) from: IVec2,
    pub(super) to: IVec2,
    pub(super) cooldown: f32,
    pub(super) max_cooldown: f32,
}

impl Entity for Conveyor {
    fn tick(&mut self, c: EntityContext) -> Result<()> {
        let from = c
            .game
            .tiles
            .get(&self.from)
            .ok_or(anyhow!("conveyor from missing"))?;

        if from.item.is_some() {
            self.cooldown += c.dt;
            if self.cooldown < self.max_cooldown {
                return Ok(());
            }
            self.cooldown = 0.;

            if self.from == self.to {
                bail!("conveyor does ends in itself")
            }
            let [Some(from), Some(to)] = c.game.tiles.get_disjoint_mut([&self.from, &self.to])
            else {
                bail!("at least one conveyor end not on map");
            };

            interact(
                &c.game.data,
                true,
                Some(to.kind),
                None,
                &mut to.item,
                ItemLocation::Tile(self.to),
                &mut from.item,
                ItemLocation::Tile(self.from),
                &mut c.game.score,
                c.score_changed,
                true,
                c.packet_out,
            );
        }

        Ok(())
    }
}
