library(DBI)
library(RSQLite)

# 1. Returns
con <- dbConnect(SQLite(), "data/tsla.sqlite")
initExtension(con, "math")
returns <- dbGetQuery(con, "
  SELECT date,
         log(adj_close / LAG(adj_close) OVER (ORDER BY date)) AS log_return
  FROM prices
  ORDER BY date
")
dbDisconnect(con)
returns <- returns[!is.na(returns$log_return), ]
returns$date <- as.Date(returns$date)

# 2. Squared returns = size of the move, direction removed
returns$sq_return <- returns$log_return^2

# 3. Charts saved to a figures folder
dir.create("figures", showWarnings = FALSE)

png("figures/returns.png", width = 900, height = 400)
plot(returns$date, returns$log_return, type = "l",
     main = "TSLA daily returns", xlab = "", ylab = "Log return")
dev.off()

png("figures/squared_returns.png", width = 900, height = 400)
plot(returns$date, returns$sq_return, type = "l",
     main = "TSLA squared returns (size of moves)", xlab = "", ylab = "Squared return")
dev.off()

# 4. Ljung-Box test: is there a pattern?
print(Box.test(returns$log_return, lag = 10, type = "Ljung-Box"))
print(Box.test(returns$sq_return,  lag = 10, type = "Ljung-Box"))