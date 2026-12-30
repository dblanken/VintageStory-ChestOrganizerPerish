# Chest Organizer: Perish Sort — Claude Notes

## What This Mod Does
Client-side Vintage Story add-on that patches Kathanon's Chest Organizer at runtime with Harmony. Adds sorting by freshness (ctrl+sort), ordering of merged containers by how well they preserve food, and remembering the order they are dragged into.

## Project Setup
- **Target framework**: `net10.0` (required by VS 1.22+)
- **VS install path**: `$VINTAGE_STORY` → `/opt/vintagestory`
- Build: `./build.sh` → `Releases/chestorganizerperish_<version>.zip`
- Build and install: `./build.sh --install` replaces it in `~/.config/VintagestoryData/Mods` (set `$VINTAGE_STORY_DATA` for another data folder). Chest Organizer itself has to be installed separately.
- The version is in both `modinfo.json` and the `.csproj`; change them together
- Tests: `dotnet test ChestOrganizerPerish.Tests`. They run the patches on the actual Chest Organizer and use game classes. `TestGame.cs` has the fake client.
- `external/ChestOrganizer` is a submodule of our fork at the 1.22 port (`port-1.22` branch), used only by the tests. Do not change it from here; to test against another release, check out that commit in it and commit the new submodule pointer.

## modinfo.json conventions
- VS warns when `dependencies.game` exactly equals the installed version ("might not work properly"), so keep it below that. The mod actually requires 1.22 at runtime.

## Key Architecture
- `Reflect.cs` — Chest Organizer is only accessed by reflection, so the add-on does not need a rebuild for each of its releases. Missing members throw, and `Main.cs` then disables only the feature that needs them.
- `SortPatch.cs` — Makes ctrl+sort use `PerishComparer`, and replaces the sort tooltip
- `FreshnessReader.cs` / `Freshness.cs` — Freshness regardless of the storage container (but including a crock's own effect), so moving food does not change its place. Rounded in the same steps as tooltips: `Sorter` only merges neighbouring stacks, so near-equal stacks must compare as equal.
- `OrderPatch.cs` — Orders the merged view, by patching `MergedInventory.AddPart` and `Reorder`
- `PerishRate.cs` / `ContainerRanking.cs` — Automatic order: average perish speed over the food categories (container type and room included), ties settled by the type list in the config
- `ManualOrder.cs` — Dragged order, by block position. Containers without a saved place are fitted in by rank, and are saved the next time anything is dragged.
- `Config.cs` — `ModConfig/chestorganizerperish.json`; the dragged order is in `ModConfig/chestorganizerperish/order-<world id>.json`

`Func<>` is ambiguous between `System` and `Vintagestory.API.Common`; write `System.Func<>`.
