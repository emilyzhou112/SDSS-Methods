# Scratch Data

Run `Rscript --vanilla procedure/code/run.R` from the project root to regenerate the four HTML reports, working CSVs and plots. Git ignores generated files here. The [results index](../../results/results_index.csv) identifies the outputs retained for publication. The runner writes a local inventory in `scratch_index.csv` after rendering.

| Location | Contents |
|---|---|
| `01-methods.html` through `04-rq3.html` | Complete reports with code and diagnostics |
| `plots/` | Figures exported by the analyses, including exploratory plots |
| `tables/rq*.csv` | Numeric results and report tables. Files with `_report_` preserve the values passed to the HTML table renderer. |
| `tables/methods_by_tradition.csv` | Counts of ranking methods by tradition |
| `tables/candidate_*.csv` | Exploratory coefficient diagnostics |
| `tables/tab*.csv` | Copies of the numbered publication tables |
| `tables/source_*.csv` | Optional refreshed extracts from 00a, separate from the archived inputs |

Run RQ2 before RQ3. RQ3 uses `tables/rq2_tract_summary.csv` for cluster labels. The common ranking matrix and reusable study inputs stay in [derived data](../derived/public).
