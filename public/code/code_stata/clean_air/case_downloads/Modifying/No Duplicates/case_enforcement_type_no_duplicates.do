*****************************************************************
** Purpose: ICIS-FE&C_CASE_ENFROCEMENT_TYPE no duplicates
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/22/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
use "$icis_fec_data_path/cleaned_case_enforcement_type.dta", clear

* Create combined variables
by case_number: gen combined_enf_type_codes = enf_type_code[1] if _n == 1
by case_number: replace combined_enf_type_codes = combined_enf_type_codes[_n-1] + "; " + enf_type_code if _n > 1

by case_number: gen combined_enf_type_descs = enf_type_desc[1] if _n == 1
by case_number: replace combined_enf_type_descs = combined_enf_type_descs[_n-1] + "; " + enf_type_desc if _n > 1

* Keep only the last observation for each case_number (which has the complete string)
by case_number: keep if _n == _N 

* Dropping unnecessary variables
drop enf_type_code enf_type_desc

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "case_enforcement_type_no_duplicates.dta"
