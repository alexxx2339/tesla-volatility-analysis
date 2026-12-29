import yfinance as yf
tsla = yf.download ("TSLA" , start="2010-06-29", auto_adjust=False)

print(tsla.head())
print(tsla.tail())
print("Rows:", len(tsla))

import os

tsla.columns = tsla.columns.get_level_values(0)
tsla = tsla.reset_index()

tsla.columns = [c.lower().replace(" ", "_") for c in tsla.columns]



os.makedirs("data", exist_ok=True)
tsla.to_csv("data/tsla_daily.csv", index=False)

print(tsla.head())

print("Saved data/tsla_daily.csv")