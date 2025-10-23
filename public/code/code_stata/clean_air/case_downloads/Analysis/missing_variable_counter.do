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

// Commands to import each dataset from the ICIS-FE&C collection and check for missing values

local logfilename "missing_value_check" // This line sets the base name for your log and PDF files

log using "`logfilename'.smcl", replace // Log as SMCL for better formatting

import delimited "$icis_fec_data_path/CASE_VIOLATIONS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_ENFORCEMENT_TYPE.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
    }

import delimited "$icis_fec_data_path/CASE_RELIEF_SOUGHT.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_PENALTIES.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_PRIORITIES.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_LAW_SECTIONS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_DEFENDANTS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_MILESTONES.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_POLLUTANTS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_PROGRAMS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_REGIONAL_DOCKETS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_RELATED_ACTIVITIES.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_ENFORCEMENT_CONCLUSION_POLLUTANTS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_ENFORCEMENT_CONCLUSION_COMPLYING_ACTIONS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/CASE_ENFORCEMENT_CONCLUSION_DOLLARS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/EPA_INFORMAL_ENFORCEMENT_ACTIONS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

import delimited "$icis_fec_data_path/ICIS_FEC_EPA_INSPECTIONS.csv", stringcols(_all) clear
foreach var of varlist _all {
    capture confirm string variable `var'
    if !_rc {
        count if trim(`var') == ""
        display "`var' has " r(N) " empty string values"
    }
    else {
        count if missing(`var')
        display "`var' has " r(N) " numeric missing values"
    }
}

log close

// Translate the SMCL log file directly to PDF
translate "`logfilename'.smcl" "`logfilename'.pdf", replace
