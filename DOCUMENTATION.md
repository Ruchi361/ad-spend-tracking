# Documentation

## Business problem

Ad budgets are spent every day on several channels. Without a daily check, a wrong bid or an out of stock product can waste money for days before anyone notices.

## Data

**ad_spend.csv** - one row per date, channel and product, 1 April to 29 June 2025

| Column | Meaning |
|---|---|
| spend | Ad spend in rupees |
| clicks | Ad clicks |
| ad_sales | Sales value that the ad platform reports |
| in_stock | 1 if the product was available, 0 if not |

## Calculations

- ROAS = ad sales ÷ spend. ROAS of 3 means Rs 3 of sales for each rupee spent
- Cost per click = spend ÷ clicks
- Jump day = spend is more than 30% above the average of the 7 days before
- Return on extra spend = extra sales ÷ extra spend, both compared with the 7 days before

Total ROAS is total sales ÷ total spend. The average of daily ROAS would give too much weight to small days.

## Choices

- **30% limit.** Normal days in this data move by about 6%, so 30% catches real jumps without many false alerts. Another account would need its own limit.
- **First 7 days** are skipped, because there is not enough history to compare.

## Assumptions

- When a jump lasts 3 days, the first days are inside the next day's average. So the later days look like smaller jumps than they are.
- A low ROAS product is not always bad. It can be a new product or bring new customers. This data cannot show that.
