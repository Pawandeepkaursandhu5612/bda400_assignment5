# Relative Strength Index (RSI)

rsi <- function(data, period) {
  
  # Calculate differences between consecutive data points
  diff_values <- diff(data)
  
  # Initialize gains and losses
  gains <- numeric(length(diff_values))
  losses <- numeric(length(diff_values))
  
  # Separate gains and losses
  for (i in 1:length(diff_values)) {
    if (diff_values[i] > 0) {
      gains[i] <- diff_values[i]
      losses[i] <- 0
    } else {
      gains[i] <- 0
      losses[i] <- abs(diff_values[i])
    }
  }
  
  # Check that enough data exists
  if (length(diff_values) < period) {
    stop("Data length should be greater than the RSI period")
  }
  
  # Initial average gain and loss
  avg_gain <- sum(gains[1:period]) / period
  avg_loss <- sum(losses[1:period]) / period
  
  # Create RSI vector
  rsi_values <- rep(NA, length(data))
  
  # Calculate RSI using Wilder's smoothing
  for (i in (period + 1):length(data)) {
    
    avg_gain <- ((avg_gain * (period - 1)) +
                   gains[i - 1]) / period
    
    avg_loss <- ((avg_loss * (period - 1)) +
                   losses[i - 1]) / period
    
    if (avg_loss == 0) {
      rsi_values[i] <- 100
    } else {
      rs <- avg_gain / avg_loss
      rsi_values[i] <- 100 - (100 / (1 + rs))
    }
  }
  
  return(rsi_values)
}
# Test the RSI function

data <- c(45, 50, 48, 55, 52, 49, 58, 60, 65, 62)

rsi_result <- rsi(data, period = 5)

print(rsi_result)