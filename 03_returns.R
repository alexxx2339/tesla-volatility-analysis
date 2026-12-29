library(DBI)
library(RSQLite)

con <- dbConnect(SQLite(), "data/tsla.sqlite")
initExtension(con, "math")

returns <- dbGetQuery(con, "
  SELECT date,
         adj_close,
         log(adj_close / LAG(adj_close) OVER (ORDER BY date)) AS log_return
  FROM prices
  ORDER BY date
")

dbDisconnect(con)

returns <- returns[!is.na(returns$log_return), ]

head(returns)
nrow(returns)
summary(returns$log_return)
sd(returns$log_return) * sqrt(252)
