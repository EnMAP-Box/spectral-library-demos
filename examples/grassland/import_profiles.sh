#!/usr/bin/env bash
# This example shows how to import SVC measurements into a
# GPKG and visualize it in QGIS

# define the QGIS user profile where the EnMAP-Box plugin is installed
USER_PROFILE="enmapbox"

qgis_process --profile "$USER_PROFILE" \
    run 'enmapbox:importspectralprofiles' \
    "INPUT=input/svc" \
    "INPUT_TYPE=SVC" \
    "OUTPUT=output/spectral_library.gpkg"

# start QGIS (using the user profile that has the EnMAP-Box plugin installed)
# and open the profile locations (spectral_library.gpkg) and the UAV image (odm_orthophoto.tif)
qgis --profile "$USER_PROFILE" \
  input/uav/odm_orthophoto.tif \
  output/spectral_library.gpkg