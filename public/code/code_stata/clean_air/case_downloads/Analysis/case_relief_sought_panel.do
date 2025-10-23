** Purpose: Case Relief Sought Panel Anaylsis
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/21/2025

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"
global modified_data_path "$raw_data_path/Modification"

// Merging datasets

* Clearly defining Master set
use "$modified_data_path/merged_case_enforcements_case_law_sections.dta", clear


* Dropping _merge variable
drop _merge

* Merging datasets
merge m:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_relief_sought_no_duplicates"

** Dropping 110,695 _merge = 1(relief sought has limited variables, this is not worrisome) variables that did not match

drop if _merge == 1


// Relief Sought Trends Analysis: Writing a loop to graph Year over Year trends of INJ (injunction) and PEN (penalty), the two highest types of relief sought by a significant margin
* Define the relief type codes to analyze
local combined_relief_codes "INJ PEN"

* Create indicator variables for each relief code
foreach code of local combined_relief_codes {
    gen has_`code' = 0
    replace has_`code' = 1 if strpos(combined_relief_codes, "`code'") > 0
    label var has_`code' "Has relief `code'"
}

* Create summary statistics by fiscal_year
preserve
collapse (sum) has_*, by(fiscal_year) // Changed from 'year'

* Label the collapsed variables
foreach code of local enf_type_codes { // Note: This loop still refers to 'enf_type_codes'. If you meant 'combined_relief_codes', please adjust.
    label var has_`code' "Total relief `code'"
}

// Define locals for the loop
local variables "has_INJ has_PEN"
local colors "blue blue"
local patterns "solid solid"
local codes "INJ PEN"

// Loop through each enforcement code
local i = 1
foreach var of local variables {
    local color : word `i' of `colors'
    local pattern : word `i' of `patterns'
    local code : word `i' of `codes'

    twoway (line `var' fiscal_year, lcolor(`color') lpattern(`pattern') lwidth(thick)), /// // Changed from 'year'
    title("Relief Code `code' Trends Over Time") /// // Changed title to reflect "Relief Code"
    subtitle("Total number of facilities with `code' relief sought") /// // Changed subtitle to reflect "relief sought"
    ytitle("Total Number of Facilities", margin(l=0 r=5 t=0 b=0)) ///
    xtitle("Fiscal Year") /// // Changed from 'Year'
    xlabel(1970(5)2030) ///
    plotregion(margin(l=2 r=2 t=2 b=2)) ///
    graphregion(margin(l=2 r=2 t=2 b=2)) ///
    scheme(s2color)

    pause on
    pause
    local i = `i' + 1
}

restore
