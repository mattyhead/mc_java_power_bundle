# Power Bundle Datapack

Compose persistent potion effects using an undyed bundle in Minecraft Java Edition.

`Power Bundle` lets you place mapped items into a bundle, then apply effects in one command.
Scalable effects use item count as level, while one-and-done effects apply at fixed strength.

## Compatibility

- Minecraft Java Edition: `26.2`
- Datapack format: `107`

## Concept

- Hot bundle: any undyed `minecraft:bundle` in your inventory
- Cold bundle: any dyed bundle (ignored by the datapack)
- Only the first undyed bundle in inventory order is read; dye extras you don't want composed
- Run `/function power_bundle:apply` to apply mapped effects
- Run `/function power_bundle:clear` to clear all managed effects

## Installation

### Option 1: Clone repository

1. Clone this repository.
2. Copy the `power_bundle` folder into your world datapacks directory:
   - Singleplayer: `<minecraft>/saves/<world>/datapacks/`
   - Dedicated server: `<server>/world/datapacks/`
3. Run `/reload` in-game (or restart server).

### Option 2: Download ZIP

1. Download the repository ZIP from GitHub.
2. Extract and move `power_bundle` into your world datapacks directory.
3. Run `/reload`.

Verify load:

```mcfunction
/datapack list
```

## Commands

```mcfunction
/function power_bundle:apply
/function power_bundle:clear
```

Note: To downgrade any scalable effect, run `clear` first, adjust bundle contents, then `apply`.

## Effect Mapping

### One-and-Done Effects

One matching item is enough; extra copies do not increase level.

| Effect                 | Item                  | Applied Level |
|------------------------|-----------------------|---------------|
| Night Vision           | Torch                 | I             |
| Water Breathing        | Pufferfish            | I             |
| Fire Resistance        | Magma Cream           | I             |
| Invisibility           | Glass                 | I             |
| Slow Falling           | Feather               | I             |
| Conduit Power          | Nautilus Shell        | I             |
| Breath of the Nautilus | Sea Pickle            | I             |
| Dolphin's Grace        | Tropical Fish         | I             |
| Saturation             | Golden Carrot         | I             |
| Hero of the Village    | Poppy                 | 255           |
| Luck                   | Raw Cod or Raw Salmon | 255           |

### Scalable Effects

Item count maps to level (`1 item = level I`, `2 items = level II`, etc.).

| Effect         | Item            |
|----------------|-----------------|
| Haste          | Raw Copper      |
| Speed          | Copper Ingot    |
| Strength       | Raw Iron        |
| Resistance     | Iron Ingot      |
| Regeneration   | Raw Gold        |
| Absorption     | Gold Ingot      |
| Health Boost   | Diamond         |
| Instant Health | Netherite Ingot |
| Jump Boost     | String          |

## Technical Summary

- Load function registers scoreboard setup (`power_bundle` objective).
- Apply function reads the first undyed bundle in inventory and applies all matching effects.
- Scalable effects route through `apply_scalable.mcfunction` macro with storage payload.
- Instant Health is intentionally one-time at apply-time, not persistent.
- Tick function (every 100 ticks) detects bundle content changes via snapshots and silently reapplies.
- Dyed bundles are treated as storage-only and ignored by all reads.

## Files

- Core functions: `data/power_bundle/function/`
- Scalable handlers: `data/power_bundle/function/scalable/`
- Function tags: `data/minecraft/tags/function/`

## License

MIT License. See `LICENSE`.
