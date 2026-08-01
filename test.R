source("sma.R")


data <- c(10,12,15,20,18,22,25)

result <- sma(data,3)

print(result)
source("sma.R")
source("ema.R")


data <- c(10,12,15,20,18,22,25)


sma_result <- sma(data,3)

ema_result <- ema(data,3)


print("SMA Result:")
print(sma_result)


print("EMA Result:")
print(ema_result)

source("ema.R")
source("macd.R")


data <- c(100,105,110,115,120,125,130)


macd_result <- macd(
  data,
  short_period = 3,
  long_period = 5,
  signal_period = 2
)


print("MACD Line:")
print(macd_result$macd_line)


print("Signal Line:")
print(macd_result$signal_line)


print("Histogram:")
print(macd_result$histogram)

source("stdev.R")


data <- c(10,12,15,20,18,22,25)


result <- stdev(data,3)


print("STDEV Result:")
print(result)

source("linreg.R")


data <- c(10,12,15,20,18,22,25)


result <- linreg(data)


print("Slope:")
print(result$slope)


print("Intercept:")
print(result$intercept)


print("Predicted Values:")
print(result$predicted)

source("rsi.R")


data <- c(100,102,101,105,107,106,110,112,111,115)


result <- rsi(data,3)


print("RSI Result:")
print(result)

source("rsi.R")
source("stoch_rsi.R")


data <- c(100,102,101,105,107,106,110,112,111,115)


rsi_result <- rsi(data,3)


stoch_result <- stoch_rsi(rsi_result,3)


print("Stochastic RSI Result:")
print(stoch_result)

source("crossover.R")


series1 <- c(1,2,3,5,6)

series2 <- c(3,3,3,3,3)


result <- crossover(series1, series2)


print("Crossover Result:")
print(result)

source("crossunder.R")


series1 <- c(5,4,3,2,1)

series2 <- c(3,3,3,3,3)


result <- crossunder(series1, series2)


print("Crossunder Result:")
print(result)