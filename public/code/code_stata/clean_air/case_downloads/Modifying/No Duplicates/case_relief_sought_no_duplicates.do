*****************************************************************
** Purpose: ICIS-FE&C_CASE_RELIEF_SOUGHT no duplicates
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/22/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
use "$icis_fec_data_path/cleaned_case_relief_sought.dta", clear

* Create combined variables
by case_number: gen combined_relief_codes = relief_code[1] if _n == 1
by case_number: replace combined_relief_codes = combined_relief_codes[_n-1] + "; " + relief_code if _n > 1

by case_number: gen combined_relief_desc = relief_desc[1] if _n == 1
by case_number: replace combined_relief_desc = combined_relief_desc[_n-1] + "; " + relief_desc if _n > 1

* Keep only the last observation for each case_number (which has the complete string)
by case_number: keep if _n == _N 

* Dropping unnecessary variables
drop relief_code relief_desc


*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "case_relief_sought_no_duplicates.dta"
