# Watson Healthcare | Employee Attrition Analysis

**Stephen Hyde** · [LinkedIn](https://www.linkedin.com/in/stephenhyde-data) · [GitHub portfolio](https://github.com/stephenhyde-data)  
DIM Milestone Project 4 — Data in Motion Data Analyst Track

End-to-end exploratory workforce analysis of 1,676 healthcare employee records. The project combines Python analytics, statistical testing, cloud database integration (Neon PostgreSQL) and an interactive Power BI dashboard to inform retention recommendations. The results identify associations rather than causes.

## Business problem

Identify which employee groups experience higher attrition and recommend proportionate retention actions to management. This is a descriptive course case study, not an assessment of an actual employer.

## Power BI dashboard

![Watson Healthcare Power BI dashboard](images/watson-healthcare-dashboard.png)

Four KPIs, six analytical charts, interactive Department, Gender and Job Role filters and conditional colour formatting. The image is a static preview; see [Power BI documentation and DAX](power-bi/README.md) for the model, known grouping differences and implementation status.

### Page 2 – Key Insights & Recommendations

![Watson Healthcare Key Insights and Recommendations](images/watson-healthcare-key-insights.png)

A management-focused summary presenting key analytical findings, actionable employee retention recommendations, statistical findings and analytical limitations. This page presents full-dataset findings and is not affected by interactive dashboard filters.

## Explore the project

| Deliverable | Open |
|---|---|
| Python analysis — 16 questions, 184 cells | [Jupyter notebook](notebooks/DIM_Milestone_Project_4_Watson_Healthcare_Employee_Attrition_Analysis.ipynb) |
| Management presentation | [PDF](presentation/DIM_Milestone_Project_4_Watson_Healthcare_Employee_Attrition_Slides.pdf) · [PowerPoint](presentation/DIM_Milestone_Project_4_Watson_Healthcare_Employee_Attrition_Slides.pptx) |
| SQL analysis companion | [15 PostgreSQL-compatible queries](sql/attrition_analysis.sql) · [Validation results](sql/validation-results.md) |
| Power BI implementation | [Dashboard and DAX](power-bi/README.md) |
| Cloud database workflow | [Neon PostgreSQL integration](integration/README.md) |
| Reproduce the analysis | [Dataset access](data/README.md) · [Requirements](requirements.txt) |

## Key findings

| Finding | Evidence |
|---|---|
| Overall attrition is **11.87%** | 199 of 1,676 employees left |
| **Overtime** is a priority associated factor | 29.20% attrition with overtime vs 5.00% without (5.84×); overtime staff are 28.40% of the workforce but 69.85% of departures |
| Attrition is concentrated in **younger and newer** employees | 35.97% at age 18–25; 31.95% at 0–1 recorded years of service; 62.31% of leavers had three years' service or less |
| **Lower pay and junior roles** show elevated attrition | 26.23% attrition below 3,000 monthly income; 22.87% at Job Level 1, which accounts for 71.36% of departures |
| **Nurses** make up the majority of leavers | 107 of 199 departures (53.77%); the Other role category has the highest role rate at 16.29% |
| **Career development indicators** show an exploratory association in established employees | Among staff with 2+ years' service, attrition falls from 13.43% in the lowest Career Development Index quartile to 5.15% in the highest (p < 0.001) |
| Poor **work-life balance** and **job satisfaction** are linked to leaving | 26.67% at work-life balance score 1; attrition falls from 15.81% to 8.49% as job satisfaction rises |
| **Gender and education** do not meet the 5% significance threshold; performance ratings differ little descriptively | No significant difference by gender (p = 0.44) or education (p = 0.06); performance ratings 3 and 4 differ by under 1 percentage point |
| **Training, salary increases and promotion timing** show weak or inconsistent patterns individually | Estimated training hours correlate weakly with attrition (r = −0.0548); salary-increase bands range from 11.28% to 12.50% |

![Overtime](images/overtime.png)

![Tenure](images/tenure.png)

![Job level](images/job_level.png)

![Career Development Index](images/career_development_index.png)

## Recommendations

| Priority | Action | Evidence |
|---|---|---|
| High | Review overtime, staffing and workload distribution | 29.20% vs 5.00% attrition |
| High | Strengthen onboarding, mentoring and early-career support | 31.95% attrition at 0–1 recorded years of service; 35.97% at age 18–25 |
| High | Review remuneration and career progression for lower-level staff | 26.23% below 3,000 income; 22.87% at Job Level 1 |
| High | Review nursing retention and clarify which occupations make up the Other category | Nurses: 107 of 199 departures; Other: 16.29% attrition |
| Medium | Review flexible scheduling and wellbeing support | 26.67% at work-life balance score 1 |
| Medium | Explore commuting support and flexible shifts | 19.75% in the furthest distance group |

## Questions answered

1. What is the overall attrition rate?
2. How is attrition distributed across departments?
3. How do the ages of leavers compare with those who stayed?
4. Is there a significant difference by gender or education level?
5. How does job role affect attrition?
6. How does job satisfaction relate to attrition?
7. Does distance from home affect attrition?
8. How does work-life balance relate to attrition?
9. Are there trends between performance ratings and attrition?
10. Do attrition rates differ across salary levels?
11. How does time at the company affect attrition?
12. What role do promotions and years in the current role play?
13. Is there a correlation between training hours and attrition?
14. How do career development opportunities affect retention?
15. *(Own question)* Are employees who work overtime more likely to leave?
16. What are the key factors, and what should the organisation do?

## Technology stack

| Tool | Application |
|---|---|
| Python, pandas | Data cleaning, grouping, aggregation, feature engineering and exploratory analysis |
| Matplotlib | Charts and analytical storytelling |
| SciPy | Chi-square tests of independence |
| NumPy | Numerical dependency of the Python analytical stack (standardisation implemented with pandas) |
| Google Colab / Jupyter | Notebook development and reproducibility |
| PostgreSQL, Neon, SQLAlchemy, psycopg2 | Cloud database storage, import and connectivity |
| SQL | Supplemental analytical queries using GROUP BY, HAVING, CASE, CTEs and window functions; locally checked |
| Power BI, Power Query, DAX | Data validation, measures, calculated columns, interactive KPIs and conditional formatting |
| PowerPoint | Management presentation and recommendations |
| GitHub | Portfolio publication and version control |

**Workflow:** course CSV → Python/Colab analysis → Neon/PostgreSQL integration → Power BI report → business insights and presentation → GitHub portfolio.

## Methods

- **Data checks:** missing values, duplicate records and duplicate employee IDs (none found); variables with no variation identified.
- **Attrition rates:** employees grouped by each factor (with banding for age, distance, income, tenure and other continuous fields) and departures calculated as a share of each group.
- **Comparisons:** means and medians for leavers vs stayers.
- **Significance testing:** chi-square tests for gender, education and the Career Development Index.
- **Derived measures:**
  - *Estimated training hours* = training sessions last year × 8 (assumes one eight-hour day per session).
  - *Career Development Index* = average of four standardised indicators: training sessions, promotion recency (one minus share of tenure since last promotion), job level relative to peers with the same total working years, and percentage salary increase.

### Career Development Index: detail

The equal-weight index averages standardised training participation, promotion recency, job level relative to peers with the same total working years, and salary increase. Promotion recency is one minus years since promotion divided by years at company (denominator clipped to at least one); zero-tenure records receive 1. Quartile cutoffs are based on the full workforce. For employees with at least two years of service (n = 1,435), attrition rates by quartile are 13.43%, 8.13%, 6.29% and 5.15%. The four-group chi-square test is significant (p ≈ 0.0002), but the full-workforce test is not (p = 0.0993). The subgroup finding is exploratory and unadjusted for multiple comparisons or other employee characteristics; it does not establish a causal effect or demonstrate a statistically tested tenure interaction.

## How to run

The original course CSV is not redistributed here. Obtain an authorised copy and place it at `data/watson_healthcare_modified2.csv`.

```bash
git clone https://github.com/stephenhyde-data/watson-healthcare-employee-attrition.git
cd watson-healthcare-employee-attrition
python -m pip install -r requirements.txt
jupyter notebook notebooks/
```

Open the notebook and run all cells. Alternatively, upload the notebook and CSV to Google Colab, then select Runtime → Run all. Saved aggregate outputs are already included for readers who do not have the dataset.

## Validation

The complete 184-cell notebook was executed using the supplied CSV under Python 3.13.5, pandas 2.2.3, Matplotlib 3.10.8, SciPy 1.17.0 and NumPy 2.3.5. The 15 supplemental SQL queries were checked against the same CSV in SQLite; live PostgreSQL execution and Power BI reference DAX were not retested as part of this package. No live connection credentials are included.

## Limitations

- Observed associations do not establish causes; groups overlap and no independent effects were estimated.
- Chi-square tests are exploratory: gender p = 0.4419; education p = 0.0596; career index results above. Failure to reject does not prove equality. No adjustment for multiple comparisons.
- Training hours are estimated using eight hours per session. No-training group n = 61 (21.31% attrition); rates from small groups require caution. Education category 5 contains 56 employees.
- The index is an indirect, unvalidated measure of development opportunities. Equal weights and cohort cutoffs are modelling choices.
- Admin and Administrative remain separate until their definitions are confirmed. The Other role category requires clarification.
- Income currency, distance units and certain rating definitions are not specified.
- Power BI uses slightly different middle income and long-tenure bands than the notebook; [grouping definitions](power-bi/README.md) explain these differences.
- The raw course CSV is omitted pending redistribution permission; the report's PBIX is not supplied. The cloud database integration, supplemental SQL queries and reference DAX measures were developed with technical assistance. SQL query results were validated against the original dataset.
