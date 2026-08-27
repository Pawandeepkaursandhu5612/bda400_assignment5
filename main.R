# BDA400 Assignment 5
# Technical Analysis using R

# Load all functions
source("sma.R")
source("ema.R")
source("macd.R")
source("stdev.R")
source("linreg.R")
source("rsi.R")
source("stoch_rsi.R")
source("crossover.R")
source("crossunder.R")


# Sample data
data <- c(
  45, 50, 48, 55, 52,
  49, 58, 60, 65, 62,
  68, 70, 67, 72, 75,
  73, 78, 80, 76, 82
)


# 1. SMA
print("===== SMA =====")
print(sma(data, 3))


# 2. EMA
print("===== EMA =====")
print(ema(data, 3))


# 3. MACD
print("===== MACD =====")
print(macd(data, 3, 5, 2))


# 4. Standard Deviation
print("===== STANDARD DEVIATION =====")
print(stdev(data))


# 5. Linear Regression
print("===== LINEAR REGRESSION =====")
print(linreg(data, 10, 0))


# 6. RSI
print("===== RSI =====")
print(rsi(data, 5))


# 7. Stochastic RSI
print("===== STOCHASTIC RSI =====")
print(stoch_rsi(data, 5, 3, 3))


# Two arrays for crossover tests
arr1 <- c(10, 12, 15, 20, 18, 22, 25, 24, 21)

arr2 <- c(18, 20, 22, 18, 15, 12, 10, 11, 13)


# 8. Crossover
print("===== CROSSOVER =====")
print(crossover(arr1, arr2))


# 9. Crossunder
print("===== CROSSUNDER =====")
print(crossunder(arr1, arr2))
# Load Tesla stock data

stock_data <- read.csv("stock_data.csv")
names(stock_data)
# View first six rows
head(stock_data)

# View column names
names(stock_data)
# Prepare Tesla stock data

stock_data$Date <- as.Date(stock_data$Date)

stock_data$Open <- as.numeric(stock_data$Open)

stock_data$High <- as.numeric(stock_data$High)

stock_data$Low <- as.numeric(stock_data$Low)

stock_data$Close <- as.numeric(stock_data$Close)

stock_data$Volume <- as.numeric(stock_data$Volume)
# Check the structure of the stock data

str(stock_data)
head(stock_data)
# Apply SMA to Tesla closing prices

closing_prices <- stock_data$Close

sma_values <- sma(closing_prices, period = 5)

# Add SMA to the stock data
stock_data$SMA_5 <- NA

stock_data$SMA_5[5:nrow(stock_data)] <- sma_values

# View the results
head(stock_data, 10)
# Apply SMA to Tesla closing prices

closing_prices <- stock_data$Close

sma_values <- sma(closing_prices, period = 5)

# Add SMA column
stock_data$SMA_5 <- NA

stock_data$SMA_5[5:nrow(stock_data)] <- sma_values

# View the results
head(stock_data, 10)

tail(stock_data[, c("Date", "Close", "SMA_5", "EMA_5")], 10)
tail(
  stock_data[, c("Date", "Close", "MACD", "Signal", "Histogram")],
  10
)
# Calculate standard deviation of Tesla closing prices

tesla_stdev <- stdev(closing_prices)

# Print the result
print("===== TESLA STANDARD DEVIATION =====")
print(tesla_stdev)
# Linear regression on Tesla closing prices

linreg_result <- linreg(
  regressionSource = closing_prices,
  regressionLength = 20,
  regressionOffset = 0
)


tail(
  stock_data[, c("Date", "Close", "RSI_14")],
  10
)

tail(
  stock_data[, c("Date", "Close", "StochRSI_K", "StochRSI_D")],
  10
)
# Tesla SMA and EMA crossover

crossover_signals <- crossover(
  stock_data$EMA_5,
  stock_data$SMA_5
)

stock_data$Crossover <- crossover_signals

print("===== TESLA CROSSOVER =====")

tail(
  stock_data[, c("Date", "Close", "SMA_5", "EMA_5", "Crossover")],
  10
)
# Tesla SMA and EMA crossunder

crossunder_signals <- crossunder(
  stock_data$EMA_5,
  stock_data$SMA_5
)

stock_data$Crossunder <- crossunder_signals

print("===== TESLA CROSSUNDER =====")

tail(
  stock_data[, c("Date", "Close", "SMA_5", "EMA_5", "Crossunder")],
  10
)

# Tesla SMA and EMA crossunder

crossunder_signals <- rep("False", nrow(stock_data))

crossunder_signals[valid_rows] <- crossunder(
  stock_data$EMA_5[valid_rows],
  stock_data$SMA_5[valid_rows]
)

stock_data$Crossunder <- crossunder_signals

print("===== TESLA CROSSUNDER =====")

tail(
  stock_data[, c("Date", "Close", "SMA_5", "EMA_5", "Crossunder")],
  10
)


table(stock_data$Trading_Signal)


nrow(filtered_data)

nrow(overbought_data)

str(final_analysis)