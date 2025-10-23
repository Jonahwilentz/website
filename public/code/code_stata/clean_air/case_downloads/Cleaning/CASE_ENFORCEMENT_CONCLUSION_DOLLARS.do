*****************************************************************
** Purpose: ICIS-FE&C_CASE_ENFORCEMENT_CONCLUSION_DOLLARS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/CASE_ENFORCEMENT_CONCLUSION_DOLLARS.csv", stringcols(_all) clear

*-----* Loop to make some categorical string variables numerical, this will assist with data exploration *-----*
foreach var in state_local_penalty_amt cost_recovery_amt fed_penalty compliance_action_cost sep_cost ///
    penalty_collected_amt {
    destring `var', replace force
}

*-----* Converting missing values of numerics to 0 *-----*
foreach var in state_local_penalty_amt sep_cost penalty_collected_amt{
    replace `var' = 0 if missing(`var')
}

*-----* Converting large numerical variables out of scientific notation and adding commas, will help with monetary data readability *-----*
format state_local_penalty_amt cost_recovery_amt fed_penalty compliance_action_cost sep_cost %15.0gc

*-----* Organizing case_number, informative and common character across all datasets, to be easily identified *-----*
sort case_number
order case_number 

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_case_enforcement_conclusion_conclusion_dollars.dta"
