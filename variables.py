import os
import csv
import json

# simple variable file for Robot Framework

def get_variables():
    """Return variables dictionary to Robot Framework"""
    variables = {}
    base = os.path.dirname(__file__)
    data_dir = os.path.join(base, 'Data')

    # load CSV data
    csv_path = os.path.join(data_dir, 'FormDetails.csv')
    csv_rows = []
    try:
        with open(csv_path, newline='', encoding='utf-8') as f:
            reader = csv.DictReader(f)
            for row in reader:
                csv_rows.append(row)
    except Exception as e:
        print(f"Could not read CSV file {csv_path}: {e}")
    variables['CSV_DATA'] = csv_rows

    # load JSON data
    json_path = os.path.join(data_dir, 'FormDetails.Json')
    json_obj = {}
    try:
        with open(json_path, 'r', encoding='utf-8') as f:
            json_obj = json.load(f)
    except Exception as e:
        print(f"Could not read JSON file {json_path}: {e}")
    variables['JSON_DATA'] = json_obj

    return variables
