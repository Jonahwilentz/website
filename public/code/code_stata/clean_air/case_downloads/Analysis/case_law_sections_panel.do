** Purpose: Case Law Sections Panel
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/7/2025
*****************************************************************
ssc install estout, replace

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global modified_data_path "$raw_data_path/Modification"

***************************************************************
* Table #1/#7
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear
***************************************************************

// 1. Total year over year analysis of all law enforcements over time 
preserve
contract fiscal_year 
graph twoway connected _freq fiscal_year, ///
    title("Total Case Numbers by Fiscal Year") /// 
    xtitle("Fiscal Year") /// 
    ytitle("Number of Cases") ///
    xlabel(1970(5)2025, angle(45)) ///
    ylabel(, labsize(small) format(%9.0f)) ///
    msize(small) ///
    msymbol(circle) ///
    mcolor(navy) ///
    lwidth(medium) ///
    lcolor(2019)
restore

// 2. Individual year over year analysis of specific law enforcements over time

* Creating loop for case information for different statute_codes

* Enable pause functionality to observe each graph separately
pause on

* Define the list of statute codes
local statutes "CAA CERCLA CWA EPCRA FIFRA RCRA SDWA TSCA"

* Loop through each statute code
foreach statute in `statutes' {
    preserve
    keep if statute_code == "`statute'"
    contract fiscal_year // Changed from 'year'
    graph twoway connected _freq fiscal_year, /// // Changed from 'year'
        title("Case Numbers by Fiscal Year - `statute'") /// // Changed from 'Year'
        xtitle("Fiscal Year") /// // Changed from 'Year'
        ytitle("Number of Cases") ///
        xlabel(1970(5)2025, angle(45)) ///
        ylabel(, labsize(small) format(%9.0f)) ///
        msize(small) ///
        msymbol(circle) ///
        mcolor(navy) ///
        lwidth(medium) ///
        lcolor(navy)

    * Pause to observe the graph
    display "Displaying graph for `statute' - Press q + enter in the stata command window to continue to next statute..."
    pause
    restore
}

// 3. Clean Air Act year over year analysis without 2006 (to view years besides 2006, it is too jumbled in 2006)

* Reloading data in
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear

* Creating time series graph
keep if fiscal_year != 2006 // Changed from 'year'
keep if statute_code == "CAA"
preserve
contract fiscal_year // Changed from 'year'
graph twoway connected _freq fiscal_year, /// // Changed from 'year'
    title("Case Numbers by Fiscal Year - CAA without 2006") /// // Changed from 'Year'
    xtitle("Fiscal Year") /// // Changed from 'Year'
    ytitle("Number of Cases") ///
    xlabel(1970(5)2025, angle(45)) ///
    ylabel(, labsize(small) format(%9.0f)) ///
    msize(small) ///
    msymbol(circle) ///
    mcolor(navy) ///
    lwidth(medium) ///
    lcolor(2019)
restore

// 3. All law enforcements per month to compare if enforcements are more common over certain months

* Reloading data in
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear

* Pulling month out of case_status_date
gen month = month(case_status_date)

* Defining months
label define month_labels 1 "Jan" 2 "Feb" 3 "Mar" 4 "Apr" 5 "May" 6 "Jun" ///
                            7 "Jul" 8 "Aug" 9 "Sep" 10 "Oct" 11 "Nov" 12 "Dec"
label values month month_labels

* Creating bar graph
contract month, freq(case_frequency)
graph bar case_frequency, over(month) ///
    title("Case Frequency by Month") ///
    ytitle("Number of Cases") ///
    bar(1, color(navy))
