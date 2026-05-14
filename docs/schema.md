# Data Schema

## `data/oil_filters.csv`

One row per vehicle/engine application.

| Column | Meaning |
| --- | --- |
| `vehicle_id` | Stable row id from the seed catalog |
| `year` | Vehicle year |
| `make` | Vehicle make |
| `model` | Vehicle model |
| `engine` | Engine description |
| `engine_code` | Engine code when known |
| `filter_set_id` | Shared filter set id |
| `microgard` | MicroGard filter number |
| `microgard_select` | MicroGard Select filter number |
| `wix` | WIX filter number |
| `wix_xp` | WIX XP filter number |
| `mobil1` | Mobil 1 filter number |
| `kn` | K&N filter number |

## Planned Fields

These are intentionally not filled until a reliable source is attached:

- `oil_capacity_qt`
- `oil_type`
- `drain_plug_torque`
- `source_url`
- `last_verified`
- `notes`

## Correction Style

Prefer small corrections with a source. If a value is uncertain, leave it blank rather than guessing.
