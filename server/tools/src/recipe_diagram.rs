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

use anyhow::Result;
use hurrycurry_protocol::{
    Gamedata, ItemIndex, Message, Recipe, RecipeIndex,
    book::{Diagram, DiagramEdge, DiagramNode},
    glam::Vec2,
};
use hurrycurry_server::data::Serverdata;
use std::collections::{BTreeMap, BTreeSet, HashSet};

pub(crate) fn recipe_diagram(
    data: &Gamedata,
    serverdata: &Serverdata,
    target_items: &[String],
) -> Result<Diagram> {
    let ambient_items = serverdata
        .initial_map
        .iter()
        .flat_map(|(_, (_, item))| item)
        .copied()
        .collect::<HashSet<_>>();

    let mut need = BTreeSet::from_iter(
        target_items
            .iter()
            .map(|name| data.get_item_by_name(name).unwrap()),
    );
    let mut have = BTreeSet::<ItemIndex>::new();
    let mut recipes = BTreeSet::new();

    #[derive(PartialEq, PartialOrd, Eq, Ord)]
    struct GraphRecipe {
        index: RecipeIndex,
        inputs: Vec<ItemIndex>,
        outputs: Vec<ItemIndex>,
    }

    while let Some(item) = need.pop_last() {
        for (ri, r) in data.recipes() {
            if r.outputs().contains(&item) {
                let gr = GraphRecipe {
                    inputs: r
                        .inputs()
                        .iter()
                        .filter(|i| !ambient_items.contains(i))
                        .copied()
                        .collect(),
                    outputs: r
                        .outputs()
                        .iter()
                        .filter(|i| !ambient_items.contains(i))
                        .copied()
                        .collect(),
                    index: ri,
                };
                need.extend(&gr.inputs);
                have.extend(&gr.outputs);
                recipes.insert(gr);
            }
        }
    }

    let mut diag = Diagram::default();
    let mut item_index = BTreeMap::new();
    for i in have {
        item_index.insert(i, diag.nodes.len());
        diag.nodes.push(DiagramNode {
            label: Message::Item(i),
            position: Vec2::ZERO,
            color: None,
            shape: None,
        });
    }
    for r in recipes {
        let index = diag.nodes.len();
        let recipe = data.recipe(r.index);
        let (kind, color) = match recipe {
            Recipe::Passive { .. } => ("Passive", "#c4a32b"),
            Recipe::Active { .. } => ("Active", "#47c42b"),
            Recipe::Instant { .. } => ("Instant", "#5452d8"),
        };
        diag.nodes.push(DiagramNode {
            position: Vec2::ZERO,
            label: Message::Text(if let Some(tile) = recipe.tile() {
                format!("{kind} on {}", data.tile_name(tile))
            } else {
                format!("{kind}")
            }),
            color: Some(color.to_string()),
            shape: Some("box".to_string()),
        });

        for i in r.inputs {
            eprintln!("{}", data.item_name(i));
            diag.edges.push(DiagramEdge {
                src: item_index[&i],
                dst: index,
                label: None,
            });
        }
        for o in r.outputs {
            diag.edges.push(DiagramEdge {
                src: index,
                dst: item_index[&o],
                label: None,
            });
        }
    }

    Ok(diag)
}
