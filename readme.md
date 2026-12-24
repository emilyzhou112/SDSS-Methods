# Rethinking Method Choice in Spatial Decision Support through Priority Divergence and Planning Implications

## Contributors

- **Emily Zhou**\* · [ezhou@ucsb.edu](mailto:ezhou@ucsb.edu) · [@emilyzhou112](https://github.com/emilyzhou112)
- **Peter Kedron** · [ORCID](https://orcid.org/0000-0002-1093-3416)

Department of Geography, University of California, Santa Barbara

\* Corresponding author

## Abstract

Spatial decision support systems (SDSS) rely on a range of analytical methods to construct spatial priority rankings. Yet when multiple defensible methods are available for the same planning problem, the consequences of choosing among them remain insufficiently understood. This study develops a comparative framework for tracing the consequences of method selection from methodological structure to mapped priorities and planning decisions. We position 37 SDSS methods within a two-dimensional method space defined by the source of decision structure and the visibility of decision logic. We apply each method to a common public health prioritization problem involving chronic obstructive pulmonary disease across 3,408 Pennsylvania census tracts, constructing a decision space from pairwise differences in tract rankings. We examine how methodological differences translate into ranking divergence, how disagreement varies geographically, and whether it alters intervention selections under resource constraints. We found that greater methodological distance is associated with greater ranking divergence, with differences in aggregation rules and weighting schemes accounting for much of this relationship. Methodological disagreement is geographically clustered and coincides only partially with patterns of overall priority. Under a scenario restricting interventions to the highest-ranked 10% of tracts, 1,276 tracts are selected by at least one method, but only one is selected by all 37. These findings demonstrate how methodological choices can propagate through successive stages of spatial decision support, shaping geographic interpretations and ultimately which places receive attention. The framework provides a basis for making these consequences explicit and evaluating the sensitivity of planning decisions to methodological alternatives.

## Study Metadata

- **Key words** — spatial decision support systems, method selection, methodological uncertainty, sensitivity analysis, spatial resource allocation
- **Subject** — Geographic information science, urban and regional planning, public health
- **Date created** — December 2024
- **Date modified** — December 2026
- **Spatial coverage** — Pennsylvania, United States
- **Spatial resolution** — 3,408 census tracts. The analysis uses 18 criteria, including tract summaries of 30 m raster data.
- **Spatial reference system** — OGC CRS84 for the tract polygons. The preparation workflow uses EPSG:3857 for retailer density calculations.
- **Temporal coverage** — The inputs include 2021 land cover, winter 2022–2023 Landsat imagery, the 2024 CDC PLACES release, Pennsylvania tobacco licenses and five-year American Community Survey estimates. See [source metadata](data/metadata/metadata.csv) and [measurement notes](data/readme.md) for individual vintages.
- **Temporal resolution** — A single cross-sectional comparison of tract rankings.

## Related to

- **Manuscript** — Zhou, E., & Kedron, P. *Rethinking Method Choice in Spatial Decision Support through Priority Divergence and Planning Implications*. Under review.
- **Research compendium** — [emilyzhou112/SDSS-Methods](https://github.com/emilyzhou112/SDSS-Methods)

## Metadata for access

- **Rights** — [BSD 3-Clause License](LICENSE). See [source metadata](data/metadata/metadata.csv) for third-party data constraints.
- **Resource type** — Collection
- **Resource language** — English
- **Conforms to** — [Template for Reproducible and Replicable Research in Human-Environment and Geographical Sciences, version 1.0](https://doi.org/10.17605/OSF.IO/W29MQ)

The repository includes the inputs, code and results needed to reproduce the statistical analyses. Two [local source files](data/raw/private/readme.md) are used only to refresh upstream extracts. The manuscript and supplement are withheld during review.

## Compendium structure and contents

| Directory | Contents | Inventory |
|---|---|---|
| [data](data/readme.md) | Pennsylvania extracts, derived inputs, metadata and local working outputs | [Data index](data/data_index.csv) |
| [docs](docs/readme.md) | HEGSRR folders for the manuscript, presentations and reports | [Documentation status](docs/readme.md) |
| [procedure](procedure/readme.md) | Analysis code, computational environment and protocols | [Procedure index](procedure/procedure_index.csv) |
| [results](results/readme.md) | Submitted figures and analysis-generated publication tables | [Results index](results/results_index.csv) |

## Reproduce the analyses

Open `SDSS-Methods.Rproj` or work from the repository root. Follow the [environment instructions](procedure/environment/readme.md), then run the following command with Pandoc available.

```sh
Rscript --vanilla procedure/code/run.R
```

The runner starts each R Markdown file in a fresh R session. To reuse the archived rankings, append `--from-rankings`. Either route replaces generated CSVs. The four HTML reports, all working tables, plots and a local file inventory go to [scratch](data/scratch/readme.md). Only Table 2 and Tables S5–S10 are also exported to `results/tables`. Submitted JPEGs remain unchanged.

| Order | Analysis | Main product |
|---|---|---|
| [01](procedure/code/01-methods.Rmd) | Normalize criteria, fit the 37 methods and rank tracts | Tract by method matrix in derived data |
| [02](procedure/code/02-rq1.Rmd) | Compare method design with ranking divergence | Mantel tests, regression models and placement sensitivity |
| [03](procedure/code/03-rq2.Rmd) | Map priority and disagreement | Local Moran clusters and persistence |
| [04](procedure/code/04-rq3.Rmd) | Compare top-ranked selections | Pairwise Jaccard overlap and counts by tract and cluster |

#### Compendium reference

The [template_readme.md](template_readme.md) file contains more information on the design of this template and references used in the design.
The [Template_LICENSE](Template_LICENSE) file provides the BSD 3-Clause license for using this template.
The [BibTeX record](template_reference.bib) provides the template citation.

> Kedron, P., & Holler, J. (2023). Template for Reproducible and Replicable Research in Human-Environment and Geographical Sciences. https://doi.org/10.17605/OSF.IO/W29MQ
