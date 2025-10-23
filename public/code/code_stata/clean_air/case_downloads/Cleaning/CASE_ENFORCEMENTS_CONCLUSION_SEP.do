*****************************************************************
** Purpose: ICIS-FE&C_CASE_ENFORCEMENT_CONCLUSION_SEP dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/CASE_ENFORCEMENT_CONCLUSION_SEP.csv", bindquote(strict) stringcols(_all) maxquotedrows(300) clear

*-----* Destringing a numerical variable, sep_amt  *-----*
destring sep_amt, replace

. *-----* Converting large numerical variables out of scientific notation and adding commas, will help with monetary data readability *-----*
format sep_amt %15.0gc

. *-----* Converting missing values in numeric towards zero to give worth to summary analysis
replace sep_amt = 0 if missing(sep_amt)


*-----* Organizing case_number, informative and common character across all datasets, to be easily identified *-----*
sort case_number
order case_number

*-----* Removing exact row duplicates *-----*
duplicates drop

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_enforcement_conclusion_sep.dta"
