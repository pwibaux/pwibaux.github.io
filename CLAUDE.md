# Personal academic website: Pauline Wibaux

Quarto static website that replaces the old Google Site (https://sites.google.com/site/wibauxp/).
Owner: Pauline Wibaux, economist (international trade, trade dependencies). Site language: English.
Hosting: GitHub Pages, deployed by GitHub Actions (`.github/workflows/publish.yml`) on every push to `main`.

## Decisions

- Design (v3, sober; the user rejected v2, with colour bands, cards and Inter, as not sober enough, and pointed to isabellemejean.com as the model): white page, Georgia regular-weight titles, system sans body, thin grey rules, one petrol accent (`#21606E`, the GeoDep colour) used only for the short rule under titles and for hovers. No colour bands, cards, shadows or pills. Everything is in `assets/styles.scss`.
  - Navigation: the Quarto navbar on every page, plain text links top right: Research, Policy, Teaching, CV, GeoDep (the `geodep.qmd` page). On the home page the small navbar name and bottom rule are hidden. The search icon is hidden. The Data page (`data.qmd`) is kept but not rendered for now (`!data.qmd` in `_quarto.yml`); GeoDep now has its own page instead.
  - Home (`body-classes: home`, `page-layout: full`): must fit on one laptop screen without scrolling (user request). Serif name on one line (a `div` with `role="heading"`, because Quarto moves a raw `<h1>` into its hidden title block), grey role line, accent rule, short bio, contact; photo on the right (above the name on phones); then a short "New" list of one line per recent paper. No map on the home page any more.
  - Inner pages: white navbar with a thin rule, serif page title with the accent rule, papers as plain rows (authors and outlet in grey, links separated by dots).
  - The email link is assembled in JS (`.js-email`) so the address is not in the HTML.
- GeoDep page (`geodep.qmd`): one-line lead, the interactive map near the top, then "The data" (technical description: source, coverage, the four criteria, strategic sectors), "Main findings", and "Paper and data" (citation + the only two buttons to the WP and the Explorer; the user found repeated links too many). Map: the interactive SVG map (`assets/geodep-map.js`); the user asked for an interactive map rather than a screenshot. The PNG (`assets/img/geodep_map.png`) is only the no-JavaScript fallback.
- **GeoDep map: no Shiny iframe.** The Explorer (https://ofce.shinyapps.io/geodep/) would start on every visit, which is slow and uses the OFCE shinyapps.io hours. The GeoDep page shows a light, library-free SVG choropleth instead.
  - `data/build_geodep_map.R` → `assets/geodep_map_data.js` (`window.GEODEP_MAP_DATA`, a script rather than JSON + fetch so the page also works opened from disk) → `assets/geodep-map.js` (plus `assets/img/geodep_map.png`, the no-JS fallback).
  - Indicator: the share of imported HS6 products that are dependent (`dependent_M == 1 & c4_M == 1`), by importer, 2024. This is the same as the WP world map and the Explorer. Count and total are shown in the tooltip.
  - Colours, greys, Equal Earth projection, 7 round classes (`map_breaks()`) and the EU treatment (members show the EU value and are outlined together on hover) are copied from the Explorer (`GeoDep/geodep_shiny/CLAUDE.md`) and the WP (`GeoDep/DT_2026/R/maps.R`). Keep the three consistent.
  - The paths are pre-projected in R (in units of 10 km, with the y axis flipped), so the JS has no projection and no dependencies.
  - Raw inputs live in `data/raw/` (symlinks, not versioned). The data script is committed.
- The abstract and numbers on the GeoDep page (200 countries, 9.7%, 48% vs 29%, ...) come from `GeoDep/DT_2026/trade_dependencies_geodep.qmd` and `GeoDep/DT_2026/_variables.yml`. Update them if the WP is revised.

## Pages

- `index.qmd`: intro and a short "New" list.
- `geodep.qmd`: the GeoDep page.
- `research.qmd`: work in progress (first, at the user's request), working papers, publications (`.pub` blocks, newest first).
- `policy.qmd`: policy briefs and book chapters (moved out of Research at the user's request).
- `data.qmd` (not published for now): GeoDep versions (IFE 2026, CEPII 2024) and how to cite.
- `teaching.qmd`. `cv.qmd` is not rendered: the CV tab links straight to `files/cv_wibaux.pdf` and downloads it (`assets/cv-download.html` adds the `download` attribute).

## Commands

```sh
Rscript data/build_geodep_map.R   # rebuild the map data
quarto preview                    # local preview
quarto render                     # build into _site/
quarto typst compile cv/cv_wibaux.typ files/cv_wibaux.pdf   # build the CV
```

## Open items

- Photo: `assets/img/portrait.jpg` (800×1000, cropped from the photo the user supplied). Do not search the user's folders for files: ask.
- Links: add Google Scholar, RePEc and LinkedIn/Bluesky to `.links` in `index.qmd` once known.
- Affiliation line and bio: confirm the wording ("IFE (CEPII) · Sciences Po").
- CV: a new CV is in `cv/cv_wibaux.typ` (Typst, same style as the site), built to `files/cv_wibaux.pdf` (`quarto typst compile cv/cv_wibaux.typ files/cv_wibaux.pdf`). It contains everything from the old Google Drive CV plus the items added on the site since.
- URL chosen: https://pwibaux.github.io (repository `pwibaux.github.io`; `pwibaux` is the git user name, to confirm as the GitHub username). It is also in the CV header.
- Old Google Site: once the new site is live, add a link to it or unpublish the old site.
