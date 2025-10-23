*****************************************************************
** Purpose: FRS_NAICS_CODES dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/17/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$raw_data_path/FRS_NAICS_CODES.csv", stringcols(_all) clear

** Organizing for convenience
sort pgm_sys_id

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_frs_naics_code.dta"
