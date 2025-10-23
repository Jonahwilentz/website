** Purpose: FRS NAICS code Panel 
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/23/2025
*****************************************************************

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global merged_data_path "$raw_data_path/Modification"

*************************************************************
* Table #1/#8
use "$merged_data_path/merged_case_enforcements_case_facilities", clear
*************************************************************

* Dropping former merge variable to be able to merge
drop _merge

* Merging datasets 
 merge m:1 registry_id using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/FRS/frs_naics_code"
 
 drop if _merge == 1
 drop if _merge == 2

 // note common values... could not figure out why they were showing up
