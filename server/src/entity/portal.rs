use super::EntityT;
use crate::{
    data::Gamedata,
    game::{interact_effect, Tile},
};
use anyhow::{anyhow, Result};
use hurrycurry_protocol::{glam::IVec2, ItemLocation, PacketC};
use std::collections::{HashMap, VecDeque};

#[derive(Debug, Default, Clone)]
pub struct Portal {
    pub(super) from: IVec2,
    pub(super) to: IVec2,
}

impl EntityT for Portal {
    fn tick(
        &mut self,
        data: &Gamedata,
        points: &mut i64,
        packet_out: &mut VecDeque<PacketC>,
        tiles: &mut HashMap<IVec2, Tile>,
        _dt: f32,
    ) -> Result<()> {
        let [from, to] = tiles
            .get_many_mut([&self.from, &self.to])
            .ok_or(anyhow!("conveyor does ends in itself"))?;

        if from.item.is_some() {
            interact_effect(
                data,
                true,
                &mut to.item,
                ItemLocation::Tile(self.to),
                &mut from.item,
                ItemLocation::Tile(self.from),
                Some(to.kind),
                packet_out,
                points,
                true,
            );
        }

        Ok(())
    }
}
