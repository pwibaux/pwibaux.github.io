# Build the GeoDep map data (assets/geodep_map_data.js) and the static map image of the
# GeoDep page (assets/img/geodep_map.png)
#
# Indicator: share of imported HS6 products that are import dependencies, by importer,
# latest year (2024). Same definition as the GeoDep working paper (Figure "world map")
# and the GeoDep Explorer: dependent = C1-C3 met in t (dependent_M) and C4 (c4_M).
# EU members take the EU value (the EU is one importer in GeoDep).
#
# Output: a small JSON with pre-projected (Equal Earth) SVG paths, so the page needs
# no map library and no server.
#
# Run from the project root:  Rscript data/build_geodep_map.R
# Inputs (not versioned, see data/raw/README.md):
#   data/raw/geodep_M_hs22.rds        GeoDep import dependencies (WP 2026-16)
#   data/raw/geodep_shiny_inputs.rds  country outlines and EU members (GeoDep Explorer)

suppressPackageStartupMessages({
  library(dplyr)
  library(sf)
  library(jsonlite)
})

raw_dir  <- "data/raw"
out_file <- "assets/geodep_map_data.js"

geodep <- readRDS(file.path(raw_dir, "geodep_M_hs22.rds"))
inputs <- readRDS(file.path(raw_dir, "geodep_shiny_inputs.rds"))
world  <- inputs$world_polygons %>% select(iso_a3, name)
eu     <- inputs$eu_countries
rm(inputs)

year <- max(geodep$year)

# 1. Indicator by importer ------------------------------------------------------
dep <- geodep %>%
  filter(year == !!year) %>%
  distinct(iso_d, hs6, .keep_all = TRUE) %>%
  mutate(dep = dependent_M %in% 1 & c4_M %in% 1) %>%
  group_by(iso3 = iso_d) %>%
  summarise(n_prod = n(), n_dep = sum(dep), .groups = "drop") %>%
  mutate(share = 100 * n_dep / n_prod)

# 2. Classes: same rule as map_breaks() in the Explorer and the WP (7 round classes)
map_breaks <- function(x, n_classes = 7) {
  pos  <- x[!is.na(x) & x > 0]
  top  <- max(pos)
  n_in <- n_classes - 1
  q10  <- quantile(pos, 0.10, names = FALSE)
  q75  <- quantile(pos, 0.75, names = FALSE)
  crowding <- function(w) max(tabulate(findInterval(pos, w) + 1, n_classes)) / length(pos)
  ok       <- function(w) w[1] <= q10 && w[n_in] >= q75 && w[n_in] < top
  best <- NULL; best_score <- Inf
  try_w <- function(w) {
    if (ok(w) && crowding(w) < best_score - 1e-9) { best <<- w; best_score <<- crowding(w) }
  }
  for (step in c(0.01, 0.02, 0.025, 0.05, 0.1, 0.2, 0.25, 0.5, 1, 2, 2.5, 5, 10, 20, 25)) {
    for (k in 1:ceiling(q10 / step)) try_w(step * (k + 0:(n_in - 1)))
  }
  lin <- best; lin_score <- best_score
  best <- NULL; best_score <- Inf
  for (m in list(c(1, 2, 5), c(1, 3))) {
    cand <- sort(as.vector(outer(m, 10^(-3:2))))
    for (i in seq_len(length(cand) - n_in + 1)) try_w(cand[i:(i + n_in - 1)])
  }
  inner <- if (!is.null(best) && (is.null(lin) || best_score < 0.75 * lin_score)) best else lin
  if (is.null(inner)) inner <- pretty(c(0, top), n = n_in)[-1]
  top_lab <- if (top >= 10) ceiling(top) else ceiling(top * 10) / 10
  unique(c(0, inner[inner < top], top_lab))
}
breaks <- map_breaks(dep$share)

# 3. Geometry: Equal Earth, simplified, as SVG path strings ----------------------
equal_earth <- "+proj=eqearth +lon_0=0 +datum=WGS84 +units=m +no_defs"
old_s2 <- suppressMessages(sf_use_s2(FALSE))

scale_km <- 1e4   # coordinates in units of 10 km, rounded to integers
to_path <- function(g) {
  polys <- if (inherits(g, "MULTIPOLYGON")) unclass(g) else list(unclass(g))
  paste(unlist(lapply(polys, function(p) lapply(p, function(r) {
    xy <- round(r / scale_km)
    xy[, 2] <- -xy[, 2]                                   # SVG y axis points down
    xy <- xy[c(TRUE, rowSums(abs(diff(xy))) > 0), , drop = FALSE]   # drop repeats
    if (nrow(xy) < 4) return(NULL)
    paste0("M", paste(xy[, 1], xy[, 2], sep = ",", collapse = "L"), "Z")
  }))), collapse = "")
}

countries <- world %>%
  mutate(group = if_else(iso_a3 %in% eu, "EUN", iso_a3)) %>%
  st_transform(equal_earth) %>%
  st_simplify(dTolerance = 15000, preserveTopology = TRUE) %>%
  filter(!st_is_empty(geometry))
geo <- countries   # kept with geometry for the static image (step 5)
countries$d <- vapply(st_geometry(countries), to_path, character(1))
countries <- countries %>% st_drop_geometry() %>% filter(nchar(d) > 0)

# Globe outline (60°S to the North Pole, as in the Explorer and the WP)
lats  <- seq(-60, 90, by = 1); lons <- seq(-180, 180, by = 1)
ring  <- cbind(c(rep(-180, length(lats)), lons, rep(180, length(lats)), rev(lons)),
               c(lats, rep(90, length(lons)), rev(lats), rep(-60, length(lons))))
globe <- st_sfc(st_polygon(list(rbind(ring, ring[1, ]))), crs = 4326) %>% st_transform(equal_earth)
bb    <- st_bbox(globe) / scale_km
suppressMessages(sf_use_s2(old_s2))
globe_sf <- globe

# 4. Join and write --------------------------------------------------------------
eu_row <- dep %>% filter(iso3 == "EUN")
out <- countries %>%
  left_join(dep, by = c("group" = "iso3")) %>%
  mutate(name_shown = if_else(group == "EUN", "European Union", name)) %>%
  transmute(id = iso_a3, group, name = name_shown,
            n_dep, n_prod, share = round(share, 1), d)

json <- list(
  year      = year,
  indicator = "Share of imported products that are dependent (%)",
  source    = "GeoDep (Lefebvre & Wibaux, 2026), based on BACI (IFE-CEPII), HS 2022.",
  breaks    = breaks,
  viewbox   = round(c(bb[["xmin"]], -bb[["ymax"]], bb[["xmax"]] - bb[["xmin"]], bb[["ymax"]] - bb[["ymin"]])),
  globe     = to_path(globe[[1]]),
  countries = out
)
# Written as a script (not a .json file) so the page also works when opened from disk (file://),
# where browsers block fetch()
writeLines(paste0("window.GEODEP_MAP_DATA = ",
                  toJSON(json, auto_unbox = TRUE, digits = NA, na = "null"), ";"), out_file)

cat(sprintf("Wrote %s (%.0f KB): %d shapes, %d importers with data, year %d\nBreaks: %s\nEU: %d of %d products (%.1f%%)\n",
            out_file, file.size(out_file) / 1024, nrow(out), sum(!is.na(out$share[!duplicated(out$group)])),
            year, paste(breaks, collapse = ", "), eu_row$n_dep, eu_row$n_prod, eu_row$share))

# 5. Static image for the GeoDep page (same colours as assets/geodep-map.js) ----------
library(ggplot2)
colours <- c("#DCEBEE", "#AED1D7", "#83B7C0", "#5B9CA8", "#3C8090", "#266476", "#16465A")
fmt  <- function(x) format(x, trim = TRUE, drop0trailing = TRUE)
labs <- paste0(fmt(head(breaks, -1)), "\u2013", fmt(breaks[-1]))
geo  <- geo %>%
  left_join(dep, by = c("group" = "iso3")) %>%
  mutate(cls = case_when(is.na(share) ~ "No data",
                         share == 0   ~ "0 (no dependency)",
                         TRUE ~ labs[pmin(findInterval(share, breaks, rightmost.closed = TRUE), length(labs))]),
         cls = factor(cls, levels = c(labs, "0 (no dependency)", "No data")))
fills <- setNames(c(colours[seq_along(labs)], "#C9C5BD", "#EEECE8"), levels(geo$cls))
p <- ggplot() +
  geom_sf(data = globe_sf, fill = "#F7F8F8", colour = "#D9D7D2", linewidth = 0.3) +
  geom_sf(data = geo, aes(fill = cls), colour = "white", linewidth = 0.12) +
  scale_fill_manual(values = fills, drop = TRUE, name = "Share of imported products that are dependent (%)") +
  coord_sf(crs = equal_earth, datum = NA, expand = FALSE) +
  guides(fill = guide_legend(nrow = 1, keywidth = unit(0.9, "lines"), keyheight = unit(0.6, "lines"))) +
  theme_void(base_size = 11, base_family = "Helvetica") +
  theme(legend.position = "bottom", legend.text = element_text(colour = "#69696D", size = 10), legend.title = element_text(colour = "#69696D", size = 10),
        plot.background = element_rect(fill = "white", colour = NA),
        plot.margin = margin(8, 8, 8, 8))
img_file <- "assets/img/geodep_map.png"
ragg::agg_png(img_file, width = 2400, height = 1240, res = 300, background = "white")
print(p); invisible(dev.off())
cat(sprintf("Wrote %s\n", img_file))
