** Purpose: Merging case_enforcements and case_law_sections
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/11/2025

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

* Merging two necessary datasets to create graph overlay

* Clearly defining Master set (CHANGE TO OWN DATAPATH)
use "$icis_fec_data_path/cleaned_case_enforcements", clear

* Merging datasets (CHANGE TO OWN DATAPATH)
 merge 1:m case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/case_downloads/cleaned_case_law_sections"
 
// ALL SETS MATCHED (LETS GO)

* Dropping relevant duplicates(per Shimshack request)
duplicates drop case_number law_section_code, force

* Dropping outlier
drop if fiscal_year == 1900

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save "merged_case_enforcements_case_law_setions.dta"
