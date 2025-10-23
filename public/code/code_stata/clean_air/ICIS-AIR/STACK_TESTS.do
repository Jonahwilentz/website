*****************************************************************
** Purpose: ICIS-AIR_STACK_TESTS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/25/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_air_data_path "$raw_data_path/ICIS-AIR_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_air_data_path/ICIS-AIR_STACK_TESTS.csv", stringcols(_all) clear

*-----* Convert string date (MM/DD/YYYY) to Stata date format *-----*
gen double actual_end_date_numeric = date(actual_end_date, "MDY")

*-----* Format the date to display as MM/DD/YYYY (using different format code) *-----*
format actual_end_date_numeric %tdNN/DD/CCYY

*-----* Replace the original variable with the numeric date *-----*
drop actual_end_date
rename actual_end_date_numeric actual_end_date

*-----* Script to organize dates chronologically within each pgm_sys_id *-----*
gsort pgm_sys_id actual_end_date
by pgm_sys_id: gen seq_by_date = _n
drop seq_by_date


*-----* Organizing relevant variables for easier readability *-----*
sort pgm_sys_id
order pgm_sys_id actual_end_date activity_id  air_stack_test_status_code air_stack_test_status_desc state_epa_flag pollutant_codes 

*-----* Deleting variable with no values *-----*
drop pollutant_descs

*-----* Renaming incorrect variable name *-----*
rename pollutant_codes pollutant_descs

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_stack_tests.dta"
