#!/usr/bin/env bash
set -euo pipefail

DB_PATH="${1:-/Users/jackcai/Documents/Carbon Auto/oilfilter.db}"
OUT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/data"

mkdir -p "$OUT_DIR"

sqlite3 -header -csv "$DB_PATH" \
  "select
     v.id as vehicle_id,
     v.year,
     v.make,
     v.model,
     v.engine,
     v.eng_code as engine_code,
     v.filter_set_id,
     f.microgard,
     f.microgard_select,
     f.wix,
     f.wix_xp,
     f.mobil1,
     f.kn
   from vehicles v
   left join filter_sets f on f.id = v.filter_set_id
   order by v.make, v.model, v.year, v.engine;" \
  > "$OUT_DIR/oil_filters.csv"

sqlite3 -header -csv "$DB_PATH" \
  "select
     id as filter_set_id,
     microgard,
     microgard_select,
     wix,
     wix_xp,
     mobil1,
     kn
   from filter_sets
   order by id;" \
  > "$OUT_DIR/filter_sets.csv"

sqlite3 -header -csv "$DB_PATH" \
  "select
     id as vehicle_id,
     year,
     make,
     model,
     engine,
     eng_code as engine_code,
     filter_set_id
   from vehicles
   order by make, model, year, engine;" \
  > "$OUT_DIR/vehicles.csv"

echo "Exported catalog CSV files to $OUT_DIR"
