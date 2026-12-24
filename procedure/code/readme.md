# Code

After checking the [environment](../environment/readme.md), run `Rscript --vanilla procedure/code/run.R` from the project root. The [runner](run.R) renders the files in order and writes a local inventory. Use `--from-rankings` to skip the first file.

| File | Purpose |
|---|---|
| [01-methods.Rmd](01-methods.Rmd) | Create the common matrix of 37 tract rankings. |
| [02-rq1.Rmd](02-rq1.Rmd) | Estimate associations between method design and ranking divergence. |
| [03-rq2.Rmd](03-rq2.Rmd) | Identify spatial clusters of priority and disagreement and save the tract summary. |
| [04-rq3.Rmd](04-rq3.Rmd) | Compare selected tracts at six thresholds and summarize counts by RQ2 cluster. |

The [procedure index](../procedure_index.csv) maps each analysis to its publication tables. The methods file adapts the first part of SDSS-Updated.Rmd. The three research questions adapt rq1_analysis.Rmd, rq2_check.Rmd and rq3_check.Rmd. The compendium revises paths, input checks, exports and submission numbering.

## Optional preparation

1. Use [00a](00a-VectorData.ipynb) to process local license and PLACES records and query ACS data. The original PASDA tract download is included. Refreshed vector extracts use a `source_` prefix in `data/scratch/tables`.
2. Use [00b](00b-RasterData.ipynb) to export four winter Landsat measures and six land-cover layers to Google Drive. Download the CSVs into separate PA_Landsat and PA_Landcover folders for comparison with the archived extracts.
3. Run [00c](00c-PrepareWinter.ipynb) against [the public extracts](../../data/raw/public/readme.md) to check the archived winter data and geometry or recreate missing files. It reads the supplied snapshots independently of the two acquisition notebooks.

Live services may return revised records. Keep the study extracts for replication. Review [measurement notes](../../data/readme.md) before substituting refreshed inputs.
