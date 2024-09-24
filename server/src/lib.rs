/*
    Hurry Curry! - a game about cooking
    Copyright 2024 metamuffin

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
#![feature(
    if_let_guard,
    map_many_mut,
    let_chains,
    iterator_try_collect,
    isqrt,
    trait_upcasting,
    stmt_expr_attributes
)]
pub mod commands;
pub mod data;
pub mod entity;
pub mod interaction;
pub mod message;
pub mod network;
pub mod scoreboard;
pub mod server;
pub mod state;

use hurrycurry_protocol::glam::Vec2;

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub struct ConnectionID(pub i64);

pub trait InterpolateExt {
    fn exp_to(&mut self, target: Self, dt: f32);
}
impl InterpolateExt for Vec2 {
    fn exp_to(&mut self, target: Self, dt: f32) {
        self.x = target.x + (self.x - target.x) * (-dt).exp();
        self.y = target.y + (self.y - target.y) * (-dt).exp();
    }
}
impl InterpolateExt for f32 {
    fn exp_to(&mut self, target: Self, dt: f32) {
        *self = target + (*self - target) * (-dt).exp();
    }
}
