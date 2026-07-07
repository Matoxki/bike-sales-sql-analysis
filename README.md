Bike Sales — SQL Cleaning & Insight Generation

Overview
End-to-end SQL project analyzing 113,036 rows of global bike sales transactions (2011–2015). The project moves through data cleaning, business-question-driven analysis, and a self-directed skill test — a Power BI dashboard visualizing these findings is in progress.

Business Questions Addressed
. Which product category (Bikes, Accessories, Clothing) drives the most revenue and profit?
. Which countries are the strongest and weakest markets by profit?
. Which individual products are the top 10 most profitable?
. How does revenue trend monthly across years, by category?

Self-directed skill test (additional questions I set for myself to test independent query-writing):**
. Which country has the most total order quantity overall?
. Which year had the highest and lowest order quantity and revenue?
. Which product had the most orders in 2015, and in which countries?
. Which product generated the most revenue in Canada in 2014?
. Which gender orders more in the United States?
. Which product is most ordered per age group in Australia (top-N-per-group problem)?
. What do Youth men in Germany, and Adult women in the US, purchase most?

Process
1. **Data type correction:** Converted the `Date` column from string to a proper `DATE` type, noting the real-world caveat that `ALTER TABLE` requires write permissions not always available in production environments.
2. **Deduplication via view:** Identified 1,000 exact duplicate rows and excluded them using `SELECT DISTINCT` inside a `CREATE VIEW` statement — this preserves the raw table untouched while providing a clean, single-source-of-truth view (`Cleaned_Sales`) for all downstream analysis.
3. **Insight queries:** Aggregated revenue and profit by category, country, and product; built a custom `CASE`-based chronological sort for month-over-month trend analysis (avoiding incorrect alphabetical month ordering).
4. **Skill test:** Independently wrote a second set of analytical questions to practice aggregate functions, `GROUP BY` logic, filtering across multiple conditions, and a `ROW_NUMBER() OVER (PARTITION BY ...)` window function inside a CTE to solve a "top product per age group" (top-N-per-group) problem.

Key Insights
. Bikes are the dominant revenue and profit driver, ahead of Accessories and Clothing.
. The United States leads all markets (~$27.7M revenue), followed by Australia (~$21.1M) and the UK (~$10.5M) — highlighting a relatively untapped European market gap (Germany, France).
. The Mountain-200 Black, 38 is the single most profitable product (~$1.3M profit); the Sport-100 Helmet line is the strongest non-bike performer, each variant earning $1.04M–$1.19M in profit through high sales volume.
. 2014 had the highest order volume (379,585 units); 2015 had the highest revenue (~$20M).
. Product preference varies meaningfully by demographic — e.g., Youth men in Germany favor patch kits, while Adult women in the US favor water bottles.

Technical Notes
. Deduplication was handled at the view layer rather than deleting rows outright, preserving the original table.
. NULL/date-format handling was not required for this dataset (zero missing values across all rows), unlike the Layoffs project.
. The self-test section deliberately reuses a window-function pattern (`ROW_NUMBER() OVER PARTITION BY`) to solve a different problem than the Layoffs project — ranking within groups rather than duplicate detection.

Tools Used
MySQL, Power BI (visualization in progress)

Status
SQL analysis complete. Power BI dashboard visualizing these findings is currently in development — will be added as a linked project once finished.
