use crate::render::{AtlasLayout, SpriteRenderer};
use sdl2::keyboard::KeyboardState;

pub struct Menu {}

impl Menu {
    pub fn new() -> Self {
        Self {}
    }
    pub fn tick(&mut self, dt: f32, keyboard: &KeyboardState, layout: &AtlasLayout) {}
    pub fn draw(&self, ctx: &mut SpriteRenderer) {

        


    }
}
