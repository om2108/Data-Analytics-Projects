# Job Portal Data Analysis

Exploratory analysis of 100,000 Indian tech job postings: which roles, cities, work modes, experience levels and skills show up, and what they pay. Cleaned and analysed in Python (Pandas), with an interactive Power BI dashboard on top.

**Live dashboard:** [Job Market Analysis (Power BI)](https://app.powerbi.com/view?r=eyJrIjoiMjc4YjkzZmItMTQzNy00NDYzLTg0ZTEtNDBlNTUyOGRkMWRkIiwidCI6IjZjZjhlMGZmLWQ5ZTctNGJhZS04OGU5LWI1ZTM0ZGE2ZmZjYiJ9)

## Business questions

1. Which job categories and cities have the most postings?
2. How are roles split by work mode (remote, hybrid, on-site) and experience level?
3. What do roles pay, by category?
4. Which skills are requested most often?

## Dataset

- `indian_tech_career_intelligence_2026.csv`: 100,000 postings, 33 columns (title, category, company, location, work mode, salary range in INR, experience level, extracted skills, posted date, applicant count and more).
- `job_market_sample_500.csv`: a random sample of 500 rows (`random_state=42`) for quick testing.
- Source: _add where you downloaded the dataset from._

> Note: postings are spread almost evenly across categories and cities (each category is about 16-17% of rows, and median maximum salary is about ₹12.5 lakh in every category). That pattern is typical of a generated dataset, so treat the findings as a demonstration of the method, not as real market trends.

## Approach

1. **Clean:** standardised column names, dropped duplicates (none found), parsed `posted_date` and `application_deadline` as dates, and converted salary, skill count, experience and applicant columns to numbers.
2. **Check quality:** missing values are low, except `probation_period` (about 33% blank).
3. **Analyse:** `value_counts` and `groupby` for demand by category, city, work mode and experience level; median salary by category (valid salary ranges only); skill frequency from `skills_extracted` (split, exploded and counted).
4. **Visualise:** Power BI dashboard built from the cleaned data.

## Key findings

- 100,000 postings analysed with no duplicate rows.
- Work mode: 40% remote, 40% hybrid, 20% on-site.
- Experience: 60% mid-senior level, 40% entry level (freshers).
- Python and Linux each appear in about one third of postings.
- Median maximum salary is about ₹12.5 lakh and varies very little between categories.

## Files

| File | Purpose |
| --- | --- |
| `Job Market Analysis.ipynb` | Cleaning and analysis notebook |
| `Job Market Analysis.pbix` | Power BI dashboard file |
| `indian_tech_career_intelligence_2026.csv` | Full dataset |
| `job_market_sample_500.csv` | 500-row sample |

## How to run

```bash
pip install pandas numpy jupyter
jupyter notebook "Job Market Analysis.ipynb"
```

Update the file path in the first cell to where the CSV is on your computer.

## Tools

Python, Pandas, NumPy, Jupyter, Power BI.

## Author

Omkar Pawar · [LinkedIn](https://linkedin.com/in/omkar-pawar-94559a311) · [GitHub](https://github.com/om2108)
