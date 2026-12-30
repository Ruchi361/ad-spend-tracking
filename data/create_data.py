# Creates ad_spend.csv: made-up daily ad data for 90 days
import numpy as np
import pandas as pd
from pathlib import Path

rng = np.random.default_rng(23)
products = ["Rolled Oats", "Peanut Butter", "Green Tea", "Trail Mix", "Protein Bar", "Sesame Oil", "Pasta", "Filter Coffee"]
days = pd.date_range("2025-04-01", "2025-06-29")
rows = []
for channel, scale in {"Marketplace A": 1.0, "Marketplace B": 0.6, "Quick Commerce A": 0.8}.items():
    for product in products:
        base = rng.uniform(900, 4000) * scale
        roas = rng.uniform(1.6, 5.5)
        cpc = rng.uniform(6, 16)
        spend = base * rng.normal(1, 0.06, len(days))
        in_stock = np.ones(len(days), int)
        for start in rng.choice(np.arange(10, 85), 2, replace=False):   # sudden spend jumps
            spend[start:start + 3] *= rng.uniform(1.6, 2.6)
        if rng.random() < 0.35:                                         # ads left running with no stock
            s = rng.integers(20, 75)
            in_stock[s:s + rng.integers(5, 11)] = 0
        for i, day in enumerate(days):
            extra = max(spend[i] / base - 1.25, 0) * base               # extra spend brings fewer sales
            sales = ((spend[i] - extra) * roas + extra * roas * 0.3) * rng.normal(1, 0.10) * in_stock[i]
            rows.append((day.date(), channel, product, round(spend[i]), int(spend[i] / cpc), round(sales), in_stock[i]))
cols = ["date", "channel", "product", "spend", "clicks", "ad_sales", "in_stock"]
pd.DataFrame(rows, columns=cols).to_csv(Path(__file__).parent / "ad_spend.csv", index=False)
