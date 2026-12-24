# Global Superstore: Which Discounts Are Costing Us Profit?

**An end-to-end data analytics project: Python → PostgreSQL → SQL → Power BI**

![Overview dashboard](screenshots/page1_overview.png)
![Where we lose money](screenshots/page2_where_we_lose_money.png)

---

## The Business Problem

A retailer growing fast (sales almost doubled in four years) is still giving away profit. About **1 in 4 orders loses money**, even though the overall margin looks healthy at 11.6%.

**The question:** which discounts turn profitable orders into losses, and what discount limit should the business set?

## The Short Answer

> **Cap discounts at 20%.** Above that level, every category loses money. Orders with a discount above 20% lost **$815K, which is 55% of the company's total profit**. Capping them is worth an extra **+55% to +70% in profit**.

---

## Key Findings

| Finding | Number |
|---|---|
| Total sales (2011 to 2014) | $12.64M |
| Total profit | $1.47M |
| Overall profit margin | 11.61% |
| Orders that lose money | 12,544 (24.46%) |
| Heavy-discount orders (discount above 20%) | 11,328 (22% of all orders) |
| Total loss from heavy-discount orders | -$814.7K |

**1. Profit per order falls as the discount rises, and flips negative past 20%.**

| Discount level | Orders | Avg profit per order |
|---|---|---|
| 0% | 29,009 | +$61.04 |
| 1 to 20% | 10,953 | +$46.69 |
| 21 to 40% | 4,367 | **-$42.88** |
| Above 40% | 6,961 | **-$90.13** |

**2. The break-even point is around 20 to 25%.** At exactly 20% the average order still earns +$23.55. At 27% it is already negative (-$4.32), and at 30% it loses -$57.90 per order.

**3. It is not one bad category.** Every category flips from profit to loss in the same discount band, so this is a discounting problem, not a product problem.

| Category | Avg profit (up to 20% off) | Avg profit (above 20% off) |
|---|---|---|
| Furniture | +$86.21 | -$111.84 |
| Office Supplies | +$30.38 | -$37.26 |
| Technology | +$114.36 | -$123.16 |

**4. Five sub-categories cause over half of the heavy-discount losses:** Tables (-$132.5K), Bookcases (-$90.4K), Phones (-$87.1K), Machines (-$72.7K) and Chairs (-$72.4K), together about -$455K.

**5. It is global.** Heavy discounts lose money in every market that uses them, with the biggest losses in EU (-$164.7K), APAC (-$157.1K) and LATAM (-$145.9K). Canada had no orders above 20% discount.

**6. What capping would be worth (what-if simulation).**

| Scenario | Assumption | Profit gain |
|---|---|---|
| Worst case | Every heavy-discount order is lost | +$815K (+55%) |
| Best case | Every heavy-discount customer still buys at 20% off | +$1.03M (+70%) |

---

## Recommendations

1. **Set a 20% hard cap on discounts**, with manager approval needed above it.
2. **Start with the five worst sub-categories** (Tables, Bookcases, Phones, Machines, Chairs), where heavy discounts hurt the most.
3. **Review discount policy in EU, APAC and LATAM first**, since those markets lose the most.
4. **Track average profit per order by discount band** every month, so loss-making discounting is caught early.

---

## Tools and Pipeline

| Step | Tool | What I did |
|---|---|---|
| 1. Clean | Python (pandas) | Checked duplicates and nulls, standardized column names, converted dates, added year, month and loss-flag columns |
| 2. Load | SQLAlchemy + PostgreSQL | Loaded the cleaned data into a local PostgreSQL database |
| 3. Analyze | SQL | Answered 9 business questions (discount bands, break-even point, category and market breakdowns, what-if simulation) |
| 4. Visualize | Power BI | Built a 2-page interactive dashboard with slicers, DAX measures and conditional colors |

**Dataset:** Global Superstore, 51,290 order lines, January 2011 to December 2014, 3 categories, 17 sub-categories, 7 markets.

### SQL techniques used
`GROUP BY`, `CASE WHEN` (discount bands), `WHERE` filters, aggregate functions, type casting for rounding, and a row-level what-if calculation that rebuilds original price from sales and discount.

### Power BI techniques used
DAX measures (`CALCULATE`, `SUMX`, `DIVIDE`), custom columns, conditional formatting driven by a measure, Top N filtering, matrix heatmap, synced slicers, page navigation and a custom theme.

---

## The 9 SQL Questions

The full queries are in [`sql/superstore_analysis.sql`](sql/superstore_analysis.sql).

1. Sales, profit and margin by year
2. Profit by sub-category
3. Average profit by discount band
4. Average profit at every exact discount value (finds the break-even)
5. Up to 20% vs above 20% discount, by category
6. Heavy-discount losses by sub-category
7. Heavy-discount losses by market
8. What-if: total profit if discounts were capped at 20%
9. Average profit by category and discount band

---

## Dashboard

**Page 1: Overview.** KPI cards, sales and profit by year, profit by category, month and market, with slicers for year, category and market.

**Page 2: Where We Lose Money.** The discount-band chart (green to red), a category-by-band heatmap, the worst sub-categories, losses by market, the capped-profit scenarios and the recommendation.

---

## Limitations

- **The what-if is an estimate.** It assumes customers would still buy at a lower discount. The worst and best cases are shown so the real answer sits somewhere in the range.
- **Correlation is not proof of cause.** I checked that the pattern holds in every category, but the data has no information on why each discount was given.
- **Historical data.** The results describe 2011 to 2014 and may not match current pricing.
- Customer demand was not modeled, so the number of orders lost at lower discounts is unknown.

---

## Repository Structure

```
├── data/
│   └── global_superstore_clean.csv
├── notebooks/
│   └── data_cleaning.ipynb
├── sql/
│   └── superstore_analysis.sql
├── powerbi/
│   └── superstore_dashboard.pbix
├── screenshots/
│   ├── page1_overview.png
│   └── page2_where_we_lose_money.png
└── README.md
```

## How to Reproduce

1. Run `notebooks/data_cleaning.ipynb` to clean the raw file and create `global_superstore_clean.csv`.
2. Load the cleaned data into PostgreSQL (the notebook includes the SQLAlchemy loading step, add your own database credentials).
3. Run the queries in `sql/superstore_analysis.sql`.
4. Open `powerbi/superstore_dashboard.pbix` in Power BI Desktop (the data is embedded, so no database connection is needed).

---

## About Me

**Vishakha Saraf**, B.Tech student in Electronics and Telecommunication, aspiring data analyst.
GitHub: [21Vishakha](https://github.com/21Vishakha) · LinkedIn: *(add your link)*
