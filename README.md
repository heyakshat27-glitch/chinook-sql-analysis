# chinook-sql-analysis
# Chinook Music Store: SQL Business Analysis

## Business Problem
Chinook is a digital music store. Management wants to understand where revenue comes from, who the best customers are, which genres sell, how revenue changes over time, and how sales reps perform. This project answers those questions using SQL.

## Dataset
- **Source:** Chinook sample database (SQLite version)
- **Tables used:** Customer, Invoice, InvoiceLine, Track, Genre, Employee
- **Scope:** 24 countries, 24 genres, 60 months of data (2021 to 2025)

## Tools
- SQLite
- DB Browser for SQLite

## SQL Skills Demonstrated
Aggregation (`SUM`, `COUNT`, `GROUP BY`), subqueries, multi-table JOINs, self-join, CTEs, window functions (`LAG`), date functions (`strftime`).

## Business Questions Answered
| # | Question | File |
|---|----------|------|
| 1 | Which countries generate the most revenue, and how concentrated is it? | sql/01b_revenue_concentration.sql |
| 2 | Who are the top 10 customers by spend? | sql/02_top_customers.sql |
| 3 | Which genres sell the best? | sql/03_genre_sales.sql |
| 4 | How does revenue change month over month? | sql/04_monthly_growth.sql |
| 5 | How does revenue change year over year? | sql/04b_yearly_revenue.sql |
| 6 | Which sales rep generates the most revenue? | sql/05_sales_rep_performance.sql |
| 7 | Who reports to whom? | sql/05b_org_structure.sql |

## Key Findings

1. The USA is the top market (22.5% of revenue), followed by Canada (13.1%). Together they account for 35.6% of revenue, but sales are spread across 24 countries.
   **Implication:** The business is not overly dependent on any single market, so one country underperforming would not seriously hurt total revenue.

2. The top customer, Helena Holý (Czech Republic), spent 49.62, about 2% of total revenue. The top 10 customers spent between 42.62 and 49.62, so there is no small group of "whale" customers.
   **Implication:** Retention efforts should target the whole customer base rather than a few VIP accounts.

3. Rock is the top genre at 35.5% of revenue, and Rock, Latin and Metal together account for 63.1%. The remaining 21 genres share just 36.9%.
   **Implication:** The catalog depends heavily on three genres, so those should stay well stocked, and promotions could be tested on weaker genres.

4. Monthly revenue is volatile (23.76 to 52.62), but yearly revenue stayed within a 7% band (449.46 to 481.45) from 2021 to 2025, with 2025 essentially level with 2021.
   **Implication:** The business is stable but not growing, so growth will have to come from new sources such as new markets or underperforming genres.

5. Jane Peacock leads in total revenue (833.04) because she supports the most customers (21). Per customer, the three reps are within 3.2% of each other (38.77 to 40.01).
   **Implication:** Differences in rep revenue come mostly from how many customers each rep is assigned, not from how well each rep performs.

## Recommendations
1. **Test promotions on weaker genres.** Rock, Latin and Metal drive 63.1% of revenue, so try small promotions on lower-selling genres to broaden it.
2. **Keep the top three genres well stocked.** They carry most of the revenue, so gaps there would hurt the most.
3. **Explore growth in new markets.** Revenue was flat from 2021 to 2025, so look beyond the USA and Canada for new sources.
4. **Run retention offers for all customers.** No customer is more than about 2% of revenue, so loyalty discounts should not target only a few VIPs.
5. **Compare months year over year.** Monthly revenue swings widely, so compare each month with the same month last year instead of the month before.
6. **Balance customer assignments across reps.** Total revenue differs mainly because of customer counts, so assign customers evenly before judging rep performance or setting targets.

## Limitations
- Only 3 sales reps and about 59 customers, so conclusions about individual reps are not strong.
- Rock may lead partly because the store stocks more Rock tracks. Revenue per track by genre would test this.
- These recommendations are suggestions to test, not guaranteed fixes.

## Screenshots
Top 10 countries by revenue (24 in total):

![Revenue by country](results/01_revenue_by_country.png)

Revenue by genre (top 10 of 24):

![Genre sales](results/03_genre_sales.png)

Yearly revenue, 2021 to 2025:

![Yearly revenue](results/04b_yearly_revenue.png)

## Repo Structure
```
chinook-sql-analysis/
├── README.md
├── sql/        # one .sql file per business question
└── results/    # screenshots of query results
```

## How to Run
1. Download the Chinook SQLite database
2. Open it in DB Browser for SQLite
3. Run the queries in the `sql/` folder
