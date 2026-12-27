# Room to Spare

<div align="center">

![Room to Spare: see how full it is without clicking each one](assets/illustrations/banner.svg)

A Project Zomboid (Build 42) mod that shows how full your containers are.
The game's inventory stays as it is.

[Install](#install) · [Colors](#colors) · [Questions](#questions) ·
[Report a problem](#reporting-a-problem) · [Changelog](CHANGELOG.md)

![Illustration: a crate at 35% and a shelf at 60% with green bars, a fridge at 82% with an amber bar, a bag at 97% with a red bar](assets/illustrations/bars.svg)

</div>

## In the game

| Main inventory | School backpack | Item list |
|:---:|:---:|:---:|
| ![Weight 11.43 of 16 above a column of containers; the main inventory has a green bar](assets/screenshots/main-green.png) | ![Weight 13.41 of 15 above the same column; the backpack has an amber bar](assets/screenshots/backpack-amber.png) | ![Item icons; the key ring and fanny pack have green bars](assets/screenshots/rows.png) |
| 11.43 / 16 is 71%: green | 13.41 / 15 is 89%: amber | Carried bags |

## At a glance

| On containers | On the bags you carry | Nothing you have not checked |
|:---:|:---:|:---:|
| A bar under every container button, floor and vehicle bags included | A bar on the bag's icon in the item list | A bag stored elsewhere gets no bar in the list |

## Colors

| Bar color | How full |
|---|---|
| Green | Below 75%: there is room |
| Amber | 75% or more: nearly full |
| Red | 95% or more: full |

Green and red follow the game's highlight color settings, so yours may
look different.

Bars update as items move.

## Install

Subscribe on the
[Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3864391223),
or install it by hand:

1. Copy the `mod/RoomToSpare` folder into `Zomboid/mods/` in your user
   folder (`~/Zomboid/mods/` on macOS and Linux).
2. Restart the game and enable **Room to Spare** in the Mods menu.
3. For an existing save, also enable it in that save's mod list.

To remove it, disable it in the same places.

## Questions

### I don't see any bars

Check that **Room to Spare** is enabled both in the Mods menu and in the
mod list of the save you loaded, then restart the game. If they are still
missing, [report it](#reporting-a-problem).

### Can I add it to a save I already have?

Yes. Enable it in that save's mod list.

### Does it change my items or my save?

No. It only reads weights and capacities and draws bars.

### Why is there no bar on a bag in a cupboard?

On purpose. Bags stored elsewhere get no bar in the item list, so the mod
tells you nothing you have not checked. A bag on the floor or in a
vehicle has its own container button, and that one does get a bar.

## Compatibility

| | Status |
|---|---|
| Build 42.23.0, macOS, single-player | Developed here |
| Windows and Linux | Untested |
| Multiplayer | Untested |

> [!TIP]
> **Using other inventory mods?** Mods that change the inventory screen or
> draw their own bars can clash with this one. If bars look doubled,
> misplaced or missing, disable one at a time to find the pair, then
> [report it](#reporting-a-problem).

## Known limits

* The bars are small, so a change of a few percent may not show. The
  window header has the exact weight.
* A collapsed group of identical bags shows no bar; expand it to see
  each one.

## Reporting a problem

Say your game version, the other mods you have enabled and what you saw.
A screenshot and the errors in `Zomboid/console.txt` help. Check that file
for personal details, such as your user name, before sharing it.

## Development

| Task | Command |
|---|---|
| Run the tests | `lua tests/run.lua` |
| Rebuild the logo files | `python3 assets/brand/make.py` |
| Rebuild the README art | `python3 assets/brand/art.py` |
| Assemble the Workshop upload folder | `workshop/build.sh` |

The tests stand in for the game's functions, so changes still need a
check in the game.

## License

[MIT](LICENSE).
