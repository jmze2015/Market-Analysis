
#install.packages(c("quantmod", "tidyquant", "tseries", "fredr"))

# library(quantmod)
# library(tidyquant)
# library(tseries)
# library(fredr)
# library(ggplot2)
library(plotly)


## returns xts or time series format.  
AAPL_data <- getSymbols("AAPL", from = "2025-01-01", auto.assign = FALSE)

## keep xts format for...
## time based subsetting
# AAPL_data["2020-07-01"]
# AAPL_data["2020"]
# AAPL_data["2020/2022"]

## column extraction
# Cl(AAPL_data) ## closing
# Vo(AAPL_data) ## volume


## manual conversion to data.frame
AAPL_df <- data.frame(
  Date = index(AAPL_data),
  coredata(AAPL_data)
)

head(AAPL_df)
P <- ggplot(data = AAPL_df, aes(x = Date)) +
  geom_line(aes(y = AAPL.Open, color = "Opening Price")) +
  geom_line(aes(y = AAPL.Close, color = "Closing Price")) +
  scale_x_date(
    date_breaks = "2 months",
    date_labels = "%Y-%m"
  ) +
  theme(
    panel.grid.major = element_line(size = 0.5),
    panel.grid.minor = element_line(size = 0.25)
  ) +
  labs(title = "Apple Stock",
       x = "Date", 
       y = "Value (USD)") 
ggplotly(P)
