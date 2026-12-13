# Underpowered Research Undermines Science

[![Python package tests](https://github.com/sergezaugg/type_m_error/actions/workflows/Rtests.yml/badge.svg)](https://github.com/sergezaugg/type_m_error/actions/workflows/Rtests.yml)
[![Docker build](https://github.com/sergezaugg/type_m_error/actions/workflows/docker-publish.yml/badge.svg)](https://github.com/sergezaugg/type_m_error/actions/workflows/docker-publish.yml)
![R](https://img.shields.io/badge/R-4.5.1-blue?logo=r&logoColor=white)
[![GitHub tag](https://img.shields.io/github/v/tag/sergezaugg/type_m_error)](https://github.com/sergezaugg/type_m_error/tags)
![License](https://img.shields.io/badge/license-MIT-green)
[![Deployed on Posit Connect Cloud](https://img.shields.io/badge/Deployed%20on-Posit%20Connect%20Cloud-blue?logo=posit&logoColor=white)](https://serge-zaugg-jbd0hdajdppyc.share.connect.posit.cloud/)

### Features
- Interactive exploration of why underpowered studies can be problematic.
- Light & dark themes
- For didactic purposes
- Repo name is because bias from selective publishing of 'significant' studies is called "Type-M error"

### Preview
<img src="contents/Screenshot_drk.png" width="400">
<img src="contents/Screenshot_lgt.png" width="400">

### Dependencies
- R 4.5.1
- tidyverse · shiny · bslib · metafor

### Data Source
- Simulated data, no external data needed.

### Installation
* Install R and Rstudio (and git)
* In Terminal/cmd/bash: Clone this repository
* Open this repo in Rstudio as a project (e.g. double-click **type_m_error.Rproj**)
* In R console:
  * Activate renv: ```renv::activate()```
  * Check needed R packages: ```renv::status()```
  * Install packages from renv.lock: ```renv::restore()```



### Usage - Start app with R-studio (Recommended)
Open repo in Rstudio as a project (e.g. double-click ```type_m_error.Rproj```)  
==> Easiest is to open app.R and then use the "Run app" button  


For more control, use Rstudio's terminal and do  
```bash
Rscript --vanilla -e "shiny::runApp(launch.browser = TRUE)"
```
More arguments can be provided, e.g.:  
```bash
Rscript --vanilla -e "shiny::runApp(launch.browser = TRUE, port = 3838, host = '127.0.0.1')"
```



### Usage - Docker Image 

[See docker readme](docker/readme.md) to build a new image

or 

[Download pre-built image from docker hub](https://hub.docker.com/r/sergezaugg/type-m-error)


### Project Structure

```text
type_m_error/
│
├── app.R                    # Main application entry point
├── src/                     # Shared functions, shiny ui and server components 
├── contents/                # Static items: text, pics, codebooks etc.
├── styles/                  # Style definitions, mostly CSS
│
├── renv/                    # Project-specific package environment
├── renv.lock                # Package versions and dependency snapshot
├── .Rprofile                # R startup config (used for renv activation)
│
├── sandbox/                 # misc temp code used for dev (not called by app)
├── .gitignore               # Files excluded from version control
├── type_m_error.Rproj # RStudio project configuration
├── readme.md
└── LICENSE
```

### Credits
Web-app concept, analytics and implementation by Serge Zaugg ([Pollito-ML](https://github.com/sergezaugg))

### License
[MIT License - © 2026 Serge Zaugg](LICENSE)

# Appendix

### Usage - Start app with PowerShell

Navigate to dir containing Rscript.exe

```bash
cd <dir containing Rscript.exe>
```

Example ```cd "C:\Program Files\R\R-4.5.1\bin\"``` path many vary on each computer.

Install dependencies (skip if you already executed installation steps above)

```bash
.\Rscript -e "renv::restore(project = '.../type_m_error')"
```

Call Rscript with repo path as argument to runApp(), below replace ... by your path to repo

```bash
.\Rscript --no-init-file -e "shiny::runApp(appDir = '.../type_m_error', launch.browser = TRUE)"
```


