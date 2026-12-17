# Example *Water*

The Excel workbook [`input/spectrallibrary_AWI.xlsx`](input/spectrallibrary_AWI.xlsx)
was kindly provided by [Dr. Marianna Altenburg Soppa](https://www.awi.de/en/about-us/organisation/staff/single-view/mariana-altenburg-soppa.html) from Alfred-Wegener-Institut (AWI). It contains water spectra from different sources, e.g. Lake Constance, the North Sea, the Bornean coast, and the Peruvian coast.

The individual spectral profiles were stored in very different ways:
In the “Benchmark dataset” sheet, the spectral values of a single spectral profile are located in the same column, whereas on the "GLORIA" sheet, they are located in the same row. The "read_me" page contains additional metadata.

The following section demonstrates how the various profiles and their metadata can be uniformly imported into an EnMAP-Box Spectral Library, following the description of the profiles in the “read_me” sheet.


## How to import the spectral profiles into the EnMAP-Box

### A: Convert the Excel workbook data into a CSV file with consistent format

The EnMAP-Box can import spectral profiles from CSV files that are formatted like 
outputs from the EcoSIS library. 
The first row contains the field names, e.g 'profile name', 'my variable' and so on.
The field column names are followed by the column names for the wavelength in nm, e.g. `350`, `351`, ..., `2500`.
The following rows contain the action profile metadata and profile values.

````csv
name, ... , Latitude, Longitude, ..., 350, 351, ..., 2500
Profile 1, ..., 43.23, 23.23, .., 0.01, 0.03, ..., 0.45
...
````
To create such a table:

1. Open the spectrallibrary_AWI.xlsx workbook in a spreadsheet editor.
2. Create a new empty spreadsheet in a spreadsheet editor to copy & paste data from spectrallibrary_AWI.xlsx to 
3. Copy the "read_me" table into the new spreadsheet.
4. Append the "GLORIA dataset" to the new spreadsheet table. 
   * Ensure that pasted lines match on the `GLORIA_ID` column values.
   * Move the pasted wavelength values (*Rrs_350*, *Rrs_351*, ...) to the top row and
     remove the *Rrs_* prefix
   * Ensure that Longitude and Latitude values are recognized as numbers, not text (i.e. `47.634` instead `47,634`)

5. The profile values in the "Benchmark dataset" needs to be transposed.
   Take care that the GLORIA data starts with 350 nm, but the benchmark at 380 nm!   
   * select the column values of the "MEAN_Rs" column
   * paste them transposed into the Lake Constance line and column related to 380 nm of the new spreadsheet table

6. Ensure that numbers are recognized as numbers: 
   * Set the format for each data cell that contains a numeric value to Decimal, i.e.
     *Latitude*, *Longitude* and all cells with wavelength values,
   * Set empty cells in the 2nd line, and hence the fist line with data, to NaN.
   
7. Save the new spreadsheet as CSV file.

Prepare an EcoSIS CSV from the workbook, then use **Import spectral profiles** (`enmapbox:importspectralprofiles`) in QGIS with EnMAP-Box enabled.

1. Use one CSV row per spectrum and numeric wavelength headers from `350` through `830` in 1 nm steps. For Lake Constance, transpose the `Wavelength` and `MEAN R_rs` columns into wavelength headers and one row of values. For GLORIA, copy the 19 rows with a `GLORIA_ID` and match `Rrs_350` through `Rrs_830` to the numeric headers. Keep missing samples blank.
2. Add the metadata from `read_me`. Match the Lake Constance row to the `Benchmark` entry and match GLORIA rows by `GLORIA_ID`. Use `latitude_deg` and `longitude_deg` to carry the supplied coordinates as attributes.
3. Select **EcoSIS** as the input type and save the result to `output/spectral_library.gpkg`. The algorithm writes the profiles to the `reflectance` field and creates a companion `spectral_library.qml` style. Open the GeoPackage in EnMAP-Box to view the 20 spectra in the Spectral Library Viewer.


### B: Use Python and GDAL

