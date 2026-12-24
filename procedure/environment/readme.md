# Environment

Use R 4.3.0 and Pandoc (bundled with RStudio or on PATH). See [session-info.txt](session-info.txt) for the local platform, spatial libraries and loaded packages. [R-packages.csv](R-packages.csv) lists direct dependencies and their recursive dependencies in installation order. Base packages come with R.

## Set up instructions

From the repository root, check versions with `Rscript --vanilla procedure/environment/restore.R`. No output means all recorded versions match. For a fresh installation use a separate library. On macOS or Linux, run the following in one shell.

```sh
mkdir -p data/scratch/R-library
export R_LIBS_USER="$PWD/data/scratch/R-library"
Rscript --vanilla procedure/environment/restore.R --install
Rscript --vanilla procedure/environment/restore.R
Rscript --vanilla procedure/code/run.R
```

The installer uses remotes and CRAN archives. Source builds may require compilers, GDAL, GEOS, PROJ, udunits2 and development headers for graphics and text rendering. The check was run in the existing study environment. A clean source installation has not been tested.

## Optional Python preparation

The [R analyses](../code/readme.md) run without Python. For [00c](../code/00c-PrepareWinter.ipynb), use Python 3.10 with `python -m pip install -r procedure/environment/requirements.txt jupyterlab`. Launch Jupyter from the project root. Run the notebook with the kernel from this environment. A Conda installation of pyproj may need PROJ_DATA set to the environment's share/proj directory.

00a also uses cenpy and pygris for the live Census query. 00b uses earthengine-api, geemap and geopandas. Configure EE_PROJECT and sign in to Earth Engine before exporting. These optional online dependencies are separate from the tested offline environment.
