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

## Step 4: Risk premium (04_risk_premium.R, ECON 701 Ch. 5)
- Treated $1,000 in Tesla for one month as a lottery (Prof. Hu's slides 19-50).
- EV = $1,044.32 (average outcome)
- CE = $1,036.69, certainty equivalent: the sure amount that feels as good as the risk. u(CE) = EU.
- RP = EV - CE = $7.63, risk premium: what a risk-averse investor gives up to avoid the risk (like an insurance premium).
- AP = 0.0005 > 0, so risk averse. Also u(EV) = 32.316 > EU = 32.198.
- Riskier stock -> bigger RP. That's why forecasting volatility matters.

## Terms
- EV: expected value, the probability-weighted average outcome
- Var: variance, how spread out outcomes are
- EU: expected utility
- CE: certainty equivalent
- RP: risk premium
- AP: Arrow-Pratt coefficient, measures risk aversion