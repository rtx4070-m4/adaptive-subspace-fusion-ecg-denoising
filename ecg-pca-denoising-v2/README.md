
# ECG PCA Denoising v2 (FAANG Level)

## Features
- Windowed PCA (multi-dimensional)
- Advanced noise modeling
- Shiny dashboard
- REST API (plumber)
- Docker support

## Run
Rscript run_pipeline.R

## API
plumber::plumb("api/api.R")$run(port=8000)
