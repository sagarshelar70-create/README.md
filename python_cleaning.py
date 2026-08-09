#(TASK 7)
import pandas as pd
df = pd.read_csv("customer_orders.csv")
print (df.head())

# a) Load the CSV and report the count and percentage of missing values in every column.
print (df.isnull().sum())
print (df.isnull().sum()/len(df)*100)

# b) Apply an explicit imputation strategy: for numeric columns, choose either mean or median and justify 
# the choice in the README with reference to outlier sensitivity (median is more robust when outliers are present); 
numeric = df.select_dtypes(include='number').columns
for column in numeric:
    df[column] = df[column].fillna(df[column].median())

# for categorical/text columns, fill with the mode or the literal string "unknown".
categorical = df.select_dtypes(include=['object','string']).columns
for column in categorical:
    df[column] = df[column].fillna(df[column].mode()[0])

print(df.isnull().sum())

# c) Detect and remove duplicate rows, reporting the row count before and after.
print(df.duplicated().sum()) #before
df = df.drop_duplicates()    #Removing duplicates
print(df.duplicated().sum()) #after

# (TASK 8)
# Audit outliers using both taught methods, for every continuous numeric measure
Q1 = df["freight"].quantile(0.25)
Q3 = df["freight"].quantile(0.75)
IQR = Q3-Q1
Lower_Fence = Q1-1.5*IQR
Upper_Fence = Q3+1.5*IQR
Outliers = df[(df["freight"]<Lower_Fence)|(df["freight"]>Upper_Fence)]
print(len(Outliers))

# Z-score method
from scipy.stats import zscore
df["z"]=zscore(df["freight"])
z=df[df["z"].abs()>3]
print(len(z))