# Cloud database integration

The project used Google Colab, pandas, SQLAlchemy/psycopg2, Neon-hosted PostgreSQL and Power BI Desktop. The database connection and data import were developed with technical assistance. The supplemental SQL queries were checked locally against the same data rather than on Neon.

## Workflow

1. In Google Colab, upload the course CSV (keep it private unless redistribution is authorised).
2. Create a Neon PostgreSQL database and store its connection URI as a Colab secret called `NEON_DATABASE_URL`. Enable notebook access. Do not paste the URI into a public notebook or repository.
3. Use a Python PostgreSQL driver with SQLAlchemy to connect. The companion example is optional and does not need to be run for the main analysis.
4. Import the CSV into `public.employee_attrition` on a new database, then check row count and unique IDs.
5. In Power BI Desktop use Get data > PostgreSQL database. Supply your own server, database and credentials privately, import the table, rename the query Employee Attrition, validate types and data quality, then build measures and visuals.

Do not publish credentials, connection strings, passwords or exported connection settings. The notebook runs independently of the live database. No connection details or PBIX are distributed here.
