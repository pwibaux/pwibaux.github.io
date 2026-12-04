# Raw data (not versioned)

`data/build_geodep_map.R` reads two files from this folder. They are large and are not committed;
on Pauline's machine they are symbolic links to the GeoDep Explorer folder:

- `geodep_M_hs22.rds`: GeoDep import dependencies (WP 2026-16), from `GeoDep/geodep_shiny/1_Data/`
- `geodep_shiny_inputs.rds`: country outlines (`world_polygons`) and EU members (`eu_countries`), same folder

```sh
ln -sf ~/Documents/GeoDep/geodep_shiny/1_Data/geodep_M_hs22.rds data/raw/
ln -sf ~/Documents/GeoDep/geodep_shiny/1_Data/geodep_shiny_inputs.rds data/raw/
Rscript data/build_geodep_map.R
```

The output, `assets/geodep_map_data.js` (~160 KB), is committed, so the site builds without R.
