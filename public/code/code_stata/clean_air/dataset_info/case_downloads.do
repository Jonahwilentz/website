** Purpose: Familiarity with Case Downloads
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 
*****************************************************************
ssc install estout, replace

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Desktop"
cd "$class_path"
global raw_data_path "$class_path/rawdata/clean_air"
global icis_fec_data_path "$raw_data_path/case_downloads/Cleaned"
log using "case_downloads_preliminary_summary_stats", replace

***************************************************************
* Table #1
use "$icis_fec_data_path/cleaned_case_enforcements", clear
***************************************************************

// Macro trends:
// 183 variables, 191,566 observations

// Dataset description:
// Catch all dataset that tracks the relevant characteristics of an enforcement action taken against an air polluting facility. This includes but is not limited to: current status of an activity, whether the state or the EPA conducts enforcement, penalty amount, and a written summary of the case. 

bysort activity_type_desc (activity_type_desc): gen count = _N
tab activity_type_desc if count > 10
// All admin or judicial

bysort enf_outcome_code (enf_outcome_code): gen count1 = _N
tab enf_outcome_code if count1 > 1000

bysort enf_outcome_desc (enf_outcome_desc): gen count2 = _N
tab enf_outcome_desc if count2 > 1000
// showcases enf_outcome_code (v16) and enf_outcome_desc (v17) together so we can pair. This is just the enforcement outcome

tab voluntary_self_disclosure_flag 
// All yes or no

tab multimedia_flag
// All yes or no


*************************************************************
* Table #2
use "$icis_fec_data_path/cleaned_case_violations", clear
*************************************************************

// Macro trends:
// 4 variables, 107,162 observations

// Dataset description: 
// Different air polluters commit different violations. This dataset describes the specific type of violation and, if an air polluting facility commits multiple violations, what "rank" of importance the violation is. For instance, if the EPA values a reporting issue (Violations Of Reporting Requirements, REP) more than a permit issue (Violation Of A Permit Requirement, PRMTVL) for a specific air polluting facility, REP will receive a rank order of 1 and PRMTVL will receive a rank order of 2.

duplicates report activity_id
// Some activity duplicates, implying that differnet violations for the same activity are individually logged (goes up to 37).

*******************************************************************
* Table #3
use "$icis_fec_data_path/cleaned_case_enforcement_type", clear
*******************************************************************

// Macro trends:
// 4 variables, 139,485 observations

// Dataset description: 
// Many different EPA actions lead to enforcement. This dataset delineates what type of informal or formal action is taken against a violator, and what law constitutes it (e.g. 309A is the response, Clean Water Act is the reason why action can be taken)

bysort enf_type_code (enf_type_code): gen count = _N
tab enf_type_code if count > 1000

bysort enf_type_desc (enf_type_desc): gen count1 = _N
tab enf_type_desc if count1 > 1000
// clean air act accounts for around 1/5th of all different tyeps of enforcement, it also accounts for around 15,000 of all 139,485 observations

****************************************************************
* Table #4
use "$icis_fec_data_path/cleaned_case_relief_sought", clear
****************************************************************

// Macro trends:
// 4 variables, 53,961 observations

// Dataset description:
// This dataset details the types of relief requested in the complaint for an enforcement action against a violator.

tab relief_code
tab relief_desc

************************************************************
* Table #5
use "$icis_fec_data_path/cleaned_case_penalties", clear
************************************************************ 

// Macro trends:
// 9 variables, 119,598 observations

// Dataset description:
// This dataset provides information on the different types of penalties associated with enforcement actions. These include direct fines, cost recovery given to the enforcer for conducting an investigation (think lawyer fees paid by the opposing party), and Supplemental Environmental Project (SEPs), and returning to compliance standards.

*************************************************************
* Table #6
use "$icis_fec_data_path/cleaned_case_priorities", clear
*************************************************************

// Macro trends:
// 5 variables, 20,589 observations

// Dataset description:
// This dataset identifies national or regional priorities associated with enforcement actions.

bysort priority_code (priority_code): gen count = _N
tab priority_code if count > 1000

bysort priority_desc (priority_desc): gen count1 = _N
tab priority_desc if count1 > 1000


bysort priority_code (priority_code): gen count2 = _N
tab priority_code if count2 > 300

bysort priority_desc (priority_desc): gen count3 = _N
tab priority_desc if count3 > 300
// Different frequency counters for both > 1000 and > 300, whats going on with that


***************************************************************
* Table #7
use "$icis_fec_data_path/cleaned_case_law_sections", clear
***************************************************************

// Macro trends:
// 6 variables, 173,193 observations

// Dataset description:
// This dataset lists the specific law sections are in violation within a case enforcement. This includes the overarching law causing enforcement, the unique code identifying the law section, and the rank order of law importance.

bysort law_section_code (law_section_code): gen count = _N
tab law_section_code if count > 7000

bysort law_section_desc (law_section_desc): gen count1 = _N
tab law_section_desc if count1 > 7000
// describes the most common law codes and their names: 301/402 (National Pollutant Discharge Elimination System Permit Violations), 301 (National Pollutant Discharge Elimination System Discharge w/o a Permit), 1412/1414 (National Drinking Water Regulations)}

*************************************************************
* Table #8
use "$icis_fec_data_path/cleaned_case_facilities", clear
*************************************************************

// Macro trends:
// 10 variables, 195,825 observations

// Dataset description:
// This dataset describes the identifying characteristics of the facilities involved in enforcement cases. This includes their name, address, state, and primary codes assocaited with the facilities

*************************************************************
* Table #9
use "$icis_fec_data_path/cleaned_case_defendants", clear
*************************************************************

// Macro trends:
// 5 variables, 196,039 observations

// Dataset description:
// This dataset lists the specific law sections are in violation within a case enforcement. This includes the overarching law causing enforcement, the unique code identifying the law section, and the rank order of law importance.

*************************************************************
* Table #10
use "$icis_fec_data_path/cleaned_case_milestones", clear
*************************************************************

// Macro trends:
// 5 variables, 495,430 observations

// Dataset description:
// This dataset tracks milestone activities and dates for enforcement cases. Facilities are logged multiple times to account for different parts of a case. For instance, a facility has to have a case that starts and ends, so that must be logged at least twice. Referrals, complaint filed, final order issued, and compliance achievement are all examples of something that can happen to one individual firm.

bysort sub_activity_type_code (sub_activity_type_code): gen count = _N
tab sub_activity_type_code if count > 7000

bysort sub_activity_type_desc (sub_activity_type_desc): gen count1 = _N
tab sub_activity_type_desc if count1 > 7000

*************************************************************
* Table #11
use "$icis_fec_data_path/cleaned_case_pollutants", clear
*************************************************************

// Macro trends:
// 5 variables, 91,098 observations

*************************************************************
* Table #12
use "$icis_fec_data_path/cleaned_case_programs", clear
*************************************************************

bysort program_code (program_code): gen freq = _N
tab program_code if freq > 10000


**************************************************************************
* Table #15
use "$icis_fec_data_path/cleaned_case_enforcement_conclusions", clear
**************************************************************************


* Extract years from both date variables
gen year_entered = year(settlement_entered_date)
gen year_lodged = year(settlement_lodged_date)

* Create indicator variable for same year
gen same_year = (year_entered == year_lodged)

* Replace as missing if either date is missing
replace same_year = . if missing(settlement_entered_date) | missing(settlement_lodged_date)
// 62.63% have either settlement_entered_date or settlement_lodged_date missing, 27.59% are the same year, and 9.78% are different years

tab enf_conclusion_nmbr
// describes the differnet types of conslusions facilities have. Most common one (1.07) but a facility can be issued up to 36 different conclusions (usually multi national corporations)

bysort enf_conclusion_action_code (enf_conclusion_action_code): gen count = _N
tab enf_conclusion_action_code if count > 8000
// showcasing top three most common enforcement action codes. Code to description conversion can be found in the ICIS-FE&C documentation

************************************************************************************
* Table #16
use "$icis_fec_data_path/cleaned_case_enforcement_conclusion_pollutants", clear
************************************************************************************

// Macro trends:
// 13 variables, 62,877 observations
// showcases pollutant enforcements for solely concluding cases, that must be why it is different than 11?

bysort sep_id (sep_id): gen count = _N
tab sep_id if count > 100
// no observations, most common is 26 times

duplicates report sep_id 
// it says there are 60709 duplicates of a variable, but that just is talkign about ".", which denotes a missing variable

codebook pollutant_code
// less variables than table 11 means less unique values
bysort pollutant_code (pollutant_code): gen count1 = _N
tab pollutant_code if count1 > 1500

bysort pollutant_name (pollutant_name): gen count2 = _N
tab pollutant_name if count2 > 1500
// why is this different??

codebook average_annual_value
gen low_value = average_annual_value < 50000
gen high_value = average_annual_value > 50000 & average_annual_value < 1000000
gen highest_value = average_annual_value > 1000000

tab highest_value
// 5.09 % of all average_annual_value reduction are over $1,000,000

tab media_desc

tab sep_or_comp_flag
// enforcement actiosn result in either a compliance (96.55% of the time) or a Supplemental Environmental Project (SEP)


*******************************************************************************************
* Table #17
use "$icis_fec_data_path/cleaned_case_enforcement_conclusion_complying_actions", clear
*******************************************************************************************

// Macro trends:
// 8 variables, 195,448 observations

bysort comp_action_type_code (comp_action_type_code): gen count = _N
tab comp_action_type_code if count > 7000
// seems that migrated reporting, data, and recordkeeping are the most common forms of compliance actions

bysort comp_action_type_desc (comp_action_type_code): gen count1 = _N
tab comp_action_type_desc if count1 > 7000

tab comp_action_category_type_desc
// facility/site management or information practices is by far and away the most common



************************************************************************************
* Table #18
use "$icis_fec_data_path/cleaned_case_enforcement_conclusion_facilities", clear
************************************************************************************

// Macro trends:
// Trouble loading in, says 33 variables in stata but actually 6 regularly. Also says 55 observations which is super unrealistic

*****************************************************************************
* Table #19
use "$icis_fec_data_path/cleaned_case_enforcement_conclusion_sep", clear
*****************************************************************************

// Macro trends:
// Same issue as above. Says 20 variables in stata but actually around 8 regularly. Also says 7,172 observations

*********************************************************************************
* Table #20
use "$icis_fec_data_path/cleaned_case_enforcement_conclusion_conclusion_dollars", clear
*********************************************************************************

// Macro trends:
// 9 observations, 122,212 observations

******************************************************************************
* Table #21
use "$icis_fec_data_path/cleaned_epa_informal_enforcement_actions", clear
******************************************************************************

// Macro trends:
// 10 observations, 20,588 observations

tab agency
// only agency addressed is the EPA, makes sense given the name

tab statute
// relevant which law authorizes the violation; SDWA (Safe Drinking Water Act) (8,643), TSCA (Toxic Substances Control Act) (4,094), RCRA (Resource Conservation and Recovery Act) (3,223); CAA (Clean Air Act) (586)


**********************************************************************
* Table #22
use "$icis_fec_data_path/cleaned_icis_epa_inspections", clear
**********************************************************************

list pgm_sys_id actual_begin_date actual_end_date duration_days if duration_days < 0
// one date is negative, probably entered wrong. 

// Macro trends:
// 16 observations, 246,622 observations

tab pgm_sys_acrnm
// most common (80.46%) is ICIS

bysort comp_monitor_type (comp_monitor_type): gen count1 = _N
tab comp_monitor_type if count1 > 7000


bysort law_section_code (law_section_code): gen count = _N
tab law_section_code if count > 7000

bysort comp_monitor_agency_types (comp_monitor_agency_types): gen count2 = _N
tab comp_monitor_agency_types if count2 > 1000
// US EPA accounts for 88.58 of all compliance monitor in this dataset

log close

* Convert log to PDF
translate "case_downloads_preliminary_summary_stats.smcl" "case_downloads_preliminary_summary_stats.pdf"

