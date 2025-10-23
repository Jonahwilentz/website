** Purpose: Merging CAA merged sections with CAA case_facilities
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
use "$merged_data_path/CAA_merged_case_enforcements_case_law_sections", clear


 merge 1:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_facilities_no_duplicates"
 
*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save "CAA_merged_case_enforcements_case_facilities.dta"
