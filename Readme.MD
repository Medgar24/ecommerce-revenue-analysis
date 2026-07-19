# E-Commerce Revenue & Customer Analysis

**A UK gift & homeware wholesaler's £19M business, and the 23% of customers who drive 71% of it.**


- An end-to-end analytics project on ~1.07M real transactions: This project uses data from an online retailer from the UK. Included data cleaning, relational database modeling, Python/SQL, RFM customer segmentation, LLM data sorting in Python.

🔗 **[Live Tableau Dashboard](https://public.tableau.com/views/OnlineRetail_17834979773060/Dashboard1?:language=en-US&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)** &nbsp;|&nbsp; Built by **Maia Edgar**

**[Part 1 Python Cleaning Breakdown](https://medgar24.github.io/ecommerce-revenue-analysis/outputHTMLs/01_cleaning.html):** &nbsp;|&nbsp; click to View

**[Part 2 Python AI Categorization Breakdown](https://medgar24.github.io/ecommerce-revenue-analysis/outputHTMLs/03_ai_categorization.html):** &nbsp;|&nbsp; click to View

## The headline finding

This wholesaler depends heavily on a small core of customers:

- **Champions are the 23% of customers that make 71% of the revenue** (£11.6M of £16.3M have customer ID).

- **There are 696 customers who are considered "At risk"** This means their last purchase was over 12 months ago. These customers can possibly be won back.

- **Revenue peaks during November year after year ~2x above the baseline.** This is easily explained by early Christmas shopping.
---

## Method (the pipeline)

`Acquire → Clean (Python) → Model (SQL) → Segment (RFM) → Categorize (LLM) → Visualize (Tableau)`

| Stage | What I did |
|---|---|
| **Clean** | Loaded two excel sheets containing around 1.07M rows of data. Cleaned and documented the data in six ways. (bad-debt reversals, exact duplicates, zero-price write-offs, net-revenue definition, missing-ID handling, text standardization). |
| **Model** | Turned the flat file into a standardized 3-table star relational database schema consisting of (`transactions` fact + `products`, `customers` dimensions) with primary/foreign keys, loaded into SQLite. |
| **Segment** | Created RFM (Recency, Frequency, Monetary) give customers quintile scores categorize them into 6 business segments. |
| **Categorize** | Used Anthropic claude Haiku to power my LLM to distribute over 4,700 messy product descriptions into 10 clean easy to understand categories after they were cleaned of any duplicates. This used around 158 API calls instead of 34,000 unique calls. The LLM was instructed to not hallucinate any new categories. |
| **Visualize** | Built interactive Tableau dashboard showing: revenue trend, top products, geography, RFM segments, and revenue by category. |

---

## Key decisions & findings

- **Net revenue** (`Quantity × Price`, refunds kept as negatives) ≈ **£19.0M** total; £16.3M from customers with IDs.


- **Bad debt:** filtering by invoice 'A' prefix (not by negative price) avoided leaving a phantom +£11,062 accounting reversal in the data.

- **Missing Customer IDs** 22% of rows are missing customer IDs. These rows account for 14% of the revenue so they are kept. Also for geo data. Their purchases are smaller on average. Non customer ID rows are kept out of customer level RFM.
  
- **Non-product codes** (postage, fees) are excluded from product/category views but kept in total revenue.
  
- **UK = ~96% of revenue**, dwarfing a small Western-European tail.
  
- **Home Décor + Kitchen & Dining ≈ 50%** of merchandise revenue.

---

## Repository structure

```
ecommerce-revenue-analysis/
├── notebooks/
│   ├── 01_cleaning.ipynb            # clean, model, load SQLite, RFM segmentation
│   └── 03_ai_categorization.ipynb   # LLM product categorization + validation
├── sql/
│   ├── schema.sql                   # 3-table star schema (PK/FK)
│   └── analysis_queries.sql         # 7 business questions, answered in SQL
├── data/
│   ├── raw/                         # source dataset (not committed — see below)
│   └── processed/                   # cleaned data, RFM segments, category map, ecommerce.db
└── README.md
```

---

## Reproducing this project

1. **Get the data:** download **Online Retail II** from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii) and place `online_retail_II.xlsx` in `data/raw/`. *(The raw file is git-ignored due to size.)*
2. **Run `notebooks/01_cleaning.ipynb`**: produces the cleaned data, SQLite database, and RFM segments.
3. **Run `notebooks/03_ai_categorization.ipynb`**: adds product categories. *Results are pre-computed and cached in `data/processed/product_categories.csv`, so no API key is required to explore the project.* To re-run the AI step live, add your own Anthropic API key to a `.env` file at the project root.

Paths auto-detect the project root; no editing needed if you run notebooks from the `notebooks/` folder.

---

## Tools

Python (pandas) · SQLite / DB Browser · Anthropic API (Claude Haiku) · Tableau Public

---

## Dataset

UCI Online Retail II (2009–2011) — real transactions from a UK online gift & homeware wholesaler. Licensed CC BY 4.0.
