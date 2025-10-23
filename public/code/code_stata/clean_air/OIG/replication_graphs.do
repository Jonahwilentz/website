*****************************************************************
** Purpose: Replications OIG Panel 
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/24/2025
*****************************************************************
ssc install estout, replace

** Turn off "more" functin for pausing
set more off

pause on

** Creating globals for ease of data collection
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Cleaned"
global icis_air_data_path "$raw_data_path/ICIS-AIR"
global icis_fec_data_path "$raw_data_path/case_downloads"
global modified_data_path "$raw_data_path/Modification"

************************************************************************** 
* FIGURE 1: NUMBER OF ENFORCEMENT ACTIONS WITH MONETARY VALUE (PEN RELIEF)

* Loading master dataset in
use "$modified_data_path/merged_case_enforcements_case_law_sections.dta", clear

* Dropping _merge variable from previous merged set
drop _merge

* Merging with using dataset
merge m:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_relief_sought_no_duplicates"

** Dropping 110,695 variables (relief sought has limited variables, this is not worrisome) variables that did not match
drop if _merge == 1

// Penalty Relief Analysis (PEN only)
* Create indicator variable for penalty relief
gen has_PEN = 0
replace has_PEN = 1 if strpos(combined_relief_codes, "PEN") > 0
label var has_PEN "Has penalty relief"

* Create summary statistics by fiscal_year
preserve
collapse (sum) has_PEN, by(fiscal_year)

* Restrict to years up to 2018
keep if fiscal_year <= 2018

* Label the collapsed variable
label var has_PEN "Total penalty relief cases"

* Create the penalty relief trend graph with special marker for 2006
twoway (line has_PEN fiscal_year, lcolor(blue) lpattern(solid) lwidth(thick)) ///
       (scatter has_PEN fiscal_year if fiscal_year == 2006, mcolor(red) msize(large) msymbol(circle)), ///
    title("Penalty Relief Trends Over Time") ///
    subtitle("Total number of relief sought by penalty (through 2018)") ///
    ytitle("Total Number of Penalties", margin(l=0 r=5 t=0 b=0)) ///
    xtitle("Fiscal Year") ///
    xlabel(1973(5)2018) ///
    legend(label(1 "Penalty Relief Trend") label(2 "2006 Value") position(6) rows(1)) ///
    plotregion(margin(l=2 r=2 t=2 b=2)) ///
    graphregion(margin(l=2 r=2 t=2 b=2)) ///
    scheme(s2color)

pause

restore

************************************************************************** 
* TABLE 1: Summary of EPA trends for inspections, case initiations, and case conclusions
*** TOP GRAPH, Summary of Inspections per year

* Loading data in
use "$icis_fec_data_path/cleaned_icis_epa_inspections", clear

* Extract year from actual_begin_date
gen inspection_year = year(actual_begin_date)

* Count inspections by year
preserve
collapse (count) inspections = actual_begin_date, by(inspection_year)

* Restrict to years between 2007 and 2018
keep if inrange(inspection_year, 2007, 2018)

* Plot time series graph
twoway connected inspections inspection_year, ///
    title("EPA Inspections Over Time", size(large)) ///
    xtitle("Year", size(medium)) ///
    ytitle("Number of Inspections", size(medium)) ///
    xlabel(2007(1)2018, angle(45) labsize(small)) ///
    ylabel(6000(1000)14000, labsize(small) format(%9.0f)) ///
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)

pause

restore

*** MIDDLE GRAPH, Case Initiation Trends
* Loading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

* Extract year from settlement_entered_date
gen settlement_year = year(settlement_entered_date)

* Create a dummy variable to count
gen one = 1

* Count settlements by year using a numeric count variable
preserve
collapse (sum) settlements = one, by(settlement_year)

* Keep only years 2007 to 2018
keep if inrange(settlement_year, 2007, 2018)

* Make readable numeric counts
format settlements %9.0g

* Plot time series graph
twoway connected settlements settlement_year, ///
    title("Case Initiations Over Time", size(large)) ///
    xtitle("Fiscal Year", size(medium)) ///
    ytitle("Number of Initiations", size(medium)) ///
    xlabel(2007(1)2018, angle(45) labsize(small)) ///
	ylabel(2000(500)4500, labsize(small) format(%9.0f)) ///
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)

pause

restore

*** BOTTOM GRAPH, Case Conclusion Trends
* Loading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

* Create a dummy variable to count
gen one = 1

* Count settlements by fiscal year
preserve
collapse (sum) settlements = one, by(settlement_fy)

* Keep only years 2007 to 2018
keep if inrange(settlement_fy, 2007, 2018)

* Make readable numeric counts
format settlements %9.0g

* Plot time series with auto-scaled numeric y-axis
twoway connected settlements settlement_fy, ///
    title("Case Conclusions Over Time", size(large)) ///
    xtitle("Fiscal Year", size(medium)) ///
    ytitle("Number of Conclusions", size(medium)) ///
    xlabel(2007(1)2018, angle(45) labsize(small)) ///
    ylabel(2000(500)4500, labsize(small) format(%9.0f)) ///
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)

pause
	
restore


************************************************************************** 
* FIGURE 2: Total EPA Inspections (Bar Graph)
* Loading data in
use "$icis_fec_data_path/cleaned_icis_epa_inspections", clear

* Extract year from actual_begin_date
gen inspection_year = year(actual_begin_date)

* Count inspections by year
preserve
collapse (count) inspections = actual_begin_date, by(inspection_year)

* Keep only years 2007 to 2018
keep if inrange(inspection_year, 2006, 2018)

* Plot bar graph
graph bar inspections, ///
    over(inspection_year, label(angle(45) labsize(small))) /// 
    title("EPA Inspections Over Time", size(large)) ///
    note("						Fiscal Years", size(medium)) /// Bar graphs do not allow xtitle combined with "over" command. Have to manually create x axis label
    ytitle("Number of Inspections", size(medium)) ///
    bar(1, fcolor(navy) lcolor(navy)) /// 
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)

pause

restore

************************************************************************** 
* FIGURE 3: Total EPA enforcement case initiations (Bar Graph)
* Loading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

* Extract year from settlement_entered_date
gen initiation_year = year(settlement_entered_date)

* Create a dummy variable to count
gen one = 1

* Count initiations by year
preserve
collapse (sum) initiation = one, by(initiation_year)

* Keep only years 2006 to 2018
keep if inrange(initiation_year, 2006, 2018)

* Make readable numeric counts
format initiation %9.0g

* Plot bar graph
graph bar initiation, ///
    over(initiation_year, label(angle(45) labsize(small))) ///
    title("EPA Enforcement Case Initiations Over Time", size(large)) ///
    note("						Fiscal Years", size(medium)) /// Bar graphs do not allow xtitle combined with "over" command. Have to manually create x axis label
    ytitle("Number of Case Initiations", size(medium)) ///
	ylabel(0(1000)7000, labsize(small)) ///
    bar(1, fcolor(navy) lcolor(navy)) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)

restore

	
************************************************************************** 
* FIGURE 4: TOTAL EPA CASE CONCLUSIONS
* Loading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

* Keep only the enforcement conclusion action codes and activity type code we want
keep if (enf_conclusion_action_code == "APO" | ///
         enf_conclusion_action_code == "ACO") 

* Restrict to years 2006-2018
keep if settlement_fy >= 2006 & settlement_fy <= 2018

* Create a unified action type variable
gen action_type = ""
replace action_type = "APO" if enf_conclusion_action_code == "APO"
replace action_type = "ACO" if enf_conclusion_action_code == "ACO"

* Create frequency counts by action_type and settlement_fy
bysort action_type settlement_fy: gen count = _N
bysort action_type settlement_fy: keep if _n == 1
keep action_type settlement_fy count

* Reshape data for time series plotting
reshape wide count, i(settlement_fy) j(action_type) string

* Rename variables for cleaner labels
rename countAPO apo_count
rename countACO aco_count

* Replace missing values with 0 (years where no actions occurred)
foreach var in apo_count aco_count  {
    replace `var' = 0 if missing(`var')
}

* Create the time series
twoway (line apo_count settlement_fy, lcolor(blue) lwidth(thick) yaxis(1)) ///
       (line aco_count settlement_fy, lcolor(green) lwidth(thick) yaxis(1)), ///
       title("Total EPA Enforcement Case Initiations", size(large)) ///
       subtitle("APO and ACO Actions by Settlement Fiscal Year (2006-2018)", size(medium)) ///
       xlabel(2006(2)2018, angle(0) labsize(medium)) ///
       ylabel(0(1000)5000, axis(1) format(%9.0f) labsize(medium)) ///
       legend(label(1 "Final Administrative Penalty Orders") ///
              label(2 "Administrative Compliance Orders") ///
              position(11) rows(2) size(medium) region(lcolor(none))) ///
       xtitle("Settlement Fiscal Year", size(medium)) ///
       ytitle("Number of Administrative Initiations", axis(1) size(medium)) ///
       graphregion(color(white) margin(medium)) ///
       plotregion(color(white) margin(medium)) ///
       xsize(10) ysize(6)

pause



	
************************************************************************** 
* FIGURE 5: Total EPA enforcement case conclusions
* Loading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

* Create a dummy variable to count
gen one = 1

* Count settlements by fiscal year
preserve
collapse (sum) conclusions = one, by(settlement_fy)

* Keep only years 2006 to 2018
keep if inrange(settlement_fy, 2006, 2018)

* Make readable numeric counts
format conclusions %9.0g

* Plot bar graph
graph bar conclusions, ///
    over(settlement_fy, label(angle(45) labsize(small))) ///
    title("Total EPA Case Conclusions Over Time", size(large)) ///
	note("						Fiscal Years", size(medium)) /// Bar graphs do not allow xtitle combined with "over" command. Have to manually create x axis label
    ytitle("Number of Conclusions", size(medium)) ///
    ylabel(0(1000)7000, labsize(small) format(%9.0f)) ///
    bar(1, fcolor(navy) lcolor(navy)) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color) // No /// here if it's the last option

pause

restore

************************************************************************** 
* FIGURE 6: TOTAL EPA CASE CONCLUSIONS
* Loading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

* Preserve original data
preserve

* Extract year from settlement_entered_date
gen settlement_year = year(settlement_entered_date)

* Keep only the enforcement conclusion action codes and activity type code we want
keep if (enf_conclusion_action_code == "APO" | ///
         enf_conclusion_action_code == "ACO") | ///
         activity_type_code == "JDC"

* Restrict to years 2006-2018
keep if settlement_year >= 2006 & settlement_year <= 2018

* Create a unified action type variable
gen action_type = ""
replace action_type = "APO" if enf_conclusion_action_code == "APO"
replace action_type = "ACO" if enf_conclusion_action_code == "ACO"  
replace action_type = "JDC" if activity_type_code == "JDC"

* Create frequency counts by action_type and settlement_year
bysort action_type settlement_year: gen count = _N
bysort action_type settlement_year: keep if _n == 1
keep action_type settlement_year count

* Reshape data for time series plotting
reshape wide count, i(settlement_year) j(action_type) string

* Rename variables for cleaner labels
rename countAPO apo_count
rename countACO aco_count
rename countJDC jdc_count

* Replace missing values with 0 
foreach var in apo_count aco_count jdc_count {
    replace `var' = 0 if missing(`var')
}

* Create the dual y-axis graph
twoway (line apo_count settlement_year, lcolor(blue) lwidth(thick) yaxis(1)) ///
       (line aco_count settlement_year, lcolor(green) lwidth(thick) yaxis(1)) ///
       (line jdc_count settlement_year, lcolor(orange) lwidth(thick) yaxis(2)), /// graph is yellow for OIG, but it looks terrible so that is why it is orange
       title("EPA Enforcement Case Conclusions", size(large)) ///
       xlabel(2006(1)2018, angle(0) labsize(medium)) ///
       ylabel(0(1000)5000, axis(1) format(%9.0f) labsize(medium)) ///
       ylabel(0(50)300, axis(2) format(%9.0f) labsize(medium)) ///
       legend(label(1 "Final Administrative Penalty Orders") ///
              label(2 "Administrative Compliance Orders") ///
              label(3 "Civil Judicial Conclusions") ///
              position(11) rows(3) size(medium) region(lcolor(none))) ///
       xtitle("Fiscal Years", size(medium)) ///
       ytitle("Number of Administrative Conclusions", axis(1) size(medium)) ///
       ytitle("Number of Civil Judicial Conclusions", axis(2) size(medium) orientation(rvertical)) ///
       graphregion(color(white) margin(medium)) ///
       plotregion(color(white) margin(medium)) ///
       xsize(10) ysize(6)

pause

* Restore original data
restore



************************************************************************** 
* TABLE 2: Summary of EPA enforcement results with recorded monetary value

*** TOP LEFT GRAPH, INJ relief analysis
* Loading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear


* Create indicator variable for injunctive relief
gen has_inj = 0
replace has_inj = 1 if compliance_action_cost > 0
label var has_inj "Has injunctive relief"

* Create summary statistics by fiscal_year
preserve
collapse (sum) has_inj, by(settlement_fy)

* Restrict to years between 2007 and 2018
keep if settlement_fy >= 2007 & settlement_fy <= 2018

* Label the collapsed variable
label var has_inj "Total inj relief cases"

* Create the injunctive relief trend graph with special marker for 2006
twoway (line has_inj settlement_fy, lcolor(blue) lpattern(solid) lwidth(thick)), ///
    title("INJ Relief Trends Over Time", size(medium)) ///
    subtitle("Total number of relief sought by injunctions (through 2018)", size(small)) ///
    ytitle("Total Number of Injunctions") ///
    xtitle("Fiscal Years") ///
    xlabel(2006(2)2018, labsize(small)) ///
    legend(label(1 "INJ Relief Trend") position(6) rows(1)) ///
    scheme(s2color)

pause

restore


*** MIDDLE LEFT GRAPH: Combined Penalty Assessments Over Time
// Load Master dataset
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

// Create indicator for any nonzero penalty (state OR federal) while not including missing values
gen has_any_penalty = ///
    (!missing(state_local_penalty_amt) & state_local_penalty_amt > 0) | ///
    (!missing(fed_penalty_assessed_amt) & fed_penalty_assessed_amt > 0)


// Summarize number of cases with any penalty per fiscal year
preserve
collapse (sum) has_any_penalty, by(settlement_fy)

* Restrict to years between 2007 and 2018
keep if settlement_fy >= 2007 & settlement_fy <= 2018

// Label variable
label var has_any_penalty "Any Penalty (State or Federal)"

// Plot trend
twoway ///
    (line has_any_penalty settlement_fy, lcolor(navy) lpattern(solid) lwidth(thick)), ///
    title("Total Penalty Assessments Over Time") ///
    subtitle("Cases with any nonzero state or federal penalties, FY 2007–2018") ///
    ytitle("Number of Penalty Cases", margin(l=2 r=2 t=2 b=2)) ///
    xtitle("Settlement FY") ///
    xlabel(2007(1)2018) ///
    legend(off) ///
    plotregion(margin(l=2 r=2 t=2 b=2)) ///
    graphregion(margin(l=2 r=2 t=2 b=2)) ///
    scheme(s2color)

pause

restore


*** BOTTOM LEFT GRAPH, SEP amount analysis
* Loading data in
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear


* Create indicator variable for penalty relief
gen has_inj = 0
replace has_inj = 1 if sep_amt > 0
label var has_inj "Has sep fine"

* Create summary statistics by fiscal_year
preserve
collapse (sum) has_inj, by(settlement_fy)

* Restrict to years between 2007 and 2018
keep if settlement_fy >= 2007 & settlement_fy <= 2018

* Label the collapsed variable
label var has_inj "Total sep relief cases"

* Create the total number of SEP cases chart
twoway (line has_inj settlement_fy, lcolor(blue) lpattern(solid) lwidth(thick)), ///
    title("SEP Trends Over Time") ///
    subtitle("Total number of facilities with sep fines (through 2018)") ///
	ytitle("Total Number of SEP Cases", margin(l=0 r=5 t=0 b=0)) ///
    xtitle("Settlement FY") ///
    xlabel(2006(2)2018) ///
    legend(label(1 "SEP Year over Year Trend") position(6) rows(1)) ///
    plotregion(margin(l=2 r=2 t=2 b=2)) ///
    graphregion(margin(l=2 r=2 t=2 b=2)) ///
    scheme(s2color)

pause

restore



*** TOP RIGHT GRAPH, Compliance Action Cost Value

* Reloading data in

use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

*  Using collapse (creates new dataset with annual totals)
preserve
collapse (sum) annual_total = compliance_action_cost ///
              (count) case_count = compliance_action_cost ///
              (mean) avg_case_amount = compliance_action_cost, by(settlement_fy)
			  
* Restrict to years between 2007 and 2018
keep if settlement_fy >= 2007 & settlement_fy <= 2018
			  
* Generating new variable for graph for labeling purposes
gen annual_total_billions = annual_total / 1000000000

* Create the Total Compliance chart
twoway connected annual_total_billions settlement_fy, ///
    title("Total Compliance Cost", size(large)) ///
    xtitle("Fiscal Year", size(medium)) ///
    ytitle("Compliance Action Cost (Billions)", size(medium)) ///
    xlabel(2006(2)2018, angle(45) labsize(small)) ///
    ylabel(, labsize(small) format(%9.0f)) /// * Modified line - removed extra)
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)

pause

restore

*** MIDDLE RIGHT GRAPH: Total Assessed Penalties Over Time
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

// Summarize annual total of combined penalties
preserve
collapse (sum) annual_total = fed_penalty_assessed_amt state_local_penalty_amt, by(settlement_fy)

// Restrict to years between 2007 and 2018
keep if settlement_fy >= 2007 & settlement_fy <= 2018

// Generate new variable in billions for cleaner axis
gen annual_total_billions = annual_total / 1000000000

// Plot time series
twoway connected annual_total_billions settlement_fy, ///
    title("Total Assessed Penalties", size(large)) ///
    xtitle("Fiscal Year", size(medium)) ///
    ytitle("Penalty Amount (Billions)", size(medium)) ///
    xlabel(2006(2)2018, angle(45) labsize(small)) ///
    ylabel(, labsize(small) format(%9.0f)) ///
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)

pause

restore

*** BOTTOM RIGHT GRAPH: Total SEP Amount Over Time
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear

// Summarize annual total SEP amounts
preserve
collapse (sum) annual_total = sep_amt, by(settlement_fy)

// Restrict to years between 2007 and 2018
keep if settlement_fy >= 2007 & settlement_fy <= 2018

// Generate new variable in millions for cleaner axis
gen annual_total_millions = annual_total / 1000000

// Plot time series
twoway connected annual_total_millions settlement_fy, ///
    title("Total SEP Amounts", size(large)) ///
    xtitle("Year", size(medium)) ///
    ytitle("SEP Amount (Millions)", size(medium)) ///
    xlabel(2006(2)2018, angle(45) labsize(small)) ///
    ylabel(, labsize(small) format(%9.0f)) ///
    msymbol(circle) ///
    msize(small) ///
    lcolor(navy) ///
    mcolor(navy) ///
    lwidth(medium) ///
    graphregion(color(white)) ///
    plotregion(color(white)) ///
    scheme(s1color)

pause
