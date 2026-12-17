# STS3409 Group Assignment 1: Laos Climate Statistics (MLE Portal)

Interactive ShinyR dashboard for exploring long-term daily climate data in **Laos** (1948–2013) and performing Maximum Likelihood Estimation (MLE), likelihood surface visualization, Fisher Information computation, and goodness-of-fit diagnostics.

## Live Application
- **ShinyApp URL:** (https://ibtisamsalahudin.shinyapps.io/final_1/)

## Repository Structure
- `Final 1.R` — Complete Shiny application (Tabs 1–4)
- `clean_data.R` — Data merging, unit conversion, and cleaning script
- `data/` — Raw and cleaned daily climate datasets:
  - `data/climate_clean.csv` — Cleaned dataset (1948–2013, n = 24,107, 0 NA)
  - `data/Rainfall.csv` — Raw daily precipitation data
  - `data/Air temperature.csv` — Raw daily air temperature data
  - `data/Wind speed.csv` — Raw daily wind speed data
- `README.md` — Project overview and setup instructions

## Data Source & Dictionary
- **Source:** NASA Earthdata / Giovanni (`GLDAS_CLSM025_D V2.0`, 0.25° × 0.25° daily grid)
- **Period:** 1 January 1948 – 31 December 2013 (66 complete years; the single `2014-01-01` row was removed for complete annual summaries)
- **Seasonal Classification:** Wet Season (May–October) | Dry Season (November–April)

| Column | Description | Unit |
|---|---|---|
| `date` | Observation date (`YYYY-MM-DD`) | — |
| `rain_mm` | Daily precipitation (converted from kg m⁻² s⁻¹ × 86,400) | mm/day |
| `temp_C` | Daily air temperature (converted from Kelvin − 273.15) | °C |
| `wind_ms` | Daily wind speed | m/s |

*Note: Exact zeros and near-zero trace days (≤ 0.1 mm/day) in `rain_mm` are retained in `climate_clean.csv` for accurate EDA in Tab 1, and automatically filtered in Tab 2 when fitting positive-only distributions (Gamma, Weibull, Lognormal).*

## Required R Packages
- `shiny`
- `bslib`
- `plotly`
- `dplyr`

Install all dependencies in R:
```r
install.packages(c("shiny", "bslib", "plotly", "dplyr"))
```

## How to Run Locally
1. Clone or download this repository.
2. Open RStudio and set the working directory to the repository root folder.
3. *(Optional)* Re-run the data cleaning script:
   ```r
   source("clean_data.R")
   ```
4. Launch the Shiny app:
   ```r
   shiny::runApp("Final 1.R")
   ```
