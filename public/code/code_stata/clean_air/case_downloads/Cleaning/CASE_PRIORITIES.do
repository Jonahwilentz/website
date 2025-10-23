*****************************************************************
** Purpose: ICIS-FE&C_CASE_PRIORITIES dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/CASE_PRIORITIES.csv", stringcols(_all) clear

*-----* Making fiscal year registered in stata as a year *-----*
destring fiscal_year, replace
gen fy_date = yearly(string(fiscal_year), "Y")
format fy_date %ty
drop fiscal_year
rename fy_date fiscal_year

*-----* Script to organize dates chronologically within each case_number *-----*
gsort case_number fiscal_year
by case_number: gen seq_by_date = _n
drop seq_by_date
order case_number fiscal_year

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_priorities.dta"
