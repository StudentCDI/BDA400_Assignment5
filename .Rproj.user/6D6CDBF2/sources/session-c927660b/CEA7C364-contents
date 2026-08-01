stdev <- function(data, period) {
  
  if(length(data) < period){
    stop("Data length should be greater than or equal to the period")
  }
  
  stdev_values <- c()
  
  for(i in 1:(length(data)-period+1)){
    
    current_window <- data[i:(i+period-1)]
    
    mean_value <- sum(current_window) / period
    
    variance <- sum((current_window - mean_value)^2) / period
    
    stdev_values[i] <- sqrt(variance)
    
  }
  
  return(stdev_values)
}