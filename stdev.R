# Standard Deviation

stdev <- function(data) {
  
  # Calculate the mean
  mean_value <- sum(data) / length(data)
  
  # Calculate differences from the mean
  differences <- data - mean_value
  
  # Square the differences
  squared_differences <- differences^2
  
  # Calculate variance
  variance <- sum(squared_differences) / length(data)
  
  # Calculate standard deviation
  standard_deviation <- sqrt(variance)
  
  return(standard_deviation)
}
# Test the Standard Deviation function

data <- c(10, 12, 15, 20, 18, 22, 25, 24, 21)

stdev_result <- stdev(data)

print(stdev_result)