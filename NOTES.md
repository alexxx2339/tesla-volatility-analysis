# My Project Notes

## Step 1: Download data (01_download.py, Python)
- Downloaded daily TSLA prices since 2010-06-29 with yfinance: 4,150 days.
- Used adjusted close because Tesla split its stock in 2020 and 2022.
- Errors I fixed: "2010=06-29" typo; empty string in replace(); exist_ok=True.

## Step 2: Database (02_load_sqlite.R, R + SQL)
- Checked: no missing values, no duplicate dates, high >= low, prices > 0.
- Saved to data/tsla.sqlite, table "prices".
- Lesson: connect before a query, disconnect at the end; use print() with the run button.

## Step 3: Returns (03_returns.R)
- Log return = log(today / yesterday), computed in SQL with LAG().
- 4,149 returns. Worst day about -24%, best about +22%.
- Yearly volatility = sd x sqrt(252) = 57% (about 3x the S&P 500).
- How I'd explain it: Prices are not stationary: they keep moving to new levels with no stable average. But returns are stationary: they move around zero in a similar range over time, which is what forecasting models need. So I model returns, not prices.
## Step 4: Risk premium (04_risk_premium.R, ECON 701 Ch. 5)
- Treated $1,000 in Tesla for one month as a lottery (Prof. Hu's slides 19-50).
- EV = $1,044.32 (average outcome)
- CE = $1,036.69, certainty equivalent: the sure amount that feels as good as the risk. u(CE) = EU.
- RP = EV - CE = $7.63, risk premium: what a risk-averse investor gives up to avoid the risk (like an insurance premium).
- AP = 0.0005 > 0, so risk averse. Also u(EV) = 32.316 > EU = 32.198.
- Riskier stock -> bigger RP. That's why forecasting volatility matters.
- How I'd explain it: The investor is risk averse, so they prefer a guaranteed amount instead of holding Tesla, even though Tesla's average outcome is higher. The $7.63 gap is the risk premium. It's like the price of insurance against Tesla's volatility.


## Step 5: Volatility clustering (05_clustering.R, Time Series)
- Squared returns measure the size of each move (direction removed).
- Ljung-Box on returns: p = 0.91, no pattern.
- Ljung-Box on squared returns: p < 2.2e-16, very strong pattern.
- Reminder: a tiny p-value means strong evidence of a pattern.
- How I'd explain it: The Ljung-Box test found no pattern in returns, so I can't predict direction. But it found a strong pattern in squared returns, meaning big moves tend to follow big moves. That's volatility clustering, and it's why volatility can be forecasted.

## Terms
- EV: expected value, the probability-weighted average outcome
- Var: variance, how spread out outcomes are
- EU: expected utility
- CE: certainty equivalent
- RP: risk premium
- AP: Arrow-Pratt coefficient, measures risk aversion