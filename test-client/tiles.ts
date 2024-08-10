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

type Component = (ctx: CanvasRenderingContext2D) => void
function base(fill: string, stroke?: string, stroke_width?: number): Component {
    return c => {
        c.fillStyle = fill;
        c.strokeStyle = stroke ?? "black";
        c.lineWidth = stroke_width ?? 0.05
        c.lineJoin = "miter"
        c.lineCap = "square"
        c.fillRect(
            -0.5,
            -0.5,
            1,
            1
        )
        if (stroke) c.strokeRect(
            -0.5 + c.lineWidth / 2,
            -0.5 + c.lineWidth / 2,
            1 - c.lineWidth,
            1 - c.lineWidth
        )
    }
}
function rect(inset: number, fill: string, stroke?: string, stroke_width?: number): Component {
    return c => {
        c.fillStyle = fill;
        c.strokeStyle = stroke ?? "black";
        c.lineWidth = stroke_width ?? 0.05
        c.lineJoin = "round"
        c.lineCap = "round"
        c.fillRect(
            -0.5 + inset,
            -0.5 + inset,
            1 - inset * 2,
            1 - inset * 2
        )
        if (stroke) c.strokeRect(
            -0.5 + inset,
            -0.5 + inset,
            1 - inset * 2,
            1 - inset * 2
        )
    }
}
function circle(radius: number, fill: string, stroke?: string, stroke_width?: number): Component {
    return c => {
        c.fillStyle = fill;
        c.strokeStyle = stroke ?? "black";
        c.lineWidth = stroke_width ?? 0.05
        c.beginPath()
        c.arc(0.0, 0.0, radius, 0, Math.PI * 2)
        if (stroke) c.stroke()
        c.fill()
    }
}
function cross(size: number, stroke: string, stroke_width = 0.05): Component {
    return c => {
        c.strokeStyle = stroke
        c.lineWidth = stroke_width
        c.lineCap = "round"
        c.beginPath()
        c.moveTo(-size, -size)
        c.lineTo(size, size)
        c.moveTo(size, -size)
        c.lineTo(-size, size)
        c.stroke()
    }
}

function arrange_items(...items: string[]): Component[] {
    return items.flatMap((item, index) => {
        const t = index / items.length * Math.PI * 2.
        const radius = items.length == 1 ? 0 : (0.4 / items.length)
        const off_x = Math.sin(t) * radius
        const off_y = Math.cos(t) * radius
        const scale = 1. / Math.sqrt(items.length)
        return c => {
            for (const comp of ITEMS[item]) {
                c.save()
                c.translate(off_x, off_y)
                c.scale(scale, scale)
                comp(c)
                c.restore()
            }
        }
    })
}

const door: Component = c => {
    c.fillStyle = "#ff9843"
    c.fillRect(-0.5, -0.1, 1, 0.2)
}

const plate = [circle(0.4, "#b6b6b6", "#f7f7f7", 0.02)];
const pot = [circle(0.35, "rgb(29, 29, 29)", "rgb(39, 39, 39)", 0.04)];
const foodprocessor = [circle(0.35, "rgb(86, 168, 189)", "rgb(88, 222, 255)", 0.04)];
const burned = [circle(0.3, "rgb(61, 18, 0)"), cross(0.2, "red", 0.02)]
const leek = [circle(0.3, "rgb(50, 133, 17)")]

const ITEMS: { [key: string]: Component[] } = {
    "pot": pot,
    "foodprocessor": foodprocessor,
    "leek": leek,
    "leek-foodprocessor": [...foodprocessor, ...leek],
    "leek-pot": [...pot, ...leek],
    "raw-steak": [circle(0.3, "#cc3705")],
    "raw-steak-pot": [...pot, circle(0.3, "#cc3705")],
    "steak-pot": [...pot, circle(0.3, "#702200")],
    "burned-pot": [...pot, ...burned],
    "steak": [circle(0.3, "#702200")],
    "flour": [circle(0.3, "#d8c9c2")],
    "flour-foodprocessor": [...foodprocessor, circle(0.3, "#d8c9c2")],
    "dough": [circle(0.3, "#b38d7d")],
    "dough-foodprocessor": [...foodprocessor, circle(0.3, "#b38d7d")],
    "bread": [circle(0.3, "#853e20")],
    "bread-slice": [circle(0.3, "#853e20")],
    "tomato": [circle(0.3, "#d63838")],
    "tomato-foodprocessor": [...foodprocessor, circle(0.3, "#d63838")],
    "tomato-juice-foodprocessor": [...foodprocessor, circle(0.3, "#b80000")],
    "tomato-juice-pot": [...pot, circle(0.3, "#b80000")],
    "leek-tomato-juice-pot": [...pot, circle(0.3, "#dd5800")],
    "tomato-soup-pot": [...pot, circle(0.3, "#ff2600")],
    "tomato-soup-plate": [...plate, circle(0.3, "#ff2600")],
    "burned": burned,
    "sliced-tomato": [circle(0.3, "#d16363", "#d63838", 0.08)],
    "plate": plate,
    "dirty-plate": [circle(0.4, "#947a6f", "#d3a187", 0.02)],

    "steak-plate": [...plate, ...arrange_items("steak")],
    "bread-slice-plate": [...plate, ...arrange_items("bread-slice")],
    "sliced-tomato-plate": [...plate, ...arrange_items("sliced-tomato")],
    "bread-slice-steak-plate": [...plate, ...arrange_items("bread-slice", "steak")],
    "bread-slice-sliced-tomato-plate": [...plate, ...arrange_items("bread-slice", "sliced-tomato")],
    "sliced-tomato-steak-plate": [...plate, ...arrange_items("sliced-tomato", "steak")],
    "bread-slice-sliced-tomato-steak-plate": [...plate, ...arrange_items("bread-slice", "sliced-tomato", "steak")],
}

const table = [base("rgb(133, 76, 38)")];
const floor = [base("#333", "#222", 0.05)];
const counter = [base("rgb(182, 172, 164)")];
const crate = (i: string) => [base("#60701e", "#b9da37", 0.05), ...ITEMS[i]];

const TILES: { [key: string]: Component[] } = {
    "floor": floor,
    "street": [base("rgb(19, 19, 19)")],
    "table": table,
    "door": [...floor, door],
    "chair": [...floor, circle(0.45, "rgb(136, 83, 41)")],
    "wall": [base("rgb(0, 14, 56)")],
    "wall-window": [base("rgb(19, 40, 102)")],
    "counter": counter,
    "counter-window": [base("rgb(233, 233, 233)")],
    "grass": [base("rgb(0, 107, 4)")],
    "path": [base("rgb(100, 80, 55)")],
    "conveyor": [base("rgb(107, 62, 128)")],
    "tree": [base("rgb(1, 82, 4)")],
    "cuttingboard": [...counter, rect(0.3, "rgb(158, 236, 68)", "rgb(158, 236, 68)", 0.2)],
    "trash": [...floor, circle(0.4, "rgb(20, 20, 20)"), cross(0.3, "rgb(90, 36, 36)")],
    "sink": [base("rgb(131, 129, 161)", "rgb(177, 174, 226)", 0.2)],
    "oven": [base("rgb(241, 97, 61)", "rgb(109, 84, 84)", 0.3)],
    "freezer": [base("rgb(61, 97, 241)", "rgb(84, 88, 109)", 0.3)],
    "stove": [...counter, circle(0.4, "#444", "#999")],
    "book": [...counter, rect(0.2, "rgb(88, 44, 7)")],

    "flour-crate": crate("flour"),
    "raw-steak-crate": crate("raw-steak"),
    "tomato-crate": crate("tomato"),
    "leek-crate": crate("leek"),
}

function debug_label(ctx: CanvasRenderingContext2D, name: string) {
    ctx.save()
    ctx.font = "10px sans-serif"
    ctx.fillStyle = "white"
    ctx.strokeStyle = "black"
    ctx.lineWidth = 1
    ctx.textAlign = "center"
    ctx.textBaseline = "middle"
    ctx.scale(0.03, 0.03)
    ctx.strokeText(name, 0, 0)
    ctx.fillText(name, 0, 0)
    ctx.restore()
}

export function draw_item_sprite(ctx: CanvasRenderingContext2D, name: string) {
    const comps = ITEMS[name]
    if (comps) {
        for (const c of comps) {
            c(ctx)
        }
    } else {
        circle(0.4, "#f0f")(ctx)
        debug_label(ctx, name)
    }
}
export function draw_tile_sprite(ctx: CanvasRenderingContext2D, name: string) {
    const comps = TILES[name]
    if (comps) {
        for (const c of comps) {
            c(ctx)
        }
    } else {
        base("#f0f")(ctx)
        debug_label(ctx, name)
    }

}