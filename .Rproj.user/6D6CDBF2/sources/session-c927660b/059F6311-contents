rsi <- function(data, period) {
  
  if(length(data) <= period){
    stop("Data length should be greater than the period")
  }
  
  
  changes <- diff(data)
  
  
  gains <- ifelse(changes > 0, changes, 0)
  
  losses <- ifelse(changes < 0, abs(changes), 0)
  
  
  rsi_values <- c()
  
  
  for(i in period:length(gains)){
    
    avg_gain <- sum(gains[(i-period+1):i]) / period
    
    avg_loss <- sum(losses[(i-period+1):i]) / period
    
    
    if(avg_loss == 0){
      
      rsi_values[i-period+1] <- 100
      
    } else {
      
      rs <- avg_gain / avg_loss
      
      rsi_values[i-period+1] <- 100 - (100 / (1 + rs))
      
    }
    
  }
  
  
  return(rsi_values)
}