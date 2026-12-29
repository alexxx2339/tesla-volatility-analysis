library(DBI)
library(RSQLite)

# 1. Daily log returns (same query as 03_returns.R)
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


r  <- returns$log_return
cs <- cumsum(r)
n  <- length(r)
r21 <- cs[21:n] - c(0, cs[1:(n - 21)])

# 3. The lottery: $1,000 held for one month
I0 <- 1000
I  <- I0 * exp(r21)        # possible outcomes x_i
p  <- 1 / length(I)        # equal probability p_i

# 4. Prof. Hu's Chapter 5 formulas
EV  <- sum(p * I)
Var <- sum(p * (I - EV)^2)
EU  <- sum(p * sqrt(I))    # u(I) = sqrt(I)
CE  <- EU^2                # u(CE) = EU  ->  sqrt(CE) = EU
RP  <- EV - CE
AP  <- 1 / (2 * I0)        # Arrow-Pratt for sqrt utility

print(c(EV = EV, Var = Var, EU = EU, CE = CE, RP = RP, AP = AP))