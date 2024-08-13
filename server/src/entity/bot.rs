use super::{EntityContext, Entity};
use anyhow::Result;
use hurrycurry_bot::BotAlgo;

pub struct BotDriver {
    algo: Box<dyn BotAlgo>,
}

impl Entity for BotDriver {
    fn tick(&mut self, c: EntityContext<'_>) -> Result<()> {
        Ok(())
    }
}
