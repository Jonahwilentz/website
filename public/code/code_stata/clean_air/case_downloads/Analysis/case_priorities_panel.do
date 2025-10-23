** Purpose: Case Priorities Panel Anaylsis
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/22/2025

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"
global modified_data_path "$raw_data_path/Modification"

** Load in dataset (CHANGE TO OWN DATAPATH)
use "$icis_fec_data_path/cleaned_case_priorities.dta", clear

// Creating graphic for most common national/ regional priority that prompted the initiation fo an enforcement aciton


* Preserve original data
preserve

* Keep only the three priority descriptions we want
keep if priority_desc == "Drinking Water - Community Water Systems" | ///
        priority_desc == "Region 08 - Direct Implementation" | ///
        priority_desc == "Wet Weather - Stormwater - Industrial Construction"

* Create frequency counts by priority_desc and fiscal_year
bysort priority_desc fiscal_year: gen count = _N
bysort priority_desc fiscal_year: keep if _n == 1
keep priority_desc fiscal_year count

* Converting string to numeric for the three categories we want
capture encode priority_desc, gen(priority_num)
if _rc != 0 {
    gen priority_num = .
    replace priority_num = 1 if priority_desc == "Drinking Water - Community Water Systems"
    replace priority_num = 2 if priority_desc == "Region 08 - Direct Implementation"  
    replace priority_num = 3 if priority_desc == "Wet Weather - Stormwater - Industrial Construction"
}

* Get the unique numeric values
levelsof priority_num, local(priority_nums)

* Loop through numeric codes
foreach num of local priority_nums {
    
    * Get the string label for titles
    local priority_label : label (priority_num) `num'
    if "`priority_label'" == "" {
        if `num' == 1 local priority_label "Drinking Water - Community Water Systems"
        if `num' == 2 local priority_label "Region 08 - Direct Implementation"  
        if `num' == 3 local priority_label "Wet Weather - Stormwater - Industrial Construction"
    }
    
    * Create the plot using the count variable we created
    twoway (line count fiscal_year if priority_num == `num', ///
        lcolor(navy) lwidth(medium)) ///
        (scatter count fiscal_year if priority_num == `num', ///
        mcolor(navy) msize(medium)), ///
        title("`priority_label'", size(medium)) ///
        xtitle("Fiscal Year") ///
        ytitle("Count") ///
        legend(off) ///
        graphregion(color(white)) ///
        plotregion(color(white)) ///
        name(ts_plot`num', replace)
    
    * Pause to view the graph
    pause on
    pause
}

* Optional: Combine all graphs 
capture graph combine ts_plot1 ts_plot2 ts_plot3, ///
    title("Time Series by Priority Description") ///
    graphregion(color(white)) ///
    name(combined_ts, replace)

if _rc != 0 {
    display "Note: Could not combine all graphs. Some priority categories may not have data."
}

* Restore original data
restore
