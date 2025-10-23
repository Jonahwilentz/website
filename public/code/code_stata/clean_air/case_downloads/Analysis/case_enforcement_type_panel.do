** Purpose: Case Enforcement Type Panel Anaylsis
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/21/2025

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global modified_data_path "$raw_data_path/Modification"

***************************************************************
* Table #1/#7
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear
***************************************************************


* Dropping _merge variable
drop _merge

* Merging datasets
merge m:1 case_number using "$raw_data_path/No Duplicates/case_enforcement_type_no_duplicates"

** Dropping 36 variables that did not match

drop if _merge == 1
drop if _merge == 2


// Enforcement Type Trends Analysis: Observing year over year trends of enforcement codes relevant to research work done (309A = CWA; 325 = EPCRA; 1414G2 = SDWA; 113D1 = CAA). Created four graphs to represent this

* Define the enforcement codes to analyze
local enf_type_codes "309A 325 1414G2 113D1"

* Create indicator variables for each enforcement code
foreach code of local enf_type_codes {
    gen has_`code' = 0
    replace has_`code' = 1 if strpos(combined_enf_type_codes, "`code'") > 0
    label var has_`code' "Has `code' violation"
}

* Create summary statistics by fiscal_year
preserve
collapse (sum) has_*, by(fiscal_year) // Changed from 'year'

* Keep as totals (no conversion needed)
foreach code of local violation_codes {
    label var has_`code' "Total `code' violation"
}

// Define locals for the loop
local variables "has_309A has_325 has_1414G2 has_113D1"
local colors "blue blue blue blue"
local patterns "solid solid solid solid"
local codes "309A 325 1414G2 113D1"

// Loop through each violation code
local i = 1
foreach var of local variables {
    local color : word `i' of `colors'
    local pattern : word `i' of `patterns'
    local code : word `i' of `codes'

    twoway (line `var' fiscal_year, lcolor(`color') lpattern(`pattern') lwidth(thick)), /// // Changed from 'year'
    title("Enforcement Code `code' Trends Over Time") ///
    subtitle("Total number of facilities with `code' enforcements") ///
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
