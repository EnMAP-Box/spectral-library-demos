
![EnMAP-Box logo beside an aerial illustration of grassland, rock, and water with schematic spectral reflectance curves](banner.png)

# Spectral Library Examples


This repository provides a collection of exemplary spectral libraries, that can be 
used to demonstrate features of the EnMAP-Box.

The example (within the `examples/` folder) have been collected by different research groups, in different projects, using different
methods, instruments and sampling setups. 
The data is provided "as is" within a `examples/<example name>/input` directory.


| File / Folder   | Description   |
|---|---|
| `input`  | Folder with input data, 'as is' |
| `output`  | Folder with data that can be opended in EnMAP-Box  |
| `description.md`  | Description of steps how to import the input data into the EnMAP-Box  |
| `.assets`  | Images and other resources used within the `description.md`  |



In the `description.md` we aim to provide a step-to-step guide 
how the data can be imported into QGIS and the EnMAP-Box. If possible, this includes

* [ ] a step-to-step guide using the EnMAP-Box GUI
* [ ] a CLI script
* [ ] a Python script
* [ ] a Jupyter notebook

The `output/spectral_library.gpkg` is one of the final outputs that contains the profile data and additional measurements, e.g. coordinates.

## Examples

![Grassland (Germany)](examples/grassland/description.md)


## Documentation

The Markdown documentation is in [`docs/`](docs/index.md). To preview it locally, run these commands from the repository root in a Python virtual environment:

```sh
python -m pip install -r requirements-docs.txt
python -m mkdocs serve
```

Open the address printed by MkDocs. Run `python -m mkdocs build --strict` to check the documentation and generate the static site in `site/`.

To host the documentation on GitLab Pages, import or mirror this repository into a GitLab project with Pages and a CI runner enabled. Push the documentation and [GitLab CI configuration](.gitlab-ci.yml) to the GitLab project's default branch. After the pipeline succeeds, find the site URL under **Deploy > Pages** in the GitLab project.
