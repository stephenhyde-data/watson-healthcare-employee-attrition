# Power BI dashboard

![Watson Healthcare Power BI Dashboard](../images/watson-healthcare-dashboard.png)

The original dashboard was built in Power BI Desktop with a PostgreSQL connection, Power Query data validation, four KPI cards, six analytical charts and Department, Gender and Job Role slicers. Dynamic colour highlighting was successfully tested on the Work-Life Balance chart; the overtime replacement was also configured. Other category-colour measures are provided as reference patterns, not a claim that every visual has been tested dynamically.

The PBIX is not in the supplied packages; this repository includes the genuine dashboard screenshot and reference DAX definitions. The screenshot is static, not an interactive hosted report.

## Grouping differences

The Python notebook and presentation use income bands 3,000–4,999 and 5,000–9,999, and separate 11–20 and 21–40 years of tenure. The Power BI screenshot uses 3,000–5,999 and 6,000–9,999, and combines tenure of 11+ years. Both use the same 1,676 employees and the same overall 11.87% rate. These intentional reporting differences explain differences in intermediate rates. Currency is unspecified. The dashboard age band 56+ corresponds to 56–60 in this dataset.

## DAX

See [measures.dax](measures.dax) for the KPI and grouping definitions and the reference colour measures. These are to be created separately in Power BI (not pasted as one measure). Field names may need to match the report model. Use Field value conditional formatting on a fresh visual to avoid earlier category-specific manual colour overrides.
