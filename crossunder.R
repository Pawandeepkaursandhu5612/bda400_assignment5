# Crossunder Function

crossunder <- function(arr1, arr2) {
  
  # Check if both arrays have the same length
  if (length(arr1) != length(arr2)) {
    stop("Both arrays should have the same length")
  }
  
  # Initialize crossunder signals
  crossunder_signals <- rep("False", length(arr1))
  
  # First value
  crossunder_signals[1] <- "None"
  
  # Check for crossunder signals
  if (length(arr1) >= 2) {
    for (i in 2:length(arr1)) {
      
      if (arr1[i] < arr2[i] &&
          arr1[i - 1] >= arr2[i - 1]) {
        
        crossunder_signals[i] <- "True"
        
      } else {
        
        crossunder_signals[i] <- "False"
      }
    }
  }
  
  return(crossunder_signals)
}
# Test the Crossunder function

arr1 <- c(10, 12, 15, 20, 18, 22, 25, 24, 21)

arr2 <- c(18, 20, 22, 18, 15, 12, 10, 11, 13)

crossunder_signals <- crossunder(arr1, arr2)

print(crossunder_signals)
         