# Tesla Volatility Analysis

Can Tesla's volatility be forecast better than a simple guess?
And what does that volatility cost a risk-averse investor?

I'm building this project step by step, writing the code myself,
using methods from my M.S. Quantitative Economics courses at SFSU.

## Progress
- [x] 01_download.py: download daily TSLA prices since 2010 (Python, yfinance)
- [x] 02_load_sqlite.R: check the data and store it in SQLite (R, SQL)
- [x] 03_returns.R: daily log returns with a SQL query (yearly volatility ≈ 57%)
- [x] 04_risk_premium.R: expected utility and the risk premium (ECON 701)
- [ ] 05_tests.R: stationarity and volatility clustering (ADF, KPSS, Ljung-Box)
- [ ] 06_garch.R: GARCH vs. simple benchmarks
- [ ] 07_ml_models.py: ridge, lasso and random forest (ECON 818, scikit-learn)
- [ ] 08_ridge_by_hand.R: ridge regression with matrix algebra (ECON 715)
- [ ] 09_scoring.R: forecast evaluation (RMSE, QLIKE, Diebold-Mariano)

## Results so far
**Risk premium (ECON 701, expected utility).** Treating $1,000 held in Tesla
for one month as a lottery, with square-root utility:

| Measure | Value |
|---|---|
| Expected value (EV) | $1,044.32 |
| Certainty equivalent (CE) | $1,036.69 |
| Risk premium (RP = EV − CE) | $7.63 |

A risk-averse investor would give up about $7.63 a month on $1,000
to avoid Tesla's volatility. Higher volatility means a larger risk premium,
which is why forecasting volatility matters.

## Tools
Python, R, SQL (SQLite), VS Code, Git