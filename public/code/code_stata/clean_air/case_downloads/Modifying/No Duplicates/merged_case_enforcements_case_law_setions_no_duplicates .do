*****************************************************************
** Purpose: Non duplicates for merged case enforcements and case law sections
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/23/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global modified_data_path "$raw_data_path/Modification"

* Clearly defining Master set (CHANGE TO OWN DATAPATH)
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear

*-----* Organizing case_number, informative and common character across all datasets, to be easily identified *-----*
sort case_number
order case_number 

* Define the variables to combine
local vars "rank_order statute_code law_section_code law_section_desc"

* Looping variables to combine
foreach var of local vars {
    by case_number: gen combined_`var' = `var'[1] if _n == 1
    by case_number: replace combined_`var' = combined_`var'[_n-1] + "; " + `var' if _n > 1
}
* Dropping unnecessary variables
drop rank_order statute_code law_section_code law_section_desc

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save "merged_case_enforcements_case_law_setions_no_duplicates.dta"
