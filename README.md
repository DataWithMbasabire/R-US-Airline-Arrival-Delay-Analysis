# ✈️ NYC Flights 2013: Airline Arrival Delay Analysis

![R](https://img.shields.io/badge/R-Data%20Analysis-blue)
![ggplot2](https://img.shields.io/badge/ggplot2-Data%20Visualization-green)
![tidyverse](https://img.shields.io/badge/tidyverse-Data%20Manipulation-orange)
![Project](https://img.shields.io/badge/Project-Exploratory%20Data%20Analysis-purple)

## 📌 Project Overview

This project explores monthly average arrival delays among four major US airlines using the **NYC Flights 2013 dataset**.

The analysis was conducted using **R, tidyverse, dplyr, lubridate, and ggplot2** to investigate monthly variations in airline arrival punctuality.

The project focuses on four airlines:

- American Airlines Inc.
- Delta Air Lines Inc.
- JetBlue Airways
- United Air Lines Inc.

The analysis identifies the month with the lowest average arrival delay for each airline and visualises monthly patterns using faceted bar charts.

---

## 🎯 Project Objectives

The objectives of this project are to:

1. Analyse monthly average arrival delays for four selected airlines.
2. Compare airline arrival punctuality throughout 2013.
3. Identify the month with the lowest average arrival delay for each airline.
4. Distinguish between positive and negative average arrival delays.
5. Develop an informative visualisation using ggplot2.
6. Demonstrate practical skills in data manipulation, joining, aggregation, and visualisation using R.

---

## 📂 Dataset Description

The analysis uses the **nycflights13** dataset, available through the R package `nycflights13`.

The dataset contains flight information for flights departing from New York City airports in 2013.

### Datasets Used

Two datasets were used:

**1. flights**

Contains flight information, including:

| Variable | Description |
|----------|-------------|
| carrier | Airline carrier code |
| time_hour | Scheduled departure date and hour |
| arr_delay | Arrival delay in minutes |

**2. airlines**

Contains airline identification information:

| Variable | Description |
|----------|-------------|
| carrier | Airline carrier code |
| name | Full airline name |

The datasets were combined using a **left join** based on the `carrier` variable.

### Arrival Delay Interpretation

- **Positive values:** Flights arrived late on average.
- **Negative values:** Flights arrived early on average.
- **Zero:** Flights arrived on time on average.
- **NA:** Missing arrival delay information.

Missing values were excluded when calculating monthly averages.

---

## 🛠️ Tools and Technologies

The following tools and R packages were used:

| Tool / Package | Purpose |
|----------------|---------|
| R | Data analysis and statistical programming |
| RStudio | Development environment |
| tidyverse | Data manipulation and visualisation |
| dplyr | Data filtering, joining, grouping, and summarising |
| ggplot2 | Data visualisation |
| lubridate | Date and time manipulation |
| nycflights13 | Source dataset |
| GitHub | Project documentation and version control |

---

## 🔍 Data Analysis Workflow

The analysis followed six main steps.

### Step 1: Data Preparation

Relevant variables were selected from the flights dataset and joined with airline names.

```r
flights_data <- flights %>%
  select(carrier, time_hour, arr_delay) %>%
  left_join(airlines, by = "carrier")
```

### Step 2: Filter Selected Airlines

The analysis focused on four airlines.

```r
flights_data <- flights_data %>%
  filter(name %in% c(
    "American Airlines Inc.",
    "Delta Air Lines Inc.",
    "JetBlue Airways",
    "United Air Lines Inc."
  ))
```

### Step 3: Extract Month

The month was extracted from the scheduled departure date.

```r
flights_data <- flights_data %>%
  mutate(
    month = month(
      time_hour,
      label = TRUE,
      abbr = FALSE
    )
  )
```

### Step 4: Calculate Monthly Average Arrival Delays

Monthly average arrival delays were calculated for each airline.

```r
delay_monthly <- flights_data %>%
  group_by(name, month) %>%
  summarise(
    avg_arr_delay = mean(
      arr_delay,
      na.rm = TRUE
    ),
    .groups = "drop"
  )
```

### Step 5: Identify the Lowest Average Delay Month

The month with the lowest average arrival delay was identified separately for each airline.

```r
delay_monthly <- delay_monthly %>%
  group_by(name) %>%
  mutate(
    best_month = avg_arr_delay == min(
      avg_arr_delay,
      na.rm = TRUE
    )
  ) %>%
  ungroup()
```

### Step 6: Assign Colours for Visualisation

Conditional colours were assigned to distinguish monthly arrival delay patterns.

```r
delay_monthly <- delay_monthly %>%
  mutate(
    delay_color = case_when(
      best_month ~ "gold",
      avg_arr_delay < 0 ~ "darkgreen",
      TRUE ~ "darkred"
    )
  )
```

---

## 📊 Data Visualisation

### Monthly Average Arrival Delays by Airline (2013)

![Monthly Average Arrival Delays by Airline](monthly_airline_delays_2013.png)

The visualisation compares monthly average arrival delays across the four selected airlines.

Each airline is displayed in a separate panel, allowing monthly patterns to be compared.

### Colour Interpretation

- 🟨 **Gold:** Month with the lowest average arrival delay.
- 🟩 **Dark Green:** Negative average arrival delay (early arrivals on average).
- 🟥 **Dark Red:** Positive average arrival delay (late arrivals on average).

The graph uses a consistent Y-axis scale across all four airlines.

**Note:** The displayed Y-axis ranges from -10 to +20 minutes. Values outside this range may be visually truncated.

---

## 📈 Key Findings

The visualisation reveals several patterns in airline arrival delays.

### ✈️ American Airlines

- Average arrival delays fluctuate throughout the year.
- Several months record negative average arrival delays.
- **September** has the lowest average arrival delay.
- April, June, and December show relatively higher positive delays.

### ✈️ Delta Air Lines

- Monthly arrival delays vary considerably.
- June and July show relatively high positive average delays.
- **October** has the lowest average arrival delay.
- Several months record negative average delays.

### ✈️ JetBlue Airways

- JetBlue records positive average arrival delays during most months.
- June and December show particularly high average delays.
- **October** has the lowest average arrival delay.
- September, October, and November record negative average delays.

### ✈️ United Air Lines

- Monthly arrival delays fluctuate throughout the year.
- June, July, and December show relatively high positive delays.
- **September** has the lowest average arrival delay.
- May, October, and November also record negative average delays.

### 🏆 Months with the Lowest Average Arrival Delay

| Airline | Lowest Average Delay Month |
|---------|----------------------------|
| American Airlines | September |
| Delta Air Lines | October |
| JetBlue Airways | October |
| United Air Lines | September |

These findings are based on the monthly average arrival delays displayed in the visualisation.

---

## 💡 Key Insights

The analysis highlights several important observations:

**1. Arrival punctuality varies across airlines.**

Different airlines exhibit different monthly average arrival delay patterns.

**2. September and October show favourable results.**

All four airlines record their lowest average arrival delays in either September or October.

**3. Summer months show relatively higher delays for several airlines.**

June and July have comparatively high average arrival delays for some airlines.

**4. Negative average delays indicate early arrivals on average.**

A negative monthly average does not mean that every flight arrived early.

**5. Monthly analysis provides useful insights.**

Examining monthly averages reveals variations that may be hidden in annual averages.

---

## 🚀 How to Run the Project

### 1. Install Required Packages

Open RStudio and run:

```r
install.packages("tidyverse")
install.packages("nycflights13")
```

### 2. Load Libraries

```r
library(tidyverse)
library(nycflights13)
```

### 3. Run the Analysis

Open the R script:

`airline_delay_analysis.R`

Run the script in RStudio.

### 4. Generate the Visualisation

The script generates a faceted bar chart comparing monthly average arrival delays.

### 5. Export the Graph

The graph can be saved using:

```r
ggsave(
  filename = "monthly_airline_delays_2013.png",
  plot = delay_plot,
  width = 12,
  height = 8,
  dpi = 300,
  bg = "white"
)
```

---

## 📁 Project Structure

```text
nyc-flights-arrival-delay-analysis/
│
├── README.md
│
├── airline_delay_analysis.R
│
├── nyc_flights_arrival_delay_analysis.Rmd
│
├── data/
│   └── nyc_flights_2013.zip
│
└── monthly_airline_delays_2013.png
```

### File Descriptions

- **README.md:** Project documentation, methodology, and findings.
- **airline_delay_analysis.R:** Complete R script for data preparation, analysis, and visualisation.
- **nyc_flights_arrival_delay_analysis.Rmd:** Reproducible R Markdown report.
- **nyc_flights_2013.zip:** Compressed NYC Flights 2013 dataset.
- **monthly_airline_delays_2013.png:** Final data visualisation.

---

## ⚠️ Project Limitations

This analysis has several limitations:

1. Only four airlines were selected.
2. The analysis covers flights departing from NYC airports in 2013.
3. Monthly averages do not capture variation among individual flights.
4. Missing arrival delay observations were excluded.
5. The analysis does not investigate the causes of delays.
6. The graph uses a restricted Y-axis range, which may truncate some values.

---

## 🔮 Future Improvements

Future work could include:

- Comparing departure and arrival delays.
- Calculating the percentage of delayed flights.
- Investigating seasonal arrival delay patterns.
- Comparing performance across NYC airports.
- Exploring relationships between weather conditions and flight delays.
- Creating interactive dashboards using Shiny or Plotly.

---

## 📚 Data Source

**Dataset:** NYC Flights 2013

**R Package:** `nycflights13`

**Source:** https://cran.r-project.org/package=nycflights13

The dataset is publicly available through the R package.

---

## ✅ Conclusion

This project demonstrates how R and the tidyverse ecosystem can be used to analyse airline arrival punctuality through data manipulation, aggregation, and visualisation.

By comparing monthly average arrival delays across four airlines, the analysis identifies variations in airline performance and highlights the months with the lowest average arrival delays.

The project demonstrates practical skills in:

- Data cleaning and preparation
- Joining relational datasets
- Data filtering and transformation
- Grouping and summarising observations
- Working with date variables
- Conditional formatting
- Data visualisation with ggplot2
- Communicating analytical findings

These skills are relevant to data analytics, business intelligence, and exploratory data analysis.

---

## 👤 Author

**Protogene Mbasabire**

*Data Analysis and Visualisation Project Using R*

---

