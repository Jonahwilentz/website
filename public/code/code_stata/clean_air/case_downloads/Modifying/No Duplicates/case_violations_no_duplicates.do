*****************************************************************
** Purpose: ICIS-FE&C_CASE_VIOLATIONS no duplicates
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/22/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
use "$icis_fec_data_path/cleaned_case_violations.dta", clear

*-----* Combining case_number while saving values for violation_type_code and violation_type_desc *-----*

* Initialize combined variables
gen combined_violation_codes = ""
gen combined_violation_desc = ""

* Create a counter for observations within each case
gen obs_num = 1
replace obs_num = obs_num[_n-1] + 1 if case_number == case_number[_n-1]

* Build the concatenated strings observation by observation
replace combined_violation_codes = violation_type_code if obs_num == 1
replace combined_violation_desc = violation_type_desc if obs_num == 1

replace combined_violation_codes = combined_violation_codes[_n-1] + "; " + violation_type_code if obs_num > 1 & case_number == case_number[_n-1]
replace combined_violation_desc = combined_violation_desc[_n-1] + "; " + violation_type_desc if obs_num > 1 & case_number == case_number[_n-1]

* Propagate the final combined strings to all observations within each case
gsort case_number -obs_num
by case_number: replace combined_violation_codes = combined_violation_codes[1]
by case_number: replace combined_violation_desc = combined_violation_desc[1]

* Keep only the first observation for each case_number
sort case_number
by case_number: keep if _n == 1

* Clean up temporary variable
drop obs_num

* Drop the original violation variables if no longer needed
drop violation_type_code violation_type_desc

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "case_violations_no_duplicates.dta"
