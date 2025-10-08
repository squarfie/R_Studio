install.packages("readxl")
install.packages("dplyr")
install.packages("ggplot2")
install.packages("writexl")
install.packages("tidyr")
install.packages("AMR")
install.packages("cleaner")

library("readxl")
library("dplyr")
library("ggplot2")
library("writexl")
library("tidyr")
library("AMR")
library("cleaner")
install.packages("cleaner", dependencies = TRUE)


#read excel file
mic_data <- read_excel("D:/R PROJECTS/ngo_list21_25.xlsx")

antibiotic_col <- c("AMK_ND30", "AMC_ND20", "AMP_ND10", "SAM_ND10", "ATM_ND30", "AZM_ND15", "CEC_ND30", "MAN_ND30", "CZO_ND30", "FEP_ND30", "CFM_ND5", "CFP_ND75", "CTX_ND30", "FOX_ND30", "CAZ_ND30", "CRO_ND30", "CXM_ND30", "CEP_ND30", "CHL_ND30", "CIP_ND5", "CLR_ND15", "CLI_ND2", "SXT_ND1_2", "ERY_ND15", "GEN_ND10", "IPM_ND10", "KAN_ND30", "LNZ_ND30", "LVX_ND5", "NAL_ND30", "NET_ND30", "NIT_ND300", "NOR_ND10", "OFX_ND5", "OXA_ND1", "PEN_ND10", "PIP_ND100", "RIF_ND5", "SPT_ND100", "STR_ND10", "TCY_ND30", "TIC_ND75", "TCC_ND75", "TOB_ND10", "VAN_ND30", "CXA_ND30", "MEM_ND10", "TZP_ND100", "GEH_ND120", "STH_ND300", "AMK_NM", "AMC_NM", "AMP_NM", "SAM_NM", "ATM_NM", "AZM_NM", "CEC_NM", "MAN_NM", "CZO_NM", "FEP_NM", "CFM_NM", "CFP_NM", "CTX_NM", "FOX_NM", "CAZ_NM", "CRO_NM", "CXM_NM", "CEP_NM", "CHL_NM", "CIP_NM", "CLR_NM", "CLI_NM", "SXT_NM", "ERY_NM", "GEN_NM", "IPM_NM", "KAN_NM", "LVX_NM", "LNZ_NM", "NAL_NM", "NET_NM", "NIT_NM", "NOR_NM", "OFX_NM", "OXA_NM", "PEN_NM", "PIP_NM", "RIF_NM", "SPT_NM", "STR_NM", "TCY_NM", "TIC_NM", "TCC_NM", "TOB_NM", "VAN_NM", "CXA_NM", "MEM_NM", "TZP_NM", "GEH_NM", "STH_NM")


mic_data <- mic_data %>%
  mutate(across(all_of(antibiotic_col),
                ~ as.rsi(x = ., 
                         mo = ORGANISM, 
                         ab = ab_from_text(cur_column()), 
                         guideline = "CLSI"),
                .names = "{.col}_RIS"))



mic_cols <- mic_data %>% 
  mutate(across(all_of(antibiotic_col),
                
#extract year
mic_data <- mic_data %>%
  mutate(year_only = format(as.Date(SPEC_DATE), "%Y"))

# Clean the MIC column (remove operands like <, <=)
mic_data <- mic_data %>%
 mutate(CRO_NM_clean = gsub("<=|<|>|≥|>", "", CRO_NM))  # remove comparison symbols



# Create pivot table (like Excel)
mic_summary <- mic_data %>%
  group_by(year_only, CRO_NM_clean) %>%
  summarise(count = n(), .groups = "drop") %>%
  pivot_wider(names_from = CRO_NM_clean, values_from = count, values_fill = 0)


print(mic_summary)

mic_creep_cro_res <- mic_summary

#write_xlsx(mic_summary, "D:/R PROJECTS/mic_creep_clean.xlsx")


