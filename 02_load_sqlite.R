library(DBI)
library(RSQLite)

prices <- read.csv("data/tsla_daily.csv")

head(prices)
nrow(prices)


# check data 
stopifnot(
  !anyNA(prices),
  !anyDuplicated(prices$date),
  all(prices$high >= prices$low),
  all(prices$low > 0)
)
print("Data checks passed")


# Sace to SQLite database

con <- dbConnect(SQLite(), "data/tsla.sqlite")
dbWriteTable(con, "prices", prices, overwrite = TRUE)

# Check SQL

print(dbGetQuery(con, "SELECT COUNT(*) AS days, MIN(date) AS first_day, MAX(date) AS last_day FROM prices"))

dbDisconnect(con)
