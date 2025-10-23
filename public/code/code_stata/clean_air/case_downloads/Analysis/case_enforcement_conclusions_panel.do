** Purpose: Case Enforcement Conclusions Panel 
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/7/2025
*****************************************************************
ssc install estout, replace

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global icis_fec_data_path "$raw_data_path/case_downloads"

**************************************************************************
* Table #15
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear
**************************************************************************


////// Generating six graphics for relevant year over year penalty information digestable for the viewer


//.1  Creating script to generate total dollars fined by all facilities per year

* First, creating a total for each individual case
egen total_case_amount = rowtotal(fed_penalty_assessed_amt ///
                                 state_local_penalty_amt ///
                                 sep_amt ///
                                 compliance_action_cost), missing

* Labelling the new variable
label variable total_case_amount "Total penalties and costs per case"

* Now create annual totals by fiscal year
*  Using collapse (creates new dataset with annual totals)
preserve
collapse (sum) annual_total = total_case_amount ///
              (count) case_count = total_case_amount ///
              (mean) avg_case_amount = total_case_amount, by(settlement_fy)

* Labelling variables
label variable annual_total "Total annual penalties and costs"
label variable case_count "Number of cases per year"
label variable avg_case_amount "Average case amount per year"

* Displaying results to make sure we are ont he right track
di "=== ANNUAL TOTALS BY FISCAL YEAR ==="
list settlement_fy annual_total case_count avg_case_amount if settlement_fy >= 2020, separator(0)

* Generating new variable for graph for labeling purposes
gen annual_total_billions = annual_total / 1000000000

* Creating time series graphic

twoway connected annual_total_billions settlement_fy, ///
    title("Total Dollars Fined", size(large)) ///
    xtitle("Year", size(medium)) ///
    ytitle("Dollars (In Billions)", size(medium)) ///
    xlabel(1970(5)2025, angle(45) labsize(small)) ///
    ylabel(0(5)20) /// * Modified line
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)
restore

//.2 Total complaince action cost per year

* Reloading data in

use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

*  Using collapse (creates new dataset with annual totals)
preserve
collapse (sum) annual_total = compliance_action_cost ///
              (count) case_count = compliance_action_cost ///
              (mean) avg_case_amount = compliance_action_cost, by(settlement_fy)
			  
* Generating new variable for graph for labeling purposes
gen annual_total_billions = annual_total / 1000000000

twoway connected annual_total_billions settlement_fy, ///
    title("Total Compliance Cost", size(large)) ///
    xtitle("Year", size(medium)) ///
    ytitle("Compliance Action Cost (Billions)", size(medium)) ///
    xlabel(1970(5)2025, angle(45) labsize(small)) ///
    ylabel(, labsize(small) format(%9.0f)) /// * Modified line - removed extra)
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)
restore


//.3 Total federal penalty assessment cost per year

* Reloading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

*  Using collapse (creates new dataset with annual totals)
preserve
collapse (sum) annual_total = fed_penalty_assessed_amt ///
              (count) case_count = fed_penalty_assessed_amt ///
              (mean) avg_case_amount = fed_penalty_assessed_amt, by(settlement_fy)
			  
* Generating new variable for graph for labeling purposes
gen annual_total_billions = annual_total / 1000000000

twoway connected annual_total_billions settlement_fy, ///
    title("Total Federal Penalty Assessment Amount", size(large)) ///
    xtitle("Year", size(medium)) ///
    ytitle("Compliance Action Cost (Billions)", size(medium)) ///
    xlabel(1970(5)2025, angle(45) labsize(small)) ///
    ylabel(, labsize(small) format(%9.0f)) /// * Modified line - removed extra)
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)
restore

//.4 Total state/local penalty assessment cost per year

* Reloading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

*  Using collapse (creates new dataset with annual totals)
preserve
collapse (sum) annual_total = state_local_penalty_amt ///
              (count) case_count = state_local_penalty_amt ///
              (mean) avg_case_amount = state_local_penalty_amt, by(settlement_fy)
			  
* Generating new variable for graph for labeling purposes
gen annual_total_millions = annual_total / 1000000

twoway connected annual_total_millions settlement_fy, ///
    title("Total State/Local Penalty Assessment Amount", size(large)) ///
    xtitle("Year", size(medium)) ///
    ytitle("Compliance Action Cost (Millions)", size(medium)) ///
    xlabel(1970(5)2025, angle(45) labsize(small)) ///
    ylabel(, labsize(small) format(%9.0f)) /// * Modified line - removed extra)
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)
restore

//.5 Total cost recovery amount per year

* Reloading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

*  Using collapse (creates new dataset with annual totals)
preserve
collapse (sum) annual_total = cost_recovery_awarded_amt ///
              (count) case_count = cost_recovery_awarded_amt ///
              (mean) avg_case_amount = cost_recovery_awarded_amt, by(settlement_fy)
			  
* Generating new variable for graph for labeling purposes
gen annual_total_billions = annual_total / 1000000000

twoway connected annual_total_billions settlement_fy, ///
    title("Total Cost Recovery Awarded Amount", size(large)) ///
    xtitle("Year", size(medium)) ///
    ytitle("Cost Recovery Awarded (Billions)", size(medium)) ///
    xlabel(1970(5)2025, angle(45) labsize(small)) ///
    ylabel(0(.25)1) /// * Modified line
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)
restore

// 6. Overlaying total_fines and complaince over each other because of similarity

* Reloading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear
**************************************************************************

* Create the 'total_case_amount' variable
egen total_case_amount = rowtotal(fed_penalty_assessed_amt ///
                                  state_local_penalty_amt ///
                                  sep_amt ///
                                  compliance_action_cost), missing

label variable total_case_amount "Total penalties and costs per case"

* Prepare the data for graphing: Collapse to annual totals for both series
preserve
collapse (sum) annual_total_overall = total_case_amount ///
                 (sum) annual_compliance_cost = compliance_action_cost, ///
                 by(settlement_fy)

* Generate new variables for graph, scaled to Billions for consistent units
gen annual_total_overall_billions = annual_total_overall / 1000000000
gen annual_compliance_cost_billions = annual_compliance_cost / 1000000000

* Optional: Display results to verify the collapsed data
di "=== ANNUAL TOTALS BY FISCAL YEAR (for selected series) ==="
list settlement_fy annual_total_overall_billions annual_compliance_cost_billions if settlement_fy >= 2000, separator(0)

* Generate the overlaid graph
twoway (connected annual_total_overall_billions settlement_fy, ///
            msymbol(circle) msize(small) lcolor(navy) mcolor(navy) lwidth(medium) legend(label(1 "Total Dollars Fined"))) ///
       (connected annual_compliance_cost_billions settlement_fy, ///
            msymbol(triangle) msize(small) lcolor(maroon) mcolor(maroon) lwidth(medium) legend(label(2 "Total Compliance Cost"))), ///
        title("Comparison of Enforcement Costs Over Time", size(large)) ///
        xtitle("Year", size(medium)) ///
        ytitle("Dollars (In Billions)", size(medium)) ///
        xlabel(1970(5)2025, angle(45) labsize(small)) ///
        ylabel(0(5)20) /// * Adjust Y-axis range as needed based on your data
        graphregion(color(white)) ///
        plotregion(color(white)) ///
        scheme(s1color) ///
        legend(position(southwest) col(1) rows(2)) // Adjust legend position and layout

restore // Return to the original dataset
