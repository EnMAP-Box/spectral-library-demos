# Example *Soil*

The GFZ soil spectral library workbook
[`Chabrillat_GFZ_selectionGermany_Spain_Namibia_4EnMAPBOX.xlsx`](input/Chabrillat_GFZ_selectionGermany_Spain_Namibia_4EnMAPBOX.xlsx)
contains topsoil spectra from locations in Germany, Spain and Namibia.

* Cell A16 to H16 contains the columns header,
* Cell H17 to CEA17 the wavelengths.
* Row 18-20 contains data.
* For the Namibia sample exists an extra table (B42 to H49) with columns for quartz, halite, gypsum and calcite contents.


## How to import the spectral profiles into EnMAP-Box

### A. Convert the workbook to an EcoSIS CSV and import it in EnMAP-Box

As in the [water example](../water/readme.md), put the metadata columns first
and the wavelength columns last, with one row per spectrum. The soil spectra
are already arranged across rows. The CSV should begin like this, with every
wavelength from `350` through `2500` included.

```csv
Location,Sample_ID,Notes,Latitude,Longitude,Clay_pct,Sand_pct,Silt_pct,Organic_Carbon_pct,Quartz_pct,Halite_pct,Gypsum_pct,Calcite_pct,350,351,...
Demmin (Germany),BoBS02E,,53.811499,12.985923,20,49,32,0.98,,,,,0.0531851860384146,0.0531397002438704,...
```

In a spreadsheet editor, copy the three sample blocks into a new sheet and
use a single header row. Copy the wavelengths from row 17 and put the site name
on each sample row in its block. Move the carbonate and halite annotations
from column A into a separate `Notes` column. Rename `Lat.` and `Long.` to
`Latitude` and `Longitude` so the EcoSIS reader can place the points. Join
the four mineralogy columns from rows 44–49 by `Sample_ID`, and leave those
cells empty for Demmin and Cabo de Gata. Replace the `NA` soil values with
empty cells. Export as a UTF-8 CSV with a comma delimiter and decimal points.

To prepare the same CSV automatically, run the following from the repository
root with `openpyxl` installed in your Python environment.

```bash
python examples/soil/import_profiles.py examples/soil/output/soil_profiles.csv
```

In QGIS with the EnMAP-Box plugin enabled, open **Import spectral profiles**
from the Processing Toolbox, select `soil_profiles.csv` under **Input Sources**,
and choose **EcoSIS** as the input file type. Save the spectral library to
`examples/soil/output/enmapbox_speclib.gpkg`. The same algorithm is available
from the command line. Replace `enmapbox` with the name of the QGIS profile
where EnMAP-Box is enabled. On QGIS versions without `--profile`, omit that
option and enable EnMAP-Box in the default profile.
[EnMAP-Box algorithm reference](https://enmap-box.readthedocs.io/en/latest/usr_section/usr_manual/processing_algorithms/spectral_library/import_spectral_profiles.html)

```bash
qgis_process --profile enmapbox run enmapbox:importspectralprofiles -- \
  INPUT=examples/soil/output/soil_profiles.csv \
  OUTPUT=examples/soil/output/enmapbox_speclib.gpkg
```

### B. Read the workbook directly and write a GeoPackage with Python and GDAL

Run [`import_profiles.py`](import_profiles.py) with a `.gpkg` output path.
This workflow uses `openpyxl` to read the workbook and GDAL to write the library.
It runs without a CSV intermediate or any QGIS API. 
```bash
python examples/soil/import_profiles.py examples/soil/output/gdal/enmapbox_speclib.gpkg
```


### View the result

tbd.