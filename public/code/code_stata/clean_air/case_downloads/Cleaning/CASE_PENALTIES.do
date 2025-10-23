*****************************************************************
** Purpose: ICIS-FE&C_CASE_PENALTIES dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/CASE_PENALTIES.csv", stringcols(_all) clear

*-----* Loop to make some categorical string variables numerical, this will assist with data exploration *-----*
foreach var in fed_penalty st_lcl_penalty total_sep compliance_action_cost ///
    federal_cost_recovery_amt state_local_cost_recovery_amt penalty_collected_amt {
    destring `var', replace force
}

*-----* Converting missing values of numerics to 0 *-----*
foreach var in federal_cost_recovery_amt state_local_cost_recovery_amt {
    replace `var' = 0 if missing(`var')
}

*-----* Organizing case_number, informative and common character across all datasets, to be easily identified *-----*
sort case_number
order case_number 

*-----* Converting large numerical variables out of scientific notation and adding commas, will help with monetary data readability *-----*
format fed_penalty st_lcl_penalty total_sep compliance_action_cost ///
    federal_cost_recovery_amt state_local_cost_recovery_amt penalty_collected_amt %15.0gc


*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_penalties.dta"

