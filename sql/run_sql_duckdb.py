import duckdb
import os

DB_PATH = 'memory' # use in-memory database
con = duckdb.connect(DB_PATH)

EXPORT_PATH = '../csv_exports/'
os.makedirs(EXPORT_PATH, exist_ok=True)

SQL_FILES = [
    '01_reorder_frequency.sql',
    '02_demand_variance.sql',
    '03_basket_affinity.sql',
    '04_stockout_risk_score.sql',
    '05_abc_classification.sql'
]

print("Running SQL queries using DuckDB...")

for file in SQL_FILES:
    print(f"\nExecuting {file}...")
    with open(file, 'r') as f:
        query = f.read()
    
    # DuckDB makes it easy to export directly to CSV using COPY
    # Wrap the query inside a COPY statement
    # Remove the semicolon at the end if it exists to wrap it safely
    query = query.strip()
    if query.endswith(';'):
        query = query[:-1]
    
    output_csv = os.path.join(EXPORT_PATH, file.replace('.sql', '_output.csv'))
    
    copy_query = f"""
    COPY (
        {query}
    ) TO '{output_csv}' (HEADER, DELIMITER ',');
    """
    
    try:
        con.execute(copy_query)
        print(f"Success! Exported to {output_csv}")
    except Exception as e:
        print(f"Error in {file}:")
        print(e)

print("\nSQL Phase complete!")
