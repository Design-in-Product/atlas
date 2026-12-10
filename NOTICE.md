# NOTICE — licence, data and services

Dynamic Atlas — Copyright (c) 2025-2026 Design in Product.

The code in this repository (the application files in the source folder, the build script and the standalone builds' application code) is licensed under the **Apache License, Version 2.0**: see `LICENSE`. Decided by xian 2026-12-05; the files landed 2026-12-10 on his word ("license too"). The polygon data the builds carry is not Apache-2.0: it derives from Cliopatria and stays under that dataset's licence, below. Licences were read from the hosting record on 2026-12-10 (the Zenodo API), not from memory, the same rule the Tectonic Globe keeps.

## Data

| Dataset | Used for | Licence | Record |
|---|---|---|---|
| Cliopatria (Seshat Global History Databank), *Updates to polities, dates and shapes*, v0.2.2 (2026-11-25) | The political polygons (`keyframes.js`) were processed from the Cliopatria shapes; the atlas was built on the 2024 release, v0.0.1 | **CC BY 4.0** | https://doi.org/10.5281/zenodo.13363120 (concept DOI; v0.2.2 is 10.5281/zenodo.24518977) |
| Natural Earth | Land mask for clipping the Mediterranean polygons in the Python pipeline | public domain | https://www.naturalearthdata.com/ |

Attribution for Cliopatria is required when the polygons are passed on; this file and the atlas's own attribution carry it. The religion, trade-route and language polygons and the hand-authored political entities are the project's own, released with the code under CC BY 4.0 terms for the data (the same shape as the Tectonic Globe: code one licence, data another).

## Services the page loads at run time (not redistributed)

| Service | Role | Terms |
|---|---|---|
| OpenTopoMap tiles | base map | tiles CC BY-SA 3.0; map data © OpenStreetMap contributors, ODbL (the page's attribution control says so) |
| CARTO basemaps, light labels | label layer | CARTO's basemap terms, attribution in the page |
| Leaflet 1.9.4 (cdnjs) | map rendering | BSD-2-Clause |

## Libraries used by the pipeline (not redistributed)

shapely, with the Python pipeline named in the roadmap (`process_cliopatria.py`, not in this tree today).
