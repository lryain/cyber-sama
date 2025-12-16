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
use hurrycurry_protocol::{
    PacketC, TileIndex,
    glam::{IVec2, Vec2, vec2},
};

#[derive(Debug, Clone)]
pub struct PlayerPortalPair {
    a_i: IVec2,
    b_i: IVec2,
    a_f: Vec2,
    b_f: Vec2,
    in_tile: TileIndex,
    out_tile: TileIndex,
    a_out: bool,
    b_out: bool,
}
impl PlayerPortalPair {
    pub fn new(a: IVec2, b: IVec2, in_tile: TileIndex, out_tile: TileIndex) -> Self {
        Self {
            a_i: a,
            b_i: b,
            a_f: a.as_vec2() + vec2(0.5, 0.5),
            b_f: b.as_vec2() + vec2(0.5, 0.5),
            in_tile,
            out_tile,
            a_out: true,
            b_out: true,
        }
    }
}
impl Entity for PlayerPortalPair {
    fn tick(&mut self, c: EntityContext) -> Result<(), TrError> {
        let qn = |p, r| {
            let mut o = None;
            c.game
                .players_spatial_index
                .query(p, r, |pid, _| o = Some(pid));
            o
        };

        if self.a_out && qn(self.a_f, 1.5).is_none() {
            c.game.set_tile(self.a_i, Some(self.in_tile));
            self.a_out = false;
            return Ok(());
        }

        if self.b_out && qn(self.b_f, 1.5).is_none() {
            c.game.set_tile(self.b_i, Some(self.in_tile));
            self.b_out = false;
            return Ok(());
        }

        if !self.a_out
            && let Some(player) = qn(self.a_f, 0.5)
            && let Some(p) = c.game.players.get_mut(&player)
        {
            p.movement.position = self.b_f;
            c.packet_out.push_back(PacketC::MovementSync { player });
            c.game.set_tile(self.b_i, Some(self.out_tile));
            self.b_out = true;
            return Ok(());
        }

        if !self.b_out
            && let Some(player) = qn(self.b_f, 0.5)
            && let Some(p) = c.game.players.get_mut(&player)
        {
            p.movement.position = self.a_f;
            c.packet_out.push_back(PacketC::MovementSync { player });
            c.game.set_tile(self.a_i, Some(self.out_tile));
            self.a_out = true;
            return Ok(());
        }

        Ok(())
    }
}
