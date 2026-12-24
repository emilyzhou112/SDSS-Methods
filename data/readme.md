# Data

The [data index](data_index.csv) catalogs 21 files. The repository includes 15 [public source extracts](raw/public/readme.md) and four [derived inputs](derived/public/readme.md). Two [local source files](raw/private/readme.md) are listed for provenance. The supplied extracts are sufficient to rebuild the winter inputs.

- `path` gives the directory relative to this folder.
- `name` gives the filename and extension.
- `metadata` identifies the relevant files in [metadata](metadata/readme.md).
- `description` summarizes the contents of the file.

The [derived data](derived/readme.md) connect preparation and analysis. The [scratch directory](scratch/readme.md) holds generated reports, working tables and plots. Publication outputs are in [results](../results/readme.md).

## Measurement notes

The Pennsylvania extracts come from the MUSA550-PA-CRD-Prediction project. Some raw inputs to this study were already filtered or aggregated in that project. The [winter preparation notebook](../procedure/code/00c-PrepareWinter.ipynb) reproduces the archived values.

- **ACS vintage.** Supplementary Table S4 lists 2023 five-year estimates. The vector notebook queries the 2022 five-year endpoint. The archived extract contains no year field to resolve the discrepancy.
- **Retailer density.** The original left spatial join counts one row for a tract with no matched retailer. The workflow divides counts by projected area in square kilometers. Despite its name, `neighbor_avg_density` sums the densities of tracts sharing an edge or vertex.
- **Land cover.** The forest and high-density ratios divide neighborhood metrics by class totals. Table S4 describes these as area shares. Other land-cover totals sum mask values with fractional pixel contributions.
- **Missing values.** Preparation replaces missing values with zero. A zero may represent either an observed absence or an imputed value. The R models use `COP` as the outcome. The legacy winter count and rate are retained for compatibility.
