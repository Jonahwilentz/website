*****************************************************************
** Purpose: FRS NAICS CODES no duplicates
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/22/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global frs_data_path "$raw_data_path/FRS"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
use "$frs_data_path/cleaned_frs_naics_code.dta", clear

// First, remove duplicate registry_id + naics_code combinations
duplicates drop registry_id naics_code, force

// Combining NAICS codes for each registry_id for merging ease
* Sort by registry_id to group observations
sort registry_id

* Create combined NAICS codes using the standard method
by registry_id: gen combined_naics_codes = naics_code[1] if _n == 1
by registry_id: replace combined_naics_codes = combined_naics_codes[_n-1] + "; " + naics_code if _n > 1

* Keep only the last observation for each registry_id (which has the complete string)
by registry_id: keep if _n == _N

* Dropping naics_code regular
drop naics_code


*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "frs_naics_code_no_duplicates.dta"
