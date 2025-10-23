*****************************************************************
** Purpose: ICIS-AIR_FACILITIES dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/23/2025
*****************************************************************
ssc install estout, replace

*-----* Global Set Up (Optional) *-----*
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_air_data_path "$raw_data_path/ICIS-AIR_downloads" 
global log_path "$class_path/logs"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_air_data_path/ICIS-AIR_Facilities", stringcols(_all) clear

*-----* Organizing relevant variables for easier readability *-----*
sort pgm_sys_id 
order pgm_sys_id registry_id facility_name naics_codes sic_codes state county_name city zip_code street_address epa_region

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_facilities.dta"
