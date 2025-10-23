*****************************************************************
** Purpose: ICIS-FE&C_CASE_ENFORCEMENTS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH), accomodating for commas in csv file *-----*
import delimited "$icis_fec_data_path/CASE_ENFORCEMENTS.csv", bindquote(strict) stringcols(_all) maxquotedrows(300) clear

*-----* Loop to make some categorical string variables numerical, this will assist with data exploration *-----*
foreach var in total_penalty_assessed_amt total_cost_recovery_amt total_comp_action_amt ///
    {
    destring `var', replace force
}

*-----* Converting large numerical variables out of scientific notation and adding commas, will help with monetary data readability *-----*
format total_penalty_assessed_amt total_cost_recovery_amt total_comp_action_amt %15.0gc

*-----* Converting missing values of numerics to 0 *-----*
foreach var in total_penalty_assessed_amt total_cost_recovery_amt total_comp_action_amt {
    replace `var' = 0 if missing(`var')
}

*-----*  Convert string date (MM/DD/YYYY) for activity status date to Stata date format *-----* 
gen double activity_status_date_numeric = date(activity_status_date, "MDY")

*-----*  Format the date to display as MM/DD/YYYY (using different format code) *-----* 
format activity_status_date_numeric %tdNN/DD/CCYY

*-----*  Replace the original variable with the numeric date *-----* 
drop activity_status_date
rename activity_status_date_numeric activity_status_date

*-----*  Convert string date (MM/DD/YYYY) for case_status_date to Stata date format *-----* 
gen double case_status_date_numeric = date(case_status_date, "MDY")

*-----*  Format the date to display as MM/DD/YYYY (using different format code) *-----* 
format case_status_date_numeric %tdNN/DD/CCYY

*-----*  Replace the original variable with the numeric date *-----* 
drop case_status_date
rename case_status_date_numeric case_status_date

*-----* Making fiscal year registered in stata as a year *-----*
destring fiscal_year, replace
gen fy_date = yearly(string(fiscal_year), "Y")
format fy_date %ty
drop fiscal_year
rename fy_date fiscal_year

*-----* Script to organize case_status_date chronologically within each case_number *-----*
gsort case_number activity_status_date
by case_number: gen seq_by_date = _n
drop seq_by_date
order case_number case_status_date 

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_enforcements.dta"
