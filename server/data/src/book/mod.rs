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

pub mod diagram_layout;
pub mod recipe_diagram;

use crate::{
    Serverdata,
    book::{diagram_layout::diagram_layout, recipe_diagram::recipe_diagram},
};
use anyhow::Result;
use hurrycurry_locale::trm;
use hurrycurry_protocol::{
    Gamedata, Message,
    book::{Book, BookPage},
};

pub fn book(data: &Gamedata, serverdata: &Serverdata) -> Result<Book> {
    let mut pages = Vec::new();

    pages.push(BookPage::Contents {
        title: trm!("b.toc.title"),
        table: vec![],
    });
    let mut toc = Vec::new();

    for (name, repr) in serverdata.recipe_groups.clone() {
        let repr = repr.into_iter().collect::<Vec<_>>();
        let mut diagram = recipe_diagram(data, serverdata, &repr)?;
        diagram_layout(&mut diagram)?;
        let title = Message::Translation {
            id: format!("b.{name}.title"),
            params: vec![],
        };
        toc.push((title.clone(), pages.len()));
        pages.push(BookPage::Recipe {
            title,
            description: Message::Translation {
                id: format!("b.{name}.desc"),
                params: vec![],
            },
            diagram,
        });
    }

    if let BookPage::Contents { table, .. } = &mut pages[0] {
        *table = toc;
    }
    Ok(Book { pages })
}

pub fn print_book(data: &Gamedata, serverdata: &Serverdata) -> Result<()> {
    let book = book(data, serverdata)?;
    println!("{}", serde_json::to_string_pretty(&book).unwrap());
    Ok(())
}
