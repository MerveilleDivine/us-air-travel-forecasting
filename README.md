# Forecasting U.S. Air Travel Demand

This course project compares standard forecasting methods and an intervention-adjusted blend on 320 monthly observations from January 2000 to August 2026.

## Run the analysis

Open [air_travel_forecast.R](air_travel_forecast.R) in R or run the following command from the repository folder:

```sh
Rscript air_travel_forecast.R
```

The script uses base R and includes the exact data snapshot used in the report. It prints the descriptive statistics, model scores, horizon-wise errors and 36 monthly forecasts. In a non-interactive R session, figures go to `Rplots.pdf`.

## Main result

Seasonal naive scored 2.173 billion passenger miles in RMSE on the September 2024 to August 2026 holdout. The proposed blend scored 3.419. The final seasonal naive forecast runs from September 2026 to August 2029.

## Data

U.S. Bureau of Transportation Statistics, *Revenue Passenger Miles for U.S. Air Carrier Domestic and International, Scheduled Passenger Flights* (RPM), retrieved from [FRED, Federal Reserve Bank of St. Louis](https://fred.stlouisfed.org/series/RPM). See the [underlying data table](https://fred.stlouisfed.org/data/RPM). The series is monthly, in thousands of revenue passenger miles, and is not seasonally adjusted.
