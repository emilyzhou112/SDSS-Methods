# Analysis code

Run `Rscript --vanilla procedure/code/run.R` from the project root or knit 01 through 04 in order. The methods file adapts the first part of SDSS-Updated.Rmd. The three research questions adapt rq1_analysis.Rmd, rq2_check.Rmd and rq3_check.Rmd. The compendium revises paths, input checks, exports and submission numbering.

## Optional preparation

1. Use 00a to process local license and PLACES records and query ACS data. The original PASDA tract download is included. Refreshed vector extracts use a `source_` prefix in `data/scratch/tables`.
2. Use 00b to export four winter Landsat measures and six land-cover layers to Google Drive. Download the CSVs into separate PA_Landsat and PA_Landcover folders for comparison with the archived extracts.
3. Run 00c against data/raw/public to check the archived winter data and geometry or recreate missing files. It reads the supplied snapshots independently of the two acquisition notebooks.

Live services may return revised records. Keep the study extracts for replication. Review [measurement notes](../../data/readme.md) before substituting refreshed inputs.
