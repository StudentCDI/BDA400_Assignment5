crossunder <- function(series1, series2) {
  
  if(length(series1) != length(series2)){
    stop("Both series should have the same length")
  }
  
  
  result <- c()
  
  
  for(i in 2:length(series1)){
    
    if(series1[i-1] >= series2[i-1] && series1[i] < series2[i]){
      
      result[i] <- TRUE
      
    } else {
      
      result[i] <- FALSE
      
    }
    
  }
  
  
  result[1] <- FALSE
  
  
  return(result)
}