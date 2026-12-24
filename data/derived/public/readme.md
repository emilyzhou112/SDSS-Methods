# Derived Public Data

| File | Role in the analysis |
|---|---|
| [PA_Winter.csv](PA_Winter.csv) | One row per tract, including the 18 decision criteria and adult COPD prevalence. See the [variable dictionary](../../metadata/variables.csv). |
| [PA_Final_Geom.geojson](PA_Final_Geom.geojson) | Tract identifiers, county names and boundaries for neighborhood analysis and maps. |
| [method_metadata.csv](method_metadata.csv) | Author-assigned coordinates, confidence tiers, design components and column order for 37 methods. |
| [tract_rankings.csv](tract_rankings.csv) | Rankings for all 3,408 tracts. Rank 1 indicates highest priority. Tied scores share their average rank. |

[00c](../../../procedure/code/00c-PrepareWinter.ipynb) checks the winter file and tract boundaries. If the geometry file is absent, it recreates only the fields needed by R. [01](../../../procedure/code/01-methods.Rmd) regenerates the rankings. The method coding is an authored input.
