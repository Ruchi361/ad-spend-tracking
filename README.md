# Ad Spend Tracking

90 days of ad spend for 8 products on 3 sales channels. I wanted to answer one question: **where are we spending money without getting sales?**

## What I found

**1. The channel does not matter much, the product does.** ROAS is 3.2 to 3.4 on every channel, but it goes from 2.2 to 4.2 by product. Filter Coffee, Trail Mix and Sesame Oil are the lowest and use 36% of the budget.

![ROAS by product](images/product_roas.png)

**2. Sudden jumps in spend do not pay back.** There were 124 days when spend was more than 30% above the last 7 days. The extra money returned only 1.71 for every rupee, against 3.11 in the week before.

![Example of a spend jump](images/spend_jump_example.png)

**3. Ads kept running when the product was out of stock.** This happened 9 times and cost Rs 1.89 lakh, or 3.9% of all spend.

## What I would do

1. Pause ads automatically when stock is zero
2. Send an alert when spend is 30% above the 7-day average
3. Review the budget of the three low ROAS products

## Why a 7-day average and not the previous day

If yesterday was a low day, a normal day looks like a jump. Comparing with 7 days avoids these false alerts. The query uses `ROWS BETWEEN 7 PRECEDING AND 1 PRECEDING`, so the current day is not part of its own average.

## Files

- `ad_spend_analysis.ipynb`
- `sql/ad_spend.sql`
- `data/ad_spend.csv` and the script that creates it

The data is made up. ROAS here only counts sales that the ad platform reports, not organic sales.

Columns, rules and assumptions are in [DOCUMENTATION.md](DOCUMENTATION.md).
