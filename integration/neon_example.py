"""Optional cloud integration example. Not required for the analysis notebook.
Run privately in Colab (or use an environment variable locally).
Dependencies: pandas, sqlalchemy, psycopg2-binary.
The upload function refuses to overwrite an existing table.
"""
import os
import pandas as pd
from sqlalchemy import create_engine, text
from sqlalchemy.engine import make_url


def connect():
    url = os.environ.get("NEON_DATABASE_URL")
    if not url:
        from google.colab import userdata
        url = userdata.get("NEON_DATABASE_URL")
    return create_engine(make_url(url).set(drivername="postgresql+psycopg2"))


def import_new_table(engine, csv_path):
    df = pd.read_csv(csv_path)
    df.to_sql("employee_attrition", engine, schema="public", if_exists="fail", index=False)


def validate(engine):
    with engine.connect() as connection:
        result = connection.execute(text('SELECT COUNT(*) AS total, COUNT(DISTINCT "EmployeeID") AS unique_ids FROM public.employee_attrition'))
        return result.mappings().one()

# Example for a private session (uncomment only when needed):
# engine = connect()
# import_new_table(engine, "watson_healthcare_modified2.csv")  # first import only
# print(validate(engine))
