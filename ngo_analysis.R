install.packages("readxl")
install.packages("dplyr")
install.packages("ggplot2")
install.packages("writexl")
install.packages("tidyr")


library("readxl")
library("dplyr")
library("ggplot2")
library("writexl")
library("tidyr")


# 1. Read your Excel file
mic_data <- read_excel("D:/R PROJECTS/ngo_list21_25.xlsx")

# 2. Extract year
mic_data <- mic_data %>%
  mutate(year_only = format(as.Date(SPEC_DATE), "%Y"))

# 3. Clean the MIC column (remove operands like <, <=)
mic_data <- mic_data %>%
 mutate(CRO_NM_clean = gsub("<=|<|>|≥|>", "", CRO_NM))  # remove comparison symbols



# 4. Create pivot table (like Excel)
mic_summary <- mic_data %>%
  group_by(year_only, CRO_NM_clean) %>%
  summarise(count = n(), .groups = "drop") %>%
  pivot_wider(names_from = CRO_NM_clean, values_from = count, values_fill = 0)


print(mic_summary)

mic_creep_cro_res <- mic_summary

#write_xlsx(mic_summary, "D:/R PROJECTS/mic_creep_clean.xlsx")


