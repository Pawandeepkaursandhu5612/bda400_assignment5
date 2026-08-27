source("rsi.R")
# Stochastic RSI

stoch_rsi <- function(data, period, k_period, d_period) {
  
  # Calculate RSI
  rsi_values <- rsi(data, period)
  
  # Initialize StochRSI values
  stoch_values <- rep(NA, length(rsi_values))
  
  # Calculate StochRSI
  for (i in (period + 1):length(rsi_values)) {
    
    start_index <- max(period + 1, i - period + 1)
    
    rsi_window <- rsi_values[start_index:i]
    
    if (all(is.na(rsi_window))) {
      stoch_values[i] <- NA
    } else {
      min_rsi <- min(rsi_window, na.rm = TRUE)
      max_rsi <- max(rsi_window, na.rm = TRUE)
      
      if (max_rsi == min_rsi) {
        stoch_values[i] <- 0
      } else {
        stoch_values[i] <-
          (rsi_values[i] - min_rsi) /
          (max_rsi - min_rsi)
      }
    }
  }
  
  # Calculate %K
  k_line <- rep(NA, length(stoch_values))
  
  for (i in k_period:length(stoch_values)) {
    
    window <- stoch_values[(i - k_period + 1):i]
    
    if (!all(is.na(window))) {
      k_line[i] <- sum(window, na.rm = TRUE) /
        sum(!is.na(window))
    }
  }
  
  # Calculate %D
  d_line <- rep(NA, length(k_line))
  
  for (i in d_period:length(k_line)) {
    
    window <- k_line[(i - d_period + 1):i]
    
    if (!all(is.na(window))) {
      d_line[i] <- sum(window, na.rm = TRUE) /
        sum(!is.na(window))
    }
  }
  
  # Return %K and %D
  result <- list(
    k_line = k_line,
    d_line = d_line
  )
  
  return(result)
}
# Test the Stochastic RSI function

data <- c(
  45, 50, 48, 55, 52,
  49, 58, 60, 65, 62,
  68, 70, 67, 72, 75,
  73, 78, 80, 76, 82
)

stoch_result <- stoch_rsi(
  data,
  period = 5,
  k_period = 3,
  d_period = 3
)

print(stoch_result)