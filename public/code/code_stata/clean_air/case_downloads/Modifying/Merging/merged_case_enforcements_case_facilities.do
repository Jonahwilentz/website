*****************************************************************
** Purpose: ICIS-FE&C_CASE_ENFORCEMENTS_CASE_FACILIITES_MERGE
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/14/2025

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data"
global icis_fec_data_path "$raw_data_path/Cleaned/case_downloads"
global modified_data_path "$raw_data_path/Cleaned/Modification"

* Loading in master file
***************************************************************
* Merged file
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear
***************************************************************
* Dropping merge variable to allow for another merge
drop _merge

* Merging datasets 
 merge m:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_facilities_no_duplicates"

// note missing values

* Dropping data that is not merged properly
drop if _merge == 1
drop if _merge == 2

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "merged_case_enforcements_case_facilities.dta"
