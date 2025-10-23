*****************************************************************
** Purpose: ICIS-FE&C_CASE_ENFORCEMENT_CONCLUSION_COMPLYING_ACTIONS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/CASE_ENFORCEMENT_CONCLUSION_COMPLYING_ACTIONS.csv", stringcols(_all) clear

*-----* Organizing case_number, informative and common character across all datasets, to be easily identified *-----*
sort case_number
order case_number 

*-----* Removing exact row duplicates *-----*
duplicates drop

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_enforcement_conclusion_complying_actions.dta"
