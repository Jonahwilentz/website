*****************************************************************
** Purpose: ICIS-FE&C_CASE_FACILITIES dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH), accomodating for commas in csv file *-----*
import delimited "$icis_fec_data_path/CASE_FACILITIES.csv", bindquote(strict) stringcols(_all) maxquotedrows(300) clear

*-----* Organizing case_number, informative and common character across all datasets, to be easily identified *-----*
sort case_number
order case_number

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_facilities.dta"
