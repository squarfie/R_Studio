import pandas as pd

# Load the Excel file
mic_data = pd.read_excel("D:/R PROJECTS/ngo_list21_25.xlsx")

# Convert date column to datetime 
mic_data["SPEC_DATE"] = pd.to_date(mic_data["SPEC_DATE"], errors="coerce")

mic_data["YEAR"] = mic_data["SPEC_DATE"].dt.year


#  Extract year
mic_data["year_only"] = mic_data["SPEC_DATE"].dt.year

# Group by year and CRO_NM, and count
mic_creep_CRO = (
    mic_data.groupby(["year_only", "CRO_NM"])
    .size()
    .reset_index(name="COUNT_CRO")
    .sort_values("year_only")
)

# Pivot to get years as rows and MIC values (CRO_NM) as columns
mic_creep_pivot = mic_creep_CRO.pivot_table(
    index="year_only", 
    columns="CRO_NM", 
    values="COUNT_CRO", 
    fill_value=0
)

# Save to Excel
mic_creep_pivot.to_excel("D:/R PROJECTS/mic_creep_CRO_python.xlsx")

# isplay result
print(mic_creep_pivot)
