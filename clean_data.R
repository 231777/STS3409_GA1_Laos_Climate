library(dplyr)

rain_raw <- read.csv("data/Rainfall.csv", skip = 8, header = TRUE, stringsAsFactors = FALSE)
temp_raw <- read.csv("data/Air temperature.csv", skip = 8, header = TRUE, stringsAsFactors = FALSE)
wind_raw <- read.csv("data/Wind speed.csv", skip = 8, header = TRUE, stringsAsFactors = FALSE)

names(rain_raw)[1:2] <- c("date", "rain_raw")
names(temp_raw)[1:2] <- c("date", "temp_K")
names(wind_raw)[1:2] <- c("date", "wind_ms")

rain_raw$date <- as.Date(rain_raw$date)
temp_raw$date <- as.Date(temp_raw$date)
wind_raw$date <- as.Date(wind_raw$date)

climate_clean <- rain_raw[, c("date", "rain_raw")] %>%
  inner_join(temp_raw[, c("date", "temp_K")], by = "date") %>%
  inner_join(wind_raw[, c("date", "wind_ms")], by = "date") %>%
  mutate(
    
    rain_mm = as.numeric(rain_raw) * 86400,    # kg/m^2/s -> mm/day
    temp_C  = as.numeric(temp_K) - 273.15,     # Kelvin   -> Celsius
    wind_ms = as.numeric(wind_ms)              # kekal m/s
  ) %>%
  
  filter(date <= as.Date("2013-12-31")) %>%
  
  select(date, rain_mm, temp_C, wind_ms) %>%
  arrange(date)

if (!dir.exists("data")) dir.create("data")
write.csv(climate_clean, "data/climate_clean.csv", row.names = FALSE)

cat("Number of rows:", nrow(climate_clean), "\n")
cat("Date range:", as.character(min(climate_clean$date)), "to", as.character(max(climate_clean$date)), "\n")
cat("Number of missing values (NA):", sum(is.na(climate_clean)), "\n")