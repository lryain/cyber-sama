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

use crate::{diagram_layout::diagram_layout, recipe_diagram::recipe_diagram};
use anyhow::Result;
use hurrycurry_protocol::{
    Gamedata, Message,
    book::{Book, BookPage},
};
use hurrycurry_server::data::Serverdata;

pub fn book(data: &Gamedata, serverdata: &Serverdata) -> Result<Book> {
    let mut pages = Vec::new();

    for item in ["plate:cheese-leek-soup", "plate:seared-patty,sliced-bun"] {
        let mut diagram = recipe_diagram(data, serverdata, &[item.to_owned()])?;
        diagram_layout(&mut diagram)?;
        pages.push(BookPage::Recipe {
            description: Message::Text("Some text goes here...".to_string()),
            instruction: Message::Text("Some text goes here...".to_string()),
            diagram,
        });
    }

    Ok(Book { pages })
}

pub fn print_book(data: &Gamedata, serverdata: &Serverdata) -> Result<()> {
    let book = book(data, serverdata)?;
    println!("{}", serde_json::to_string_pretty(&book).unwrap());
    Ok(())
}
