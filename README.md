# Tesla Volatility Analysis

Can Tesla's volatility be forecast better than a simple guess?

I'm building this project step by step, writing the code myself,
using methods from my M.S. Quantitative Economics courses at SFSU.

## Progress
- [x] 01_download.py: download daily TSLA prices since 2010 (Python, yfinance)
- [x] 02_load_sqlite.R: check the data and store it in SQLite (R, SQL)
- [x] 03_returns.R: daily log returns with a SQL query (yearly volatility ≈ 57%)
- [ ] Stationarity tests and volatility clustering (ADF, KPSS, Ljung-Box)
- [ ] GARCH model vs. naive benchmarks
- [ ] Forecast evaluation (RMSFE, QLIKE, Diebold-Mariano)

## Tools
Python, R, SQL (SQLite), VS Code, Git
