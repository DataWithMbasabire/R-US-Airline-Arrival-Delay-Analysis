
############################################################
# MONTHLY AVERAGE ARRIVAL DELAYS BY AIRLINE (2013)
############################################################


# 1. INSTALL PACKAGES 
############################################################

# Uncomment if packages are not installed

# install.packages("tidyverse")
# install.packages("nycflights13")


# 2. LOAD LIBRARIES
############################################################

library(tidyverse)
library(nycflights13)


# 3. EXPLORE DATASETS
############################################################

View(flights)
View(airlines)


# 4. PREPARE DATASET
############################################################

# Select relevant variables and join flight information and  airline names

flights_data <- flights %>%
  select(carrier, time_hour, arr_delay) %>%
  left_join(airlines, by = "carrier")

# Positive value = Flight arrived late
# Negative value = Flight arrived early
# Zero = Flight arrived on time
# NA = Missing arrival delay information


# 5. FILTER SELECTED AIRLINES
############################################################

flights_data <- flights_data %>%
  filter(name %in% c("American Airlines Inc.",
                     "Delta Air Lines Inc.",
                     "JetBlue Airways",
                     "United Air Lines Inc."))

# 6. EXTRACT MONTH
############################################################

flights_data <- flights_data %>%
  mutate(month = month(time_hour, 
                       label = TRUE, 
                       abbr = FALSE))

# 7. CALCULATE MONTHLY AVERAGE ARRIVAL DELAY
############################################################

delay_monthly <- flights_data %>%
  group_by(name, month) %>%
  summarise(avg_arr_delay = mean(arr_delay,
                                 na.rm = TRUE),
            .groups = "drop")


# 8. IDENTIFY MONTH WITH LOWEST AVERAGE DELAY
############################################################

delay_monthly <- delay_monthly %>%
  group_by(name) %>%
  mutate(
    best_month = avg_arr_delay == min(
      avg_arr_delay,
      na.rm = TRUE
    )
  ) %>%
  ungroup()


# 9. ASSIGN BAR COLOURS
############################################################

# Gold      = Lowest average delay
# Darkgreen = Early arrival (negative delay)
# Darkred   = Late arrival (positive delay)

delay_monthly <- delay_monthly %>%
  mutate(
    delay_color = case_when(
      best_month ~ "gold",
      avg_arr_delay < 0 ~ "darkgreen",
      TRUE ~ "darkred"
    )
  )


# 10. CREATE THE GRAPH
############################################################

delay_plot <- ggplot(
  delay_monthly,
  aes(
    x = month,
    y = avg_arr_delay,
    fill = delay_color
  )
) +
  
  # Create bars
  geom_col(
    width = 0.9
  ) +
  
  # Add black outlines to gold bars
  geom_col(
    data = delay_monthly %>% filter(best_month),
    fill = "gold",
    colour = "black",
    linewidth = 0.7,
    width = 0.9
  ) +
  
  # Arrange airlines in a 2 x 2 layout
  facet_wrap(
    ~ name,
    ncol = 2,
    scales = "fixed"
  ) +
  
  # Use assigned bar colours
  scale_fill_identity() +
  
  # Set identical Y-axis scales for all airlines
  scale_y_continuous(
    breaks = seq(-10, 20, by = 10),
    limits = c(-10, 20),
    expand = expansion(mult = 0)
  ) +
  
  # Graph titles and labels
  labs(
    title = "Monthly Average Arrival Delays by Airline (2013)",
    
    subtitle = paste(
      "Gold bars indicate the month with the",
      "lowest average arrival delay for each airline."
    ),
    
    x = NULL,
    
    y = "Average Arrival Delay (minutes)"
  ) +
  
  # Apply clean black-and-white theme
  theme_bw() +
  
  # Customise graph appearance
  theme(
    
    # Main title
    plot.title = element_text(
      face = "bold",
      size = 14,
      colour = "black"
    ),
    
    # Subtitle
    plot.subtitle = element_text(
      size = 10,
      colour = "grey30",
      margin = margin(b = 8)
    ),
    
    # Rotate month labels
    axis.text.x = element_text(
      angle = 45,
      hjust = 1,
      size = 9,
      colour = "black"
    ),
    
    # Y-axis labels
    axis.text.y = element_text(
      size = 9,
      colour = "black"
    ),
    
    # Y-axis title
    axis.title.y = element_text(
      size = 11,
      colour = "black"
    ),
    
    # Airline panel labels
    strip.text = element_text(
      face = "bold",
      size = 10,
      colour = "black"
    ),
    
    # Grey backgrounds for airline names
    strip.background = element_rect(
      fill = "grey85",
      colour = "black"
    ),
    
    # Major grid lines
    panel.grid.major = element_line(
      colour = "grey90",
      linewidth = 0.3
    ),
    
    # Minor grid lines
    panel.grid.minor = element_line(
      colour = "grey95",
      linewidth = 0.2
    ),
    
    # Spacing between panels
    panel.spacing = unit(0.15, "cm")
  )


# 11. DISPLAY GRAPH
############################################################

print(delay_plot)


# 12. SAVE GRAPH
############################################################

ggsave(
  filename = "monthly_airline_delays_2013.png",
  plot = delay_plot,
  width = 12,
  height = 8,
  dpi = 300,
  bg = "white"
)


# 13. VIEW MONTHLY SUMMARY
############################################################

View(delay_monthly)


# 14. DISPLAY BEST MONTH FOR EACH AIRLINE
############################################################

best_month_summary <- delay_monthly %>%
  filter(best_month) %>%
  select(
    name,
    month,
    avg_arr_delay
  ) %>%
  arrange(name)

print(best_month_summary)

#DOWNLOAD FILES
#---------------------------------------

# Export the flights dataset as CSV
write.csv(
  flights,
  "nyc_flights_2013.csv",
  row.names = FALSE
)


write.csv(
  flights,"E:\MY_COURSES\R STUDIO\Advanced_ggplot_Join_function",
  row.names = FALSE)

write.csv(airlines, "airlines.csv", row.names = FALSE)
