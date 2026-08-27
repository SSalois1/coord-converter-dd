## Compile app and test ##
# Compile your app into static assets inside the docs/ folder
shinylive::export(appdir = "app", destdir = "docs")
# test if the shapefiles load correctly in a serverless environment before pushing
httpuv::runStaticServer("docs/")