# Forecasting U.S. Air Travel Demand

I wanted to see whether a forecasting model that accounts for past disruptions could beat a simple baseline: use the latest observation for the same month of the year. I tested both on 320 monthly observations of U.S. air travel demand, from January 2000 to August 2026.

**Seasonal naive came out ahead.** Its error on the 24-month test set was **2.17 billion passenger miles** in RMSE. The blend I built scored **3.42**. I used seasonal naive for the final forecast from September 2026 to August 2029.

![Observed monthly air travel demand since January 2023 and 36-month point forecasts from seasonal naive and the proposed blend](figures/forecast.png)

[See the 36 monthly forecasts](results/forecasts.csv) · [Read the R script](air_travel_forecast.R)

## How I tested it

I fitted the models on data through August 2024, then forecast September 2024 through August 2026 from that single starting point. I built the blend from seasonal naive and a seasonal ARIMA model with indicators for the 2001 and 2020 disruptions. I chose the blend’s weight using rolling forecasts inside the training period and kept it fixed for the test.

| Method | Test RMSE (billion passenger miles) |
| --- | ---: |
| **Seasonal naive** | **2.173** |
| STL plus drift | 2.795 |
| Proposed blend | 3.419 |
| Seasonal ARIMA with disruption indicators | 3.483 |
| Seasonal ARIMA | 3.581 |
| Holt–Winters | 4.301 |
| Random walk with drift | 12.877 |

The blend improved on both seasonal ARIMA fits, but repeating the latest year worked better on this test. The 36-month forecast is a set of point estimates. The test only covers 24 months ahead, so it cannot tell us how accurate the third forecast year will be.

## Run it yourself

Clone or download the repository, then run this from its folder:

```sh
Rscript air_travel_forecast.R
```

You only need base R. The script includes the fixed data snapshot and prints the test scores, rolling errors for the blend at horizons from 1 to 12 months, and the 36-month forecast table. A command-line run writes the plots to `Rplots.pdf`.

## Data

Demand is measured in revenue passenger miles on scheduled domestic and international flights operated by U.S. air carriers. The source series is monthly and not seasonally adjusted. I converted the original values from thousands to billions of passenger miles for the analysis. [U.S. Bureau of Transportation Statistics via FRED (series RPM)](https://fred.stlouisfed.org/series/RPM)
