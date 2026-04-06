import pandas as pd
import os

file_path = 'D:\\SDA_jobOr\\Data_Cleaning\\Nashville_Housing.csv'
df = pd.read_csv(file_path,nrows=1000)

schema = pd.io.sql.get_schema(df,'data_cleaning_table')

print(schema)
