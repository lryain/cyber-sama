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
mod customer;
mod dishwasher;
mod frank;
mod simple;
mod waiter;

pub use customer::{Customer, CustomerConfig};
pub use dishwasher::DishWasher;
pub use frank::Frank;
use hurrycurry_protocol::PlayerID;
pub use simple::Simple;
pub use waiter::Waiter;

pub type BotAlgoConstructor = fn(PlayerID) -> crate::DynBotAlgo;

#[allow(clippy::type_complexity)]
pub const ALGO_CONSTRUCTORS: &[(&str, BotAlgoConstructor)] = &[
    ("simple", |p| Box::new(Simple::new(p))),
    ("waiter", |p| Box::new(Waiter::new(p))),
    ("dishwasher", |p| Box::new(DishWasher::new(p))),
    ("customer", |p| Box::new(Customer::new(p))),
    ("frank", |p| Box::new(Frank::new(p))),
];
