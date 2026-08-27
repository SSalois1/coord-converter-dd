# NOAA Statistical Area Coordinate Lookup Tool


## Overview
An interactive, serverless web application designed to convert 
geographic coordinates into Decimal Degrees and determine the
corresponding **[NOAA GARFO Groundfish Statistical Area](https://www.fisheries.noaa.gov/resource/map/greater-atlantic-region-statistical-areas)**.

### Credits & Acknowledgments
- **Katie Viducic (katherine.viducic@noaa.gov)**: Developed the scripts that include 
coordinate transformation functions and interactive map.
- **NOAA Greater Atlantic Regional Fisheries Office (GARFO)**: Provided the GIS
data used to deptic the boundaries of the Fisheries Statistical Areas in the 
Northeast Region.

--- 

## The App

**🔗 [Click Here to Open Coordinate Converter Tool](https://github.com/SSalois1/coord-converter-dd/)** 

---  
  


### Features

- **Multi-Format Coordinate Input:** Supports Decimal Degrees (**DD**),
Degrees Decimal Minutes (**DDM**), and Degrees Minutes Seconds (**DMS**).
- **Serverless Web Execution:** Powered by **Shinylive** and WebAssembly (`webR`).
The app runs entirely in your local browser window without relying on an external 
R server backend.
- **Interactive Mapping:** Features an integrated `leaflet` map using ESRI Ocean 
Basemap layers to dynamically pin searched locations and visualize boundary outlines.
- **Instant Spatial Joins:** Uses the `sf` package locally to identify shapes m
atching the coordinates instantly upon submission.

---
  

### Local Development & Updates

To make adjustments to this application, always modify the code located 
inside the `app/app.R` path. Do not directly edit files inside the `docs/` folder, 
as they are wiped out and recompiled automatically during exports.

### Recompilation Steps:
1. Open `coord-converter-dd.Rproj` inside RStudio.
2. Open and source the `deploy.R` script file to build the distribution 
output directory:
  ```r
  library(shinylive)
  shinylive::export(appdir = "app", destdir = "docs")
  ```
3. Test changes locally inside an isolated server container before pushing:
  ```r
  library(httpuv)
  httpuv::runStaticServer("docs/")
  ```
4. Commit updates and push them to your repository `main` branch to trigger
  live GitHub Pages synchronization updates automatically.

---
  
NOAA Disclaimer: This repository is a scientific product and is not official 
communication of the National Oceanic and Atmospheric Administration, or the 
United States Department of Commerce. All NOAA GitHub project code is provided
on an ‘as is’ basis and the user assumes responsibility for its use. Any claims
against the Department of Commerce or Department of Commerce bureaus stemming
from the use of this GitHub project will be governed by all applicable Federal 
law. Any reference to specific commercial products, processes, or services by 
service mark, trademark, manufacturer, or otherwise, does not constitute or 
imply their endorsement, recommendation or favoring by the Department of
Commerce. The Department of Commerce seal and logo, or the seal and logo of 
a DOC bureau, shall not be used in any manner to imply endorsement of any
commercial product or activity by DOC or the United States Government.  
  