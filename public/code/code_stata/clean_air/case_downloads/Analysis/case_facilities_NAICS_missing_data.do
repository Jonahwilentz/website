*****************************************************************
** Purpose: ICIS-FE&C_CASE_ENFORCEMENTS_CASE_FACILIITES_MERGE_FOR_NAICS_CODE
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/14/2025

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data"
global icis_fec_data_path "$raw_data_path/Cleaned/case_downloads"
global modified_data_path "$raw_data_path/Cleaned/Modification"

/////// Creating loop to give lists of top ten sic and naics code overall and for the year where the acts are most common. Beware lots of missing values to make results unreliable. Please use it to view potential trends and not substantial results

* Loading in master file
***************************************************************
* Merged file
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear
***************************************************************
* Dropping merge variable to allow for another merge
drop _merge

* Merging datasets 
 merge m:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_facilities_no_duplicates"

// note missing values

* Dropping data that is not merged properly
drop if _merge == 1
drop if _merge == 2

* Loop script to count top 10 primary_naics_code and primary_sic_code

* Loop through each statute code
foreach statute in "CAA" "CWA" "RCRA" {
    
    display ""
    display "STATUTE CODE: `statute'"
    display "________________________________"
    
    * Check if data exists for this statute code
    quietly count if statute_code == "`statute'"
    if r(N) == 0 {
        display "No data found for statute code: `statute'"
        continue
    }
    
    * Top 10 primary_naics_code for current statute
    display ""
    display "Top 10 PRIMARY_NAICS_CODE for `statute':"
    display "--------------------"
    
    preserve
    keep if statute_code == "`statute'"
    contract primary_naics_code, freq(count)
    gsort -count
    list primary_naics_code count in 1/10, noobs clean
    restore
    
    * Top 10 primary_sic_code for current statute
    display ""
    display "Top 10 PRIMARY_SIC_CODE for `statute':"
    display "--------------------"
    
    preserve
    keep if statute_code == "`statute'"
    contract primary_sic_code, freq(count)
    gsort -count
    list primary_sic_code count in 1/10, noobs clean
    restore
}

display ""
display "Analysis Complete"

* Focusing on years with information spikes

* Loading in master file
***************************************************************
* Merged file
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear
***************************************************************
* Dropping merge variable to allow for another merge
drop _merge

* Merging datasets 
 merge m:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_facilities_no_duplicates"

// note missing values

* Dropping data that is not merged properly
drop if _merge == 1
drop if _merge == 2

* CAA
keep if fiscal_year == 2006
keep if statute_code == "CAA"


* Loading in master file
***************************************************************
* Merged file
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear
***************************************************************
* Dropping merge variable to allow for another merge
drop _merge

* Merging datasets 
 merge m:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_facilities_no_duplicates"

// note missing values

* Dropping data that is not merged properly
drop if _merge == 1
drop if _merge == 2

* CWA
keep if fiscal_year == 2005
keep if statute_code == "CWA"


* Loading in master file
***************************************************************
* Merged file
use "$modified_data_path/merged_case_enforcements_case_law_sections", clear
***************************************************************
* Dropping merge variable to allow for another merge
drop _merge

* Merging datasets 
 merge m:1 case_number using "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab/Clean Air Act/Data/Cleaned/No Duplicates/case_facilities_no_duplicates"

// note missing values

* Dropping data that is not merged properly
drop if _merge == 1
drop if _merge == 2

* RCRA
keep if fiscal_year == 2006
keep if statute_code == "RCRA"


