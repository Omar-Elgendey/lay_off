# Layoffs Data Analysis — SQL

A MySQL data-cleaning and exploratory analysis project built on a global layoffs dataset. The project takes raw company layoff announcements, builds clean staging tables, standardizes inconsistent values, and then uses SQL to explore layoffs by company, industry, country, year, and month.

## Dataset

The raw table, `layoffs`, contains one record per layoff announcement with the following columns:

| Column | Description |
|---|---|
| `company` | Company name. |
| `location` | Company location / city. |
| `industry` | Industry the company operates in. |
| `total_laid_off` | Number of employees laid off. |
| `percentage_laid_off` | Share of the company's workforce that was laid off. |
| `date` | Date of the announcement. |
| `stage` | Company funding stage (e.g., Series A, Post-IPO). |
| `country` | Country of the company. |
| `funds_raised_millions` | Total funds raised, in millions. |

The data covers layoffs announced between 2020 and 2023.

## Project files

| File | Purpose |
|---|---|
| `layoffs.sql` | Creates staging tables and performs the full cleaning workflow. |
| `layoffs_eda.sql` | Exploratory queries that summarize the cleaned data. |

## Data cleaning (`layoffs.sql`)

The script follows these steps:

1. **Create a staging table** — `layoffs_stagging` is created `LIKE layoffs` and populated with the raw rows, keeping the original table untouched.
2. **Detect duplicates** — a CTE with `ROW_NUMBER()` partitions rows by every column and flags duplicates (`row_num > 1`).
3. **Build a second staging table** — `layoffs_stagging2` adds the `row_num` column so duplicate flags are stored alongside the data.
4. **Standardize company names** — leading and trailing spaces are removed with `TRIM()`.
5. **Standardize industry values** — variants such as `Crypto`, `Crypto Currency`, and `CryptoCurrency` are merged into `Crypto`.
6. **Clean country values** — the trailing period in `United States.` is removed.
7. **Convert dates** — `MM/DD/YYYY` strings are converted with `STR_TO_DATE()` and the column is changed to the `DATE` type.
8. **Handle missing industries** — blank strings become `NULL`, then a self-join on `company` and `location` fills missing industries from another record for the same company.
9. **Remove unusable rows** — records with both `total_laid_off` and `percentage_laid_off` missing are deleted.
10. **Drop the helper column** — `row_num` is removed to leave a clean analysis table.

## Exploratory analysis (`layoffs_eda.sql`)

The EDA script answers questions such as:

- What are the largest single layoffs and the highest percentage laid off?
- Which companies, industries, and countries laid off the most people?
- What period does the dataset cover, and how did layoffs change by year?
- How did layoffs trend month by month, and what was the running total?
- Which companies had the highest average percentage of staff laid off?
- Who were the top five companies by layoffs in each year?

## SQL techniques used

- **CTEs** for readable multi-step queries.
- **Window functions** — `ROW_NUMBER()` for duplicates, `DENSE_RANK()` for yearly rankings, and `SUM() OVER` for running totals.
- **Self joins** to fill missing industry values.
- **String and date functions** — `TRIM()`, `STR_TO_DATE()`, `DATE_FORMAT()`, and `SUBSTRING()`.
- **Aggregations and grouping** for company, industry, country, year, and month summaries.

## How to run

1. Use **MySQL 8.0+** (the scripts rely on CTEs and window functions).
2. Create the database:

   ```sql
   CREATE DATABASE world_layoffs;
   ```

3. Import the raw layoffs CSV into a table named `layoffs`.
4. Run `layoffs.sql` to build and clean the staging tables.
5. Run `layoffs_eda.sql` to produce the analysis result sets.

The scripts begin with `USE world_layoffs;`, so the database name must match.

## Notes and limitations

- The staging tables keep the original spelling `layoffs_stagging` / `layoffs_stagging2`.
- Duplicate rows are **identified** with `row_num`, but the script does not include a `DELETE` for them. Add `DELETE FROM layoffs_stagging2 WHERE row_num > 1;` before dropping `row_num` if duplicates should be removed.
- Two statements reference `layoffs stagging2` (with a space); change them to `layoffs_stagging2`.
- The final EDA query references `raning`; it should be `ranking`.
- `SUM(percentage_laid_off)` is not a meaningful metric; the average percentage query is the better measure.

## Tools

- MySQL 8.0
- MySQL Workbench (or any MySQL client)
