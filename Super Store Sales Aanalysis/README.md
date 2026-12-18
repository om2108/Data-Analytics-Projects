# Retail Sales & Profitability Intelligence

End-to-end analysis of 9,994 retail order lines (Superstore dataset): Python for cleaning and exploration, Azure SQL Database for storage, and a 3-page Power BI dashboard for reporting.

**Pipeline:** CSV → Python (Pandas) → Azure SQL Database → Power BI

## Business questions
1. Which regions, categories and products drive sales and profit?
2. Which products and sub-categories lose money?
3. How do discounts affect profitability?

## Key findings
- **Overall:** 2.30M in sales, 286.4K in profit, 12.47% profit margin, 5,009 orders.
- **Regions:** West and East lead on sales and profit. Central has the weakest profit relative to its sales.
- **Products:** Tables (about -17.7K) and Bookcases (about -3.5K) lose money despite high sales. Copiers earn the most profit.
- **Discounts:** profit turns negative once discounts pass 20%.

| Discount band | Profit | Profit margin |
|---|---|---|
| 0% | +320,988 | 29.5% |
| 1-20% | +100,786 | 11.9% |
| 21-40% | -35,818 | -15.3% |
| Above 40% | -99,559 | -77.4% |

## Dashboard
| Overview | Profitability | Discount Impact |
|---|---|---|
| ![Overview](screenshots/overview.png) | ![Profitability](screenshots/profitability.png) | ![Discount Impact](screenshots/discount_impact.png) |

PDF export: [Retail_Sales_Dashboard.pdf](Retail_Sales_Dashboard.pdf)

## Tools
Python (Pandas, NumPy, Matplotlib, Seaborn), SQL (Azure SQL Database / T-SQL), Power BI (DAX measures, conditional formatting, custom theme)

## Repository contents
| File | Purpose |
|---|---|
| `Retail-Sales-Profitability-Intelligence.ipynb` | Data cleaning, EDA and KPI analysis |
| `retail_analysis.sql` | MySQL table definition |
| `azure_setup.sql` | T-SQL table definition for Azure SQL Database |
| `Retail_Sales_Dashboard.pbix` | Power BI dashboard (data is embedded, so it opens without Azure) |
| `Retail_Sales_Dashboard.pdf` | PDF export of the dashboard |
| `retail_theme.json` | Power BI theme |
| `Sample - Superstore.csv` | Source data |

## How to reproduce
1. Create an Azure SQL Database (serverless, General Purpose) and run `azure_setup.sql`.
2. In the notebook, load the CSV with `encoding="cp1252"` and convert the date columns with `format="%m/%d/%Y"`.
3. Load the data with `DataFrame.to_sql` through SQLAlchemy and `pyodbc` (ODBC Driver 18). Enter the password at runtime; do not save it in the code.
4. Connect Power BI Desktop to the database in Import mode, then add the measures below.

```
Total Sales = SUM(superstore[Sales])
Total Profit = SUM(superstore[Profit])
Profit Margin = DIVIDE([Total Profit], [Total Sales])
Total Orders = DISTINCTCOUNT(superstore[Order ID])
```

## Author
Omkar Pawar, aspiring Data Analyst | [LinkedIn](https://www.linkedin.com/in/omkar-pawar-94559a311)
