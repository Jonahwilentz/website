*****************************************************************
** Purpose: ICIS-FE&C_ICIS_EPA_INSPECTIONS dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/26/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH) *-----*
import delimited "$icis_fec_data_path/ICIS_FEC_EPA_INSPECTIONS.csv", stringcols(_all) clear

*-----* Loop to convert multiple date variables from string to MM/DD/YYYY format *-----*

local date_vars "actual_begin_date actual_end_date"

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

*-----* Script to organize dates chronologically within each pgm_sys_id *-----*
gsort pgm_sys_id actual_begin_date
by pgm_sys_id: gen seq_by_date = _n
drop seq_by_date
order pgm_sys_id actual_begin_date 
order pgm_sys_id actual_begin_date actual_end_date

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_icis_epa_inspections.dta"
