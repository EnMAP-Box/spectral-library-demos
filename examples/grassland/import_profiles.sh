#!/usr/bin/env bash
# This example shows how to import the SVC measurements into a
# GPKG and visualize it in QGIS

# define the QGIS user profile where the EnMAP-Box plugin is installed
USER_PROFILE="enmapbox"

qgis_process --profile "$USER_PROFILE" \
    run 'enmapbox:importspectralprofiles' \
    "INPUT=input/svc" \
    "INPUT_TYPE=SVC" \
    "OUTPUT=output/spectral_library.gpkg"


# start QGIS and open the profile locations and the UAV image
# (1st source is added to the bottom of the layer tree)
qgis --profile "$USER_PROFILE" \
  input/uav/odm_orthophoto.tif \
  output/spectral_library.gpkg