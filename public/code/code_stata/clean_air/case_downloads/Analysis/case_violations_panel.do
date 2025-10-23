** Purpose: Case Violations Panel Anaylsis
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
 merge m:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_violations_no_duplicates"

 ** note 73,529 variables not available
 
drop if _merge == 1
 
bysort combined_violation_codes (combined_violation_codes): gen count = _N
bysort combined_violation_desc (combined_violation_desc): gen freq = _N 
 

// Violation Code Trends Analysis: Year over Year comparison of two highest violation codes PRMTVL and REP (violation of a permit requirement and violation of reporting requirements, respectively)

* Define the violation codes to analyze
local violation_codes "PRMTVL REP"

* Create indicator variables for each violation code
foreach code of local violation_codes {
    gen has_`code' = 0
    replace has_`code' = 1 if strpos(combined_violation_codes, "`code'") > 0
    label var has_`code' "Has `code' violation"
}

* Create summary statistics by year
preserve
collapse (sum) has_*, by(fiscal_year)

* Keep as totals (no conversion needed)
foreach code of local violation_codes {
    label var has_`code' "Total `code' violations"
}


* Create line plots for trends
twoway (line has_PRMTVL fiscal_year, lcolor(orange) lpattern(dash_dot) lwidth(thick)) /// 
(line has_REP fiscal_year, lcolor(purple) lpattern(longdash) lwidth(thick)), /// 
title("Violation Code Trends Over Time") /// 
subtitle("Total number of facilities with each violation type") /// 
ytitle("Total Number of Facilities", margin(l=15 r=0 t=20 b=20)) /// 
xtitle("Year") /// 
xlabel(1970(5)2030) /// 
yscale(range(0 2000)) ylabel(0(500)2000) /// 
legend(label(1 "PRMTVL") label(2 "REP") /// 
position(6) rows(1) size(medium)) /// 
scheme(s2color)

restore

* Display summary statistics
di "Summary of Violation Trends:"
di "=============================="
tabstat has_*, by(fiscal_year) stat(sum) format(%9.0f)
