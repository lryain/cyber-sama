use crate::{
    game::ActiveRecipe,
    protocol::{ItemIndex, TileIndex},
    recipes::{Action, Gamedata},
};
use log::{debug, info};
use std::collections::BTreeSet;
use Out::*;

pub enum Out {
    Take(usize),
    Put,
    Produce(ItemIndex),
    Consume(usize),
    SetActive(Option<f32>),
}

pub fn interact(
    data: &Gamedata,
    edge: bool,
    tile: TileIndex,
    active: &mut Option<ActiveRecipe>,
    mut items: Vec<ItemIndex>,
    mut hand: Option<ItemIndex>,
    mut out: impl FnMut(Out),
) {
    let mut allowed = BTreeSet::new();
    for r in &data.recipes {
        if r.tile == tile {
            allowed.extend(r.inputs.clone())
        }
    }
    if !edge {
        debug!("falling edge");
        if let Some(ac) = active {
            if matches!(data.recipes[ac.recipe].action, Action::Active(_)) {
                debug!("workers--");
                ac.working -= 1;
            }
        }
        return;
    }

    if hand.is_none() {
        debug!("rising edge");
        if let Some(active) = active {
            if matches!(data.recipes[active.recipe].action, Action::Active(_)) {
                debug!("workers++");
                active.working += 1;
            }
        }
    }

    if active.is_none() && !items.is_empty() && hand.is_none() {
        out(Take(items.len() - 1));
        return;
    }

    if active.is_none() {
        if let Some(hi) = hand {
            if allowed.contains(&hi) {
                out(Put);
                items.push(hi);
                hand = None;
            }
        }
    }

    if hand.is_none() && active.is_none() {
        'rloop: for (ri, r) in data.recipes.iter().enumerate() {
            if tile != r.tile {
                continue;
            }
            let mut inputs = r.inputs.clone();
            for i in &items {
                debug!("take {i:?} {inputs:?}");
                let Some(pos) = inputs.iter().position(|e| e == i) else {
                    continue 'rloop;
                };
                inputs.remove(pos);
            }
            debug!("end {inputs:?}");
            if !inputs.is_empty() {
                continue;
            }

            match r.action {
                Action::Passive(_) => {
                    info!("use passive recipe {ri}");
                    *active = Some(ActiveRecipe {
                        recipe: ri,
                        progress: 0.,
                        working: 1,
                    });
                    break 'rloop;
                }
                Action::Active(_) => {
                    info!("use active recipe {ri}");
                    *active = Some(ActiveRecipe {
                        recipe: ri,
                        progress: 0.,
                        working: 1,
                    });
                    break 'rloop;
                }
                Action::Instant => {
                    info!("use instant recipe {ri}");
                    for _ in 0..items.len() {
                        out(Consume(0))
                    }
                    for i in &r.outputs {
                        out(Produce(*i));
                    }
                    if !r.outputs.is_empty() {
                        out(Take(r.outputs.len() - 1));
                    }
                    items.clear();
                    break 'rloop;
                }
                Action::Never => (),
            }
        }
    }
}

pub fn tick_tile(
    dt: f32,
    data: &Gamedata,
    _tile: TileIndex,
    active: &mut Option<ActiveRecipe>,
    items: Vec<ItemIndex>,
    mut out: impl FnMut(Out),
) {
    if let Some(a) = active {
        let r = &data.recipes[a.recipe];
        a.progress += a.working as f32 * dt / r.action.duration();
        if a.progress >= 1. {
            for _ in 0..items.len() {
                out(Consume(0))
            }
            for i in &r.outputs {
                out(Produce(*i));
            }
            out(SetActive(None));
            active.take();
        } else {
            out(SetActive(Some(a.progress)));
        }
    }
}
