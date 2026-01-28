# Final_Project_Moises_A

📊 App Store Strategy Games — Success Analysis (Python, SQL, ML, Tableau)

End-to-end data analytics project analyzing what drives “success” for iOS **Strategy** games using a public App Store dataset.  
Workflow includes **Python (Pandas) for cleaning + feature engineering**, **PostgreSQL (pgAdmin) for SQL analysis**, **Machine Learning for predictive modeling**, and **Tableau for dashboard storytelling**.

## What to Open First
✅ **Tableau dataset (final output):** `strategy_games_kpi.csv`  
This file was created **after SQL processing in PostgreSQL (pgAdmin)** and is the primary input for the Tableau dashboard (exported from the Tableau-ready SQL view).

✅ **SQL loading dataset (from Python):** `appstore_games_selected_for_sql_v2.csv`  
This file is generated in the Colab notebook and loaded into PostgreSQL for analysis and transformations.

## 👀 Project Goals
- Clean and prepare App Store strategy game data
- Engineer KPIs to measure performance beyond average rating
- Compare **Free vs Paid** and the effect of **In-App Purchases**
- Use SQL to validate findings and generate summary tables
- Build a Tableau dashboard that tells a clear story
- Demonstrate experimentation knowledge with **A/B Testing + Power Analysis** (conceptual)

## Dataset Files

### Raw Input
- `appstore_games.csv` → raw source dataset

### Produced in Python (Colab) — for SQL loading
- **`appstore_games_selected_for_sql_v2.csv`** → curated export loaded into PostgreSQL (subset of columns)

### Produced in PostgreSQL (pgAdmin) — for Tableau
- **`strategy_games_kpi.csv`** → final Tableau dataset exported after SQL processing

### Supporting Outputs (optional)
- `games_tableau.csv` → Tableau-friendly extract (optional/backup)
- Summary tables:
  - `genre_summary.csv`
  - `developer_leaderboard.csv`
  - `exec_kpis.csv`
  - `performance_summary.csv`

## ⏱️ KPIs (Core Metrics)
These KPIs are reported as **aggregates by segment** (averages and percentages) and are computed from the PostgreSQL output used in Tableau.

- **Avg Success Index**
- **Avg Rating**
- **% Languages**
- **% Free**

These are the primary dashboard KPIs (computed in SQL). Other fields like rating count and ratings_per_month are used as supporting metrics.

## 💻 Machine Learning
Baseline ML modeling was used to predict **Success Index** (and support KPI validation) using features such as:
- `is_free`, `has_iap`, `price`, `language_count`, and rating-related variables

## SQL (PostgreSQL / pgAdmin)
SQL scripts used to create/load tables and run analysis:
- `Final_Project_MoisesA_v2.sql`

Example analyses:
- KPI comparisons across monetization types (Free vs Paid, IAP vs No IAP)
- Developer and genre performance summaries
- Aggregated KPI tables to support Tableau views

## 📈 Tableau Dashboard
Tableau workbook files:
- `Final_Project_MoisesA.twbx`

Dashboard highlights:
- KPI overview: Avg Success Index, Avg Rating, % Free, % With IAP
- Segment comparisons: Free vs Paid, IAP vs No IAP
- Success distribution by tier (Low/Mid/High) as supporting segmentation (optional)

(Optional) Tableau Public link: <ADD_YOUR_LINK_HERE>

## 🧪 A/B Testing & Power Analysis (Conceptual)
To connect this analysis to real product decision-making, I included an experimentation component focused on **power analysis**:
- Defined how to set a hypothesis and choose a primary metric for an A/B test
- Explained the relationship between **effect size**, **sample size**, **significance level**, and **power**
- Highlighted why underpowered tests can waste time/resources and lead to unreliable conclusions
- Described how to estimate sample size using a minimum detectable effect before running an experiment

## ✅ Key Insights
- Avg Success Index summarizes performance well at segment level, and should be interpreted alongside Avg Rating for quality context.
- The Strategy genre shows a meaningful % Free and % With IAP, and these monetization patterns help explain performance differences across segments.
- Success tiers (Low/Mid/High) make it easier to compare profiles of games, including differences in % Free and % With IAP across tiers.

## Tech Stack
- Python, Pandas
- Machine Learning (scikit-learn)
- PostgreSQL (pgAdmin)
- Tableau
- A/B Testing + Power Analysis (conceptual)

## Author
Moises Alcahe  
LinkedIn: <https://www.linkedin.com/in/moises-alcahe2885/>  
GitHub: <https://github.com/moisesa28/Final_Project_Moises_A>  
Tableau Public: <https://public.tableau.com/app/profile/moises.alcahe/viz/Final_Project_MoisesA/Dashboard1?publish=yes>
