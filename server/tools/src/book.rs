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
    ItemIndex, Message,
    book::{Book, BookPage},
};

pub fn book() -> Result<Book> {
    let mut diagram = recipe_diagram(&["plate:cheese-leek-soup".to_owned()])?;
    diagram_layout(&mut diagram)?;

    let mut pages = Vec::new();

    pages.push(BookPage::Recipe {
        description: Message::Item(ItemIndex(0)),
        instruction: Message::Item(ItemIndex(0)),
        diagram,
    });

    Ok(Book { pages })
}

pub fn print_book() -> Result<()> {
    let book = book()?;
    println!("{}", serde_json::to_string_pretty(&book).unwrap());
    Ok(())
}
