*****************************************************************
** Purpose: ICIS-FE&C_CASE_DEFENDANTS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/CASE_DEFENDANTS.csv", stringcols(_all) clear

*-----* Organizing case_number, informative and common character across all datasets, to be easily identified *-----*
sort case_number
order case_number

*-----* Removing exact row duplicates *-----*
duplicates drop

* Creating combined variables
by case_number: gen combo_named_in_complaint_flag = named_in_complaint_flag[1] if _n == 1

sort case_number // Ensure data is sorted by case_number for the 'by' prefix

by case_number: replace combo_named_in_complaint_flag = combo_named_in_complaint_flag[_n-1] + " ; " + named_in_complaint_flag if _n > 1

by case_number: gen combo_named_in_settlement_flag = named_in_settlement_flag[1] if _n == 1

sort case_number // Ensure data is sorted by case_number for the next 'by' prefix too

by case_number: replace combo_named_in_settlement_flag = combo_named_in_settlement_flag[_n-1] + " ; " + named_in_settlement_flag if _n > 1

by case_number: gen combo_defendant_name = defendant_name[1] if _n == 1

sort case_number // Ensure data is sorted by case_number for the next 'by' prefix too

by case_number: replace combo_defendant_name = combo_defendant_name[_n-1] + " ; " + defendant_name if _n > 1

* Dropping irrelevant variables
drop named_in_complaint_flag named_in_settlement_flag defendant_name


*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_defendants.dta"
