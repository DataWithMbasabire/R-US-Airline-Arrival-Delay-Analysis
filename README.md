# ✈️ NYC Flights 2013: Airline Arrival Delay Analysis

![R](https://img.shields.io/badge/R-Data%20Analysis-blue)
![ggplot2](https://img.shields.io/badge/ggplot2-Data%20Vizualization-green)
![tidyverse](https://img.shields.io/badge/tidyverse-Data%20Manipulation-orange)
![Project](https://img.shields.io/badge/Project-Exploratory%20Data%20Analysis-purple)

## 📌 Project Overview

This project investigates monthly variations in average flight arrival delays among four major US airlines operating from New York City airports in 2013.
Using the NYC Flights 2013 dataset, the analysis explores airline arrival punctuality by calculating monthly average arrival delays and comparing performance across airlines.

The analysis was conducted using R and the tidyverse ecosystem, applying data selection, filtering, joining, date extraction, grouping, summarisation, and data visualisation techniques.
The final visualisation uses a faceted bar chart to compare monthly arrival delay patterns and highlights the month with the lowest average arrival delay for each airline. 

- **Airlines Included:** American Airlines Inc., Delta Air Lines Inc., JetBlue Airways, and United Air Lines Inc.
- **Main Analytical Question:** How does average arrival delay vary across months and airlines, and which month records the lowest average arrival delay for each airline?

---

## 🎯 Project Objectives

The project aims to:
- Examine monthly average arrival delays for four selected airlines.
- Compare airline arrival delay patterns throughout 2013.
- Identify the month with the lowest average arrival delay for each airline.
- Distinguish between positive and negative average arrival delays.
- Visualize differences in airline arrival punctuality using ggplot2.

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

## 📊 Data Vizualization

### Monthly Average Arrival Delays by Airline (2013)

![Monthly Average Arrival Delays by Airline](monthly_airline_delays_2013.png)

The vizualization compares monthly average arrival delays across the four selected airlines.

### Colour Interpretation

- 🟨 **Gold:** Month with the lowest average arrival delay.
- 🟩 **Dark Green:** Negative average arrival delay (early arrivals on average).
- 🟥 **Dark Red:** Positive average arrival delay (late arrivals on average).

The gold bars identify the best-performing month in terms of the lowest average arrival delay for each airline.

---

## 📈 Key Findings

The vizualization reveals several patterns in airline arrival delays:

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

---

## 💡 Key Analytical Insights

The results highlight several important observations:

- The four airlines exhibit different monthly delay patterns, suggesting that arrival punctuality is not consistent across airlines or seasons.
- All four airlines record their lowest monthly average arrival delay in either September or October.
- June and July are associated with comparatively high positive average arrival delays for several airlines, particularly Delta, JetBlue, and United.
- Negative average arrival delays indicate that flights arrived earlier than scheduled on average. However, this does not imply that all flights arrived early.
- Grouping flight-level observations by airline and month makes it easier to identify temporal patterns and compare airline performance that may not be apparent from annual averages alone.

---

## Let's Connect

[![LinkedIn](https://img.shields.io/badge/LINKEDIN-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/protogene-mbasabire-46184a120/)
[![ResearchGate](https://img.shields.io/badge/RESEARCHGATE-00CCBB?style=for-the-badge&logo=researchgate&logoColor=white)](https://www.researchgate.net/profile/Protogene-Mbasabire)

#### 🌍 Transforming Data into Actionable Insights, Informed Decisions, and Meaningful Impact

---

