# SQL validation results

These supplemental queries were executed against the original 1,676-row CSV in a local SQLite database. SQL syntax is written to be PostgreSQL-compatible; no live Neon execution was performed.

## 01 - Data validation

| total_rows | unique_employee_ids | duplicate_id_rows | invalid_attrition |
| --- | --- | --- | --- |
| 1676 | 1676 | 0 | 0 |

## 02 - Overall KPIs

| total_employees | employees_left | employees_retained | attrition_rate_pct |
| --- | --- | --- | --- |
| 1676 | 199 | 1477 | 11.87 |

## 03 - Department

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| Cardiology | 531 | 74 | 13.94 |
| Maternity | 796 | 98 | 12.31 |
| Neurology | 349 | 27 | 7.74 |

## 04 - Overtime

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| Yes | 476 | 139 | 29.2 |
| No | 1200 | 60 | 5.0 |

## 05 - Job role

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| Other | 534 | 87 | 16.29 |
| Nurse | 822 | 107 | 13.02 |
| Therapist | 189 | 4 | 2.12 |
| Administrative | 115 | 1 | 0.87 |
| Admin | 16 | 0 | 0.0 |

## 06 - Work-life balance

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| 1 | 90 | 24 | 26.67 |
| 2 | 385 | 54 | 14.03 |
| 4 | 173 | 21 | 12.14 |
| 3 | 1028 | 100 | 9.73 |

## 07 - Job level

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| 1 | 621 | 142 | 22.87 |
| 3 | 246 | 18 | 7.32 |
| 2 | 606 | 34 | 5.61 |
| 5 | 81 | 2 | 2.47 |
| 4 | 122 | 3 | 2.46 |

## 08 - Training sessions

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| 0 | 61 | 13 | 21.31 |
| 2 | 611 | 92 | 15.06 |
| 4 | 143 | 18 | 12.59 |
| 5 | 137 | 14 | 10.22 |
| 3 | 567 | 51 | 8.99 |
| 6 | 73 | 6 | 8.22 |
| 1 | 84 | 5 | 5.95 |

## 09 - Gender

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| Female | 678 | 86 | 12.68 |
| Male | 998 | 113 | 11.32 |

## 10 - Education

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| 1 | 196 | 27 | 13.78 |
| 3 | 655 | 89 | 13.59 |
| 2 | 322 | 35 | 10.87 |
| 4 | 447 | 47 | 10.51 |
| 5 | 56 | 1 | 1.79 |

## 11 - Age bands (notebook definitions)

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| 18-25 | 139 | 50 | 35.97 |
| 26-35 | 694 | 109 | 15.71 |
| 56-60 | 51 | 5 | 9.8 |
| 36-45 | 530 | 24 | 4.53 |
| 46-55 | 262 | 11 | 4.2 |

## 12 - Tenure bands (notebook definitions)

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| 0-1 years | 241 | 77 | 31.95 |
| 2-3 years | 298 | 47 | 15.77 |
| 4-5 years | 339 | 33 | 9.73 |
| 6-10 years | 514 | 35 | 6.81 |
| 21-40 years | 76 | 2 | 2.63 |
| 11-20 years | 208 | 5 | 2.4 |

## 13 - Income bands (notebook definitions)

| category | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| Below 3,000 | 446 | 117 | 26.23 |
| 3,000-4,999 | 413 | 36 | 8.72 |
| 5,000-9,999 | 492 | 34 | 6.91 |
| 10,000-14,999 | 169 | 10 | 5.92 |
| 15,000 and above | 156 | 2 | 1.28 |

## 14 - Share of departures and department ranking (CTE + window functions)

| department | total_employees | employees_left | attrition_rate_pct | share_of_departures_pct | rate_rank |
| --- | --- | --- | --- | --- | --- |
| Cardiology | 531 | 74 | 13.94 | 37.19 | 1 |
| Maternity | 796 | 98 | 12.31 | 49.25 | 2 |
| Neurology | 349 | 27 | 7.74 | 13.57 | 3 |

## 15 - Groups above overall rate (HAVING)

| job_role | total_employees | employees_left | attrition_rate_pct |
| --- | --- | --- | --- |
| Other | 534 | 87 | 16.29 |
| Nurse | 822 | 107 | 13.02 |
