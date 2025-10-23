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
import delimited "$icis_air_data_path/ICIS-AIR_VIOLATION_HISTORY.csv", stringcols(_all) clear

*-----* Loop to convert multiple date variables from string to MM/DD/YYYY format *-----*

local date_vars "earliest_frv_determ_date hpv_dayzero_date hpv_resolved_date dscv_pathway_date nftc_pathway_date"

foreach date_var of local date_vars {
    capture confirm string variable `date_var'
    if !_rc {
        gen double `date_var'_numeric = date(`date_var', "MDY")
        format `date_var'_numeric %tdNN/DD/CCYY
        drop `date_var'
        rename `date_var'_numeric `date_var'
        display "Converted date variable: `date_var'"
    }
    else {
        capture confirm variable `date_var'
        if !_rc {
            display "Variable `date_var' exists but is not string - skipped"
        }
        else {
            display "Variable `date_var' does not exist in dataset - skipped"
        }
    }
}

*-----* Organizing relevant variables for easier readability *-----*
sort pgm_sys_id
order pgm_sys_id earliest_frv_determ_date hpv_dayzero_date hpv_resolved_date dscv_pathway_date nftc_pathway_date
	
*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_air_violation_history.dta"

