# Site and formwork language

| | |
|---|---|
| Status | Draft v0.1 |
| Last reviewed | 2026-12-13 |
| Capability | Site layout, digging, and concrete forms and pours |
| Used by | greenhouse (climate battery pit, slab, piers and pads); any future slab, pad or footing |

Standard: [Approved Languages](../approved-languages.md). Builds on [Build sheets](../build-sheets.md) rule 5: measure from what's on site that day.

## What it covers

Where things go on the ground and how to ask for one to move: sides, form boards, references, distances and heights, and the plan drawing that goes with them. It does not cover how to build forms or place concrete; that is in each project's build sheet.

## Terms

| Term | Means | Say instead of |
|---|---|---|
| **N, S, E, W** (sides) | Compass sides as shown by the north arrow on the project's site plan. Each project's site plan says once how its north relates to true north. | Left, right, front, back, "this end", "the long side", "the gazebo end" |
| **NE, NW, SE, SW** (corners) | The corner between two named sides. | "That corner", "the far corner" |
| **Wall, line** (a face) | A wall, string line or board named on its own means its **whole face**, the full plane along that side. "1'-0" east of the pit's E wall" is measured square off that face, eastward. | "Past the wall", "beyond the wall" |
| **End** (of a wall or line) | One short end of a wall, string line or board, named by the compass side it points to: "the S end of the E wall". A distance from an end still names its own direction: "1'-0" south of the S end of the E wall". | "Past the wall" meaning past its end, "the corner of the wall" |
| **Form board** | One straight run of forming lumber along one side of a pour. Named by the pour and its side: "the S form board" (add the pour if there is more than one: "the east pad's S form board"). | "The board", "the edge", "the form" |
| **Board line** | The **inside face** of a form board: the face the concrete touches. Every board position and distance is to the board line. | The board's outside, its center, "the board" |
| **Pour** | One area of concrete placed together, named in the project docs (for example the greenhouse slab, the east pad). | "The concrete", "the slab" when more than one pour exists |
| **Edge** | The finished edge of a pour, at its board line. Named by side: "the slab's W edge". | "The end" |
| **String line** | A line pulled tight between two stakes to mark a straight line on site. Named by what it marks and its side: "the pit's S string line". | "The line", "the string" |
| **Stake** | A marked stake driven at a known point. Named by what it marks: "the SW pier stake", "the benchmark stake". | "The stake" |
| **Reference** | Something on site that day, that can be seen or touched, that a distance is measured from: a string line, a stake, an existing wall face, a laser set at a named point. Never a thing that doesn't exist yet. | "From the slab", "from finished floor" |
| **Benchmark** | The one named reference for heights on a site, with its height set to 0 (for example current ground at the SW stake = 0). | "Ground level", "grade" |
| **Height** | Above (+) or below (−) the benchmark, in feet and inches: `+8"`, `−4'-3"`. | "Up a bit", "deeper", "finished floor" |
| **Distance** | Feet and inches, written `1'-0"`, `5'-6"`, `0'-9"`. Measured square to the reference unless the change says otherwise. | "About a foot", "a little" |
| **Move** | Shift a form board, stake or line in one compass direction, keeping it parallel. | "Push out", "bring in", "extend" |
| **Extend, trim** | Grow or shrink a pour by sliding one edge. The direction named is the way that edge slides, which is the way the added area grows: "extend the slab 1'-0\" south" means the S form board moves 1'-0" south. Think of dragging a slider in a 3D modeling tool: which way does the line move? | "Make it a foot longer", "add a foot to the east end", a direction taken from which dimension gets bigger |

## Acronyms

Project acronyms (CB1, GH1) stay in each project's docs, which link here.

| Acronym | Stands for | Means |
|---|---|---|
| N, S, E, W | North, south, east, west | Compass sides (see Terms) |
| NE, NW, SE, SW | Northeast, northwest, southeast, southwest | Corners (see Terms) |
| OC | On center | Spacing measured center to center, for example piers 4'-0" OC |
| TBD | To be decided | A value not yet agreed; never built from |

## How a change is said

Every change names four things, in this order:

1. **What moves**, by its name and side: the S form board.
2. **The direction** it moves, as a compass direction: south.
3. **The distance**: `1'-0"`.
4. **The reference** its new position is measured from, on site that day: the pit's S string line.

> Move the **S form board** **1'-0" south**, measured from **the pit's S string line**.

**Name the direction the added area grows** (Chris, 2026-12-13). Ask "which way does the edge slide?", the same as grabbing a slider in a 3D modeling tool. One more foot of concrete to the south is "extend the slab 1'-0" south", even when the slab's longest side runs east-west.

> Extend the slab **1'-0" south**: move the **S form board 1'-0" south**, measured from **the pit's S string line**.

**Never say "past" a wall or line.** Name the direction, and name the face or the end it is measured from (Chris, 2026-12-13): people read "a wall" as its whole face, not its end.

Lesson (2026-12-13): "the slab runs about 1 ft past the pit's east wall to cover the SE pier" went back and forth several times. Claude meant 1'-0" east of the pit's E string line, to cover the SE pier (the east pad already did). Chris read it as more concrete beyond the wall's south end, heading south. Nothing was ever meant to go south; the wording allowed both readings. The words named neither the direction the concrete grows nor which part of the wall it was measured from. Two more things fed it: the question restated something already decided (the 15'-3" east pad) without saying so, so Chris assumed it had to mean a new direction; and the drawing showed the decided 12 in south grade beam as an unlabeled dark band. It was exactly 1 ft wide and covered the SE pier, so it read as a proposed 1 ft extension south. A labeled plan and the rules above sorted it out. Chris's sketch of the two readings: `climate-battery/pit-and-manifolds/photos/2026-12-13-wall-extension-wording-sticky-notes.jpg` in greenhouse ([PR 37](https://github.com/AdventureOutdoorsProductions/greenhouse/pull/37)).

Where the new position is easier to give than the move, say where it ends up instead, still with all four parts:

> Set the **S form board** board line **2'-0" south of the pit's S string line**.

**Say when something is already decided** (Chris, 2026-12-13). A question or change that touches an item already decided says so first and gives the decided value, so nobody assumes it must mean something new:

> Already decided: the east pad runs 15'-3" east of the greenhouse E wall. Question: does that cover the SE pier, 1'-0" east of the pit's E string line? (Yes, so nothing moves.)

A change always comes with its plan drawing (next section). A change that says "nothing moves" names the boards it checked.

## How it is drawn

- **Plan view**, north up, with a north arrow.
- **Every feature marked as existing, decided or proposed**, with a legend. Only proposed items carry the change styling; an existing or decided item never looks like a proposal, and a proposal never looks like something already there.
- **Every band, hatch and fill labeled** with what it is (for example "S grade beam, 12 in, decided") and whether it **adds area** or **sits inside** the pour. A band that lines up with a number being asked about is called out so it isn't read as the answer.
- **Every form board labeled** by its side (`N`, `S`, `E`, `W` form board), and each pour named.
- **Before** is dashed; **after** is solid; an arrow shows the move with its distance.
- **The reference** is drawn and labeled (string line, stake, wall face), and every dimension runs from it to a board line.
- Distances in feet and inches, as in the change statement.
- Heights, where shown, are written `+`/`−` from the named benchmark.

## Change log

| Version | Date | Change | PR |
|---|---|---|---|
| v0.1 | 2026-12-13 | First version: sides, form board, board line, references, benchmark, heights, distances, four-part change statement (approved by Chris 2026-12-13), extend/trim named by the direction the area grows, wall face vs end, never "past", say when an item is already decided, mark drawing features existing/decided/proposed, label every band, acronyms (Chris 2026-12-13), plan drawing conventions | This PR |
