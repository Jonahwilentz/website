*****************************************************************
** Purpose: ICIS-FE&C_CASE_ENFORCEMENT_CONCLUSIONS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/CASE_ENFORCEMENT_CONCLUSIONS.csv", bindquote(strict) stringcols(_all) maxquotedrows(300) clear

*-----* Loop to make some categorical string variables numerical, this will assist with data exploration *-----*
foreach var in fed_penalty_assessed_amt state_local_penalty_amt sep_amt compliance_action_cost cost_recovery_awarded_amt ///
    {
    destring `var', replace force
}

*-----* Loop to make missing values 0 *-----*
foreach var in fed_penalty_assessed_amt state_local_penalty_amt sep_amt compliance_action_cost cost_recovery_awarded_amt {
    replace `var' = 0 if missing(`var')
}


*-----* Converting large numerical variables out of scientific notation and adding commas, will help with monetary data readability *-----*
format fed_penalty_assessed_amt state_local_penalty_amt sep_amt compliance_action_cost cost_recovery_awarded_amt %15.0gc

*-----*  Convert string date (MM/DD/YYYY) for settlement_lodged_date to Stata date format *-----* 
gen double settlement_lodged_date_numeric = date(settlement_lodged_date, "MDY")

*-----*  Format the date to display as MM/DD/YYYY (using different format code) *-----* 
format settlement_lodged_date_numeric %tdNN/DD/CCYY

*-----*  Replace the original variable with the numeric date *-----* 
drop settlement_lodged_date
rename settlement_lodged_date_numeric settlement_lodged_date

*-----*  Convert string date (MM/DD/YYYY) for settlement_entered_date to Stata date format *-----* 
gen double settlement_entered_date_numeric = date(settlement_entered_date, "MDY")

*-----*  Format the date to display as MM/DD/YYYY (using different format code) *-----* 
format settlement_entered_date_numeric %tdNN/DD/CCYY

*-----*  Replace the original variable with the numeric date *-----* 
drop settlement_entered_date
rename settlement_entered_date_numeric settlement_entered_date

*-----* Making settlement_fy registered in stata as a year *-----*
destring settlement_fy, replace
gen fy_date = yearly(string(settlement_fy), "Y")
format fy_date %ty
drop settlement_fy
rename fy_date settlement_fy

*-----* Script to organize settlement_entered_date chronologically within each case_number *-----*
gsort case_number settlement_entered_date
by case_number: gen seq_by_date = _n
drop seq_by_date
order case_number settlement_entered_date 

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_enforcement_conclusions.dta"
