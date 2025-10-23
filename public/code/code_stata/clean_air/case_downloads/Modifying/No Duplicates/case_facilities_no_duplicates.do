*****************************************************************
** Purpose: Dropping duplicates for naics code replication
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/15/2025

* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data"
global icis_fec_data_path "$raw_data_path/Cleaned/case_downloads"
global merged_data_path "$raw_data_path/Merged"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
use "$icis_fec_data_path/cleaned_case_facilities", clear

* dropping duplicates
duplicates drop case_number, force

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_facilities_no_duplicates.dta"
