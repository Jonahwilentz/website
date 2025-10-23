*****************************************************************
** Purpose: ICIS-AIR_INFORMAL_ACTIONS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/25/2025
*****************************************************************
*-----*  Global Set Up (Optional) *-----* 
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_air_data_path "$raw_data_path/ICIS-AIR_downloads"

*-----*  Load the Dataset (CHANGE TO OWN DATAPATH) *-----* 
import delimited "$icis_air_data_path/ICIS-AIR_INFORMAL_ACTIONS.csv", stringcols(_all) clear

*-----*  Convert string date (MM/DD/YYYY) to Stata date format *-----* 
gen double achieved_date_numeric = date(achieved_date, "MDY")

*-----*  Format the date to display as MM/DD/YYYY (using different format code) *-----* 
format achieved_date_numeric %tdNN/DD/CCYY

*-----*  Replace the original variable with the numeric date *-----* 
drop achieved_date
rename achieved_date_numeric achieved_date

*-----* Script to organize dates chronologically within each pgm_sys_id *-----*
gsort pgm_sys_id achieved_date 
by pgm_sys_id: gen seq_by_date = _n
drop seq_by_date
order pgm_sys_id achieved_date 

*-----* Removing exact row duplicates *-----*
duplicates drop

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save "cleaned_informal_action.dta", replace
