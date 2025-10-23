*****************************************************************
** Purpose: ICIS-AIR_FORMAL_ACTIONS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/25/2025
*****************************************************************

*-----* Global Set Up (Optional) *-----*
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_air_data_path "$raw_data_path/ICIS-AIR_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_air_data_path/ICIS-AIR_FORMAL_ACTIONS.csv", stringcols(_all) clear

*-----* Convert string date (MM/DD/YYYY) to Stata date format *-----*
gen double settlement_entered_date_numeric = date(settlement_entered_date, "MDY")

*-----* Format the date to display as MM/DD/YYYY (using different format code) *-----*
format settlement_entered_date_numeric %tdNN/DD/CCYY

*-----* Replace the original variable with the numeric date *-----*
drop settlement_entered_date
rename settlement_entered_date_numeric settlement_date

*-----* Script to organize dates chronologically within each pgm_sys_id *-----*
gsort pgm_sys_id settlement_date 
by pgm_sys_id: gen seq_by_date = _n
drop seq_by_date


*-----* Making penalty amount numerical for enhanced data collection *-----*
destring penalty_amount, replace

*-----* Converting a large numerical variable out of scientific notation and adding commas, will help with monetary data readability *-----*
format penalty_amount %15.0gc

*-----* Organizing relevant variables for easier readability *-----*
sort pgm_sys_id
order pgm_sys_id settlement_date 

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_formal_action.dta"


