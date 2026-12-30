# Chest Organizer: Perish Sort

A client-side add-on for Kathanon's [Chest Organizer](https://github.com/kathanon/VintageStory-ChestOrganizer), a mod for Vintage Story.

- **Sort by freshness:** hold ctrl while clicking sort. Food that is already spoiling comes first, then whatever has the least time left. The container it is stored in does not matter, so sorting again does not shuffle things around.
- **Best containers first:** the merged view lists the containers that keep food the longest at the top, so that is where the most urgent food ends up. Container type, cellars and most other mods are taken into account.
- **Remembers your order:** drag containers in the merged view, and they stay there the next time you open them.

## Requirements

- Vintage Story 1.22
- A version of Chest Organizer (1.2.3 or later) that runs on it. There is a port on the [`port-1.22` branch of this fork](https://github.com/dblanken/VintageStory-ChestOrganizer/tree/port-1.22).

## Settings

`ModConfig/chestorganizerperish.json` in the game's data folder is created the first time the mod runs. Changes apply when you next join a world.

| Setting | Default | |
|---|---|---|
| `BestPreservingFirst` | `true` | Order containers by how well they keep food, with `ContainerOrder` settling ties. If `false`, it is the other way around. |
| `RememberManualOrder` | `true` | Keep the order containers are dragged into. |
| `ContainerOrder` | storage vessels, others, trunks, labeled chests, chests, baskets | Block codes, first to last. `*` stands for everything not listed. Codes from mods need their domain, as in `somemod:fridge-*`. |

To go back to the automatic order in a world, close the game and delete its file in `ModConfig/chestorganizerperish/`.

## Building

Needs the .NET 10 SDK, and `VINTAGE_STORY` set to the game's install folder.

```bash
./build.sh              # Releases/chestorganizerperish_<version>.zip
./build.sh --install    # Also replaces it in the game's Mods folder
```

The tests run on the actual Chest Organizer, which is included as a submodule:

```bash
git submodule update --init
dotnet test ChestOrganizerPerish.Tests
```

## License

[BSD 2-Clause](LICENSE.txt)
