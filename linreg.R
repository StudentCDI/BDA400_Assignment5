linreg <- function(data) {
  
  n <- length(data)
  
  x <- 1:n
  
  x_mean <- sum(x) / n
  
  y_mean <- sum(data) / n
  
  
  numerator <- sum((x - x_mean) * (data - y_mean))
  
  denominator <- sum((x - x_mean)^2)
  
  
  slope <- numerator / denominator
  
  
  intercept <- y_mean - slope * x_mean
  
  
  predicted <- c()
  
  
  for(i in 1:n){
    
    predicted[i] <- intercept + slope * x[i]
    
  }
  
  
  result <- list(
    slope = slope,
    intercept = intercept,
    predicted = predicted
  )
  
  
  return(result)
}