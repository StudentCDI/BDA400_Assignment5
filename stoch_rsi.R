stoch_rsi <- function(rsi_values, period) {
  
  if(length(rsi_values) < period){
    stop("Data length should be greater than or equal to the period")
  }
  
  
  stoch_values <- c()
  
  
  for(i in period:length(rsi_values)){
    
    current_window <- rsi_values[(i-period+1):i]
    
    
    lowest_rsi <- min(current_window)
    
    highest_rsi <- max(current_window)
    
    
    if(highest_rsi - lowest_rsi == 0){
      
      stoch_values[i-period+1] <- 0
      
    } else {
      
      stoch_values[i-period+1] <- 
        (rsi_values[i] - lowest_rsi) /
        (highest_rsi - lowest_rsi)
      
    }
    
  }
  
  
  return(stoch_values)
}