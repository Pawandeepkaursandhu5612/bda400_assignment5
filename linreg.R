# Linear Regression

linreg <- function(regressionSource, regressionLength, regressionOffset) {
  
  # Calculate the total number of elements
  n <- length(regressionSource)
  
  # Check if regressionLength is greater than the number of elements
  if (regressionLength > n) {
    stop("regressionLength cannot be greater than the number of elements in regressionSource")
  }
  
  # Check if regressionOffset is greater than or equal to regressionLength
  if (regressionOffset >= regressionLength) {
    stop("regressionOffset must be less than regressionLength")
  }
  
  # Calculate the starting index
  start_index <- max(1, n - regressionLength + regressionOffset)
  
  # Calculate the ending index
  end_index <- min(n, n - regressionOffset)
  
  # Extract the relevant portion
  source_subset <- regressionSource[start_index:end_index]
  
  # Calculate index values
  index_values <- seq(1, length(source_subset))
  
  # Calculate means
  mean_index <- sum(index_values) / length(index_values)
  mean_source <- sum(source_subset) / length(source_subset)
  
  # Calculate numerator
  numerator <- sum(
    (index_values - mean_index) *
      (source_subset - mean_source)
  )
  
  # Calculate denominator
  denominator <- sum(
    (index_values - mean_index)^2
  )
  
  # Calculate slope
  slope <- numerator / denominator
  
  # Calculate intercept
  intercept <- mean_source - slope * mean_index
  
  # Calculate predicted values
  predicted_values <- slope * index_values + intercept
  
  # Return the result
  result <- list(
    slope = slope,
    intercept = intercept,
    predicted_values = predicted_values
  )
  
  return(result)
}
  # Test the Linear Regression function
  
  data <- c(10, 12, 15, 20, 18, 22, 25, 24, 21)
  
  linreg_result <- linreg(
    regressionSource = data,
    regressionLength = 5,
    regressionOffset = 0
  )
  
  print(linreg_result)
