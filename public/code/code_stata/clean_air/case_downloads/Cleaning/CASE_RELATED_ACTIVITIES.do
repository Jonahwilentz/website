*****************************************************************
** Purpose: ICIS-FE&C_CASE_RELATED_ACTIVITIES dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/CASE_RELATED_ACTIVITIES.csv", stringcols(_all) clear

*-----*  Convert string date (MM/DD/YYYY) to Stata date format *-----* 
gen double activity_status_date_numeric = date(activity_status_date, "MDY")

*-----*  Format the date to display as MM/DD/YYYY (using different format code) *-----* 
format activity_status_date_numeric %tdNN/DD/CCYY

*-----*  Replace the original variable with the numeric date *-----* 
drop activity_status_date
rename activity_status_date_numeric activity_status_date

*-----* Script to organize dates chronologically within each case_number *-----*
gsort case_number activity_status_date
by case_number: gen seq_by_date = _n
drop seq_by_date
order case_number activity_status_date

*-----* Removing exact row duplicates *-----*
duplicates drop

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_related_activities.dta"
