import pandas as pd
import sqlite3
import os

# --- CONFIGURATION ---
# Path to my Excel file
excel_file_path = r"C:\Users\NOC1\Desktop\sl\Retail_Capstone_Project\02_Excel_Analysis\Analysis_v1.xlsx"
db_file_path = 'retail_capstone.db'

def sync_db():
    print(f"Reading data from {excel_file_path}...")

    try:
        # 1. Read the Excel File (Reading specific sheets)
        # Note: Ensure your Excel sheets are named correctly!
        sales_df = pd.read_excel(excel_file_path, sheet_name='sales_transactions')
        products_df = pd.read_excel(excel_file_path, sheet_name='products')
        customers_df = pd.read_excel(excel_file_path, sheet_name='customers')
        reps_df = pd.read_excel(excel_file_path, sheet_name='sales_reps')
        dist_df = pd.read_excel(excel_file_path, sheet_name='distributors')

        # 2. Connect to Database
        conn = sqlite3.connect(db_file_path)
        
        # 3. Overwrite tables with latest Excel data
        sales_df.to_sql('sales_transactions', conn, if_exists='replace', index=False)
        products_df.to_sql('products', conn, if_exists='replace', index=False)
        customers_df.to_sql('customers', conn, if_exists='replace', index=False)
        reps_df.to_sql('sales_reps', conn, if_exists='replace', index=False)
        dist_df.to_sql('distributors', conn, if_exists='replace', index=False)
        
        print("Database successfully updated from Excel!")
        conn.close()

    except Exception as e:
        print(f"Error: {e}")
        print("Tip: Check that your Excel sheet names match the code!")

if __name__ == "__main__":
    sync_db()