*****************************************************************
** Purpose: Familiarity with ICIS-AIR Dataset
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 6/13/2025
*****************************************************************
ssc install estout, replace

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Desktop"
global raw_data_path "$class_path/rawdata/clean_air"
global icis_air_data_path "$raw_data_path/ICIS-AIR_downloads"
global log_path "$class_path/logs"
log using "$log_path", replace


** ICIS-AIR data trends 
// All have PGM_SYS_ID:identifiers of each specific air pollution source
// Most datasets have variable anmes ending with code and ending with desc (for instance, activity_type_code and activity_type_desc). From what I have explored, they are the same thing just abbreviated and not abbreviated, so only explore one
// State conducts more evaluation work (87.75%) than formal enforcement (65.34%). EPA less likely to step in for evaluation (2.29%) than enforcement (14.96%)


** Working Questions

// The difference between partial comprehensive evaluations and full comprehensive evaluations is that partial observes solely particulate matter while full comprehensive evaluation assesses all major pollutants. EPA conducts more partial comprehensive evaluations off-site than state or local. Does this monitoring of pollution affect the degree of pollution compliance. If so, the EPA can change their methodology to be able to more effectively stop air pollution?

// Is there a difference between state issued penalty dollar amount, local issued penalty dollar amount, and EPA issued dollar amount? Intimidation factor of potential to lose moeny could play into compliance potential post enforcement.


*****************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_FACILITIES", clear
*****************************************************************

// Dataset: Discusses characteristics of all logged facilities that generate air pollution

// The Highlights:

// Only 1.17% of all organizations that are defined as emittors have been diagnosed to violate EPA standards
// Major emissions are much more rare in the dataset, but they have a much higher percentage of violations
// Less than 70% of the data in this dataset are still in operation. Despite few observations, around 100 of perminately closed facilties have had violations. Could be a potential limitation depending on how much the data matters. Can always drop variables.
// There is a wide range of state emissions. Colorado and Illinois are the two states that emit the most (over 10% of the total emissions individually) while Deleware and Nevada emit the least (they do not emit over .25%).


d
// 19 variables, 277,480 observations 

tab current_hpv
// 98.83% of total sources have no high priority violation (HPV) identified by regulators

tab air_pollutant_class_desc
// 74.31% are minor emissions, 14.13% are syntehtic minor emissions, and 7.43% are major emissions. Last 4.13% are unknown, not applicable, or other

tab air_operating_status_desc
// 69.54% of sources are still operating, 28.34% are perminately closed, last 2.12% vary in various different buckets

tab state
// Wide range of emittors by state: Colorado and Illinois both have above 10% of total air pollutants in the country while states like Deleware and Nevada do not eclipse .25% 

tab air_operating_status_desc air_pollutant_class_desc
// Unknown status is a huge outlier towards perminately closede facilities, potentially skewing the closing rate. Major, minor, and synthetic minor are all pretty evenly distributed

tab air_pollutant_class_desc current_hpv
// Major emissions are in violation 8.21% of the time, Minor emissions are in violation .23% of the time, and Synthetic Minor emissions are in violation 2.99% of the time. Major emissions have more Unaddressed-Local, Unaddressed-State, Violations Identified, Violations w/in 1 Year, and Violations-Unresolved than minor emissions. Syntehtic minor emissions has more violations within one year and more violations unresolved that major emissions. Major has more unaddressed violations.

es

tab air_operating_status_desc current_hpv, row
// Only .13% of data from perminately closed facilities have had a violation. Similar trends for other designated status that is not operating. Potential for skewed information is not likely but something to watch out for

estpost tabulate air_pollutant_class_desc current_hpv

esttab using "major_minor_comparison.txt", replace ///
	varwidth(50)


	




****************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_FCES_PCES", clear
****************************************************************
// Dataset: Discusses how air pollution compliance evaluations operate

// The Highlights:

// Core Programs are by far the majority reason why compliance evaluations occur
// FCE on site visits and PCE off site visits are the most common types of compliance evaluations (35.44% and 34.74%, respectively). Notably FCE Off-site visits only occur 1.20% of the time.
// State observes almost 9/10th of evaluations while the EPA observes less than 3%
// EPA is twice as likely to do a PCE off site visit while states split between FCE on site and PCE off site

d
// 10 variables, 1,758,540 observations

tab activity_purpose_desc
// Of the 16 different options, "Core Program" makes up 98.08% of the reason why compliance evaluations occur

tab comp_monitor_type_desc
// two most common types of evaluations are FCE On-site and PCE Off-site (35.44% and 34.74%, respectively). PCE On-site occurs 20.71% of the time. Notably, FCE Off-site only occurs 1.20% of the time, making it very rare compared to its counterparts.

tab activity_type_desc
// only one variable "Inspection/evaluation"

tab state_epa_flag
// State observes 87.75% of all evaluations, Local observes 9.26% of all evaluations, and EPA observes 2.99% of all evaluations.

tab state_epa_flag comp_monitor_type_desc, row
// EPA does 21.87% FCE on site visits and 44.14% PCE off site visits, local does 40.94% FCE on site evaluations and 14.98% off site visits, and state does 35.44% FCE on site visits and 36.50% of PCE off site visits

bysort program_codes (program_codes): gen count = _N
tab program_codes if count >= 50000
// CAASIP takes majority (298,206, or nearly 50%), then CAATVP, and then CAASIP, CAATVP (I am not really sure what this is?)

*********************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_FORMAL_ACTIONS", clear
*********************************************************************

//Dataset: Discusses formal action taken against violators of air programs

// The Highlights:

// EPA is more likely to step in for judicial cases and cases with larger penalties
// Administrative formal is by far the most likely way to take action for air program violations
// Penalty amounts have a higher mean ($52,362.7) than 90% percentile ($40,085) whihc implies a large right skew. 778 observations are over $1,000,000 fine.
// The EPA, despite only conducting 14.96% of all air pollution violators, deal with nearly 4/5th of all cases with penality violations above $1,000,000

d
// 10 variables, 103,782 observations

codebook penalty_amount
// mean formal penalty amount is $52,362.7, but 90% percentile is 40,085. Implies some crazy outliers. Left skewed because 10 and 25 percentiles are 0. Max is 64,500,000 

count if penalty_amount > 52362.7
// only 8,546 out of 103,782 observations are over mean

count if penalty_amount > 10000000
// 36 out of 103,782 observations are over 10,000,000

tab enf_type_desc
// there are 46 different types of administrative action that could take place, the four over 1% of the population are Administrative Order (82.66%), CAA 113A Admin Compliance Order (4.56%),  CAA 113D1 Action For Penalty (6.32), and Civil Judicial Action (5.08%). There are 12 punishments with a frequency of 1 

tab activity_type_desc
// 94.89% is administrative formal action, 5% is judicial

tab state_epa_flag
// 65.34% of action taken by state, 19,70% taken by local, and 14.96% taken by EPA 

gen low_fine = penalty_amount < 50000
gen high_fine = penalty_amount > 50000 & penalty_amount < 1000000
gen highest_fine = penalty_amount > 1000000

tab high_fine state_epa_flag, row
// Despite only enforcing 14.96% of all air pollution violations, when penalties are between 50,000 and 1,000,000,the EPA deals with 33.48 of cases

tab highest_fine state_epa_flag, row
// despite only enforcing 14.96% of all air pollution violations, when final penalites are above 1,000,000, the EPA deals with 79.95% of those cases

tab activity_type_desc state_epa_flag, row
// EPA makes up 53.37 of judicial cases, 12.89% of all other enforcement cases.

***********************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_INFORMAL_ACTIONS", clear
***********************************************************************

// Dataset: Discusses informal action taken against violators of air programs

// The Highlights:

// Notice of Violations are by far the most common form of informal actions
// While only responsible for 4.98% of infromal air porgram violation enforcement, the EPA makes up a majority of the irregular enforcement that are not Notice of Violations or Warning Letters

d
// 10 variables, 330,152 observations

tab enf_type_desc
// 96.40% (318,280 observations) of the informal action are notice of violations, 2.96% (9,772 observations) are warning letters

tab state_epa_flag
// state outlays 79.44% of all informal violations, local outlays 15.58% of all informal violations, and EPA outlays 4.98% of all outlays

tab enf_type_desc state_epa_flag, row
// EPA is responsible for 4.59% of all notice of violations and 0% of warning letters, but other than that EPA is responsible for nearly all of the uncommon irregularities making up the last 1% of enf_type_desc


*****************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_POLLUTANTS", clear
*****************************************************************

// Dataset: Discusses what pollutants facilites actually pollute

// Highlights: 
// Describes all different types of pollutants loaded but not the amount of pollutnats loaded within
// Administrative issues (FACIL) make up 15.5% of all pollution logging, implying bad data collection
// VOCs, along with 5 other pollutants, have over 50,000 pollutants loaded in

d
// 8 variables, 913,966 observations

codebook pollutant_desc
// string of different types of pollution

codebook chemical_abstract_service_nmbr
// unique identifier of different type of pollutant

bysort pollutant_desc (pollutant_desc): gen count = _N
tab pollutant_desc if count >= 50000


// 141,656 observations are "FACIL," which is administrative issues that have to do with recordkeeping or adminsitration
// Most prominent variable is VOCs (126,995). Carbon monoxide, Nitrogen Oxides NO2, particulate matter < 10 UM, Sulfur dioxide, and total particulate matter have over 50,000 frequency

bysort srs_id (srs_id): gen count1 = _N
tab srs_id if count1 >= 50000
// I wonder if the srs_id coincides with pollutant coes. Numbers are similar (761346 = 127,549, VOCs = 126,995)

format chemical_abstract_service_nmbr %12.0f
bysort chemical_abstract_service_nmbr (chemical_abstract_service_nmbr): gen count2 = _N
tab chemical_abstract_service_nmbr if count2 >= 50000

***************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_PROGRAMS", clear
***************************************************************

// Dataset: Discusses the air programs that facilites are subject to regulation

// Highlights:
// 46 different program, by far and away the main regulator is State Implementation Plan for National Primary and secondary Ambient Air Quality standards (over 50%). Other relevant are new source performance review and tech standards
// CAA in front to stand for Clean Air Act

d
// 7 variables, 450,931 observation
// variables not logged properly "said v1-v7" with the first value being the real name

rename v2 program_code
tab program_code
// Highest value by far and away is CAASIP, State Implementation Plan for National Primary and secondary Ambient Air Quality standards (over 50%). Trailing far behind but above 50k values are CAANSPS (new source performance standards), caamact standards (tech standards). None other than 16k.

rename v4 air_operating_status_code 
tab air_operating_status_code 
// 70% are still in operation

***********************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_PROGRAM_SUBPARTS", clear
***********************************************************************

// Dataset: Discusses specfic subparts of overarching air pollution programs to facilities that are subject to regulation

// Highlights:
// NSPS and MACT have more intricate laws, making more facilities subject to subparts of laws
// 390 total applied, most common subpart laws used all have to do with combustion engines


d
// 5 variables, 185,929 observations
// variables also not logged properly, same issue as above

rename v2 program_code
tab program_code
// Only 8 unique variables (much less than air_programs): NSPS, followed by MACT, make up the the majority of the subparts. 

rename v4 air_pollutant_class_code
tab air_pollutant_class_code
// discusses specific subpart codes
// o


bysort air_pollutant_class_code (air_pollutant_class_code): gen freq = _N
tab air_pollutant_class_code if freq >= 10000
// three occur more than 10,000 times, (CAAMACTZZZ Reciprocating Internal Combustion Engines, CAANSPSIIII stationary compression ignition internal combustion engines, and CAANSPSJJJJ stationary spark ignition internal combustion engines)

rename v5 air_pollutant_class_desc
bysort air_pollutant_class_desc (air_pollutant_class_desc): gen freq = _N
tab air_pollutant_class_desc if freq >= 10000

egen unique_codes = tag(air_pollutant_class_code)
count if unique_codes
// 390 available subparts 


******************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_STACK_TESTS", clear
******************************************************************

// Dataset: Describles if a facility passes a stack test

// Highlights:
// EPA tests are much less likely to pass than state or local
// Stack tests are required under the rules most seen like NSPS, MACT, and SIPS. This is why there is a suhc a large amount of observatiosn for one type of complaince testing
// the pollution type does not really make you more or less likely to pass (loweest one has a 90% passer rate)

d
// 10 variables, 590,794 observations

codebook air_stack_test_status_code
// nearly everyone passes (only like 3.6% of people)

bysort pollutant_codes (pollutant_codes): gen count = _N
tab pollutant_codes if count > 40000

encode air_stack_test_status_code, gen(stack_status_num)
encode state_epa_flag, gen(state_epa_num)
// making the strings numeric based

drop if stack_status_num == 2
drop if stack_status_num == 3
drop if stack_status_num == 4
// dropping irrevalent variables to get just a pass and fail comparison

gen passed_stack_test = stack_status_num == 5
// generating the binary variable used in the regression

logit passed_stack_test i.state_epa_num
// local and state have around the same chance of passing thier complaince stack test, EPA has a much lower chance



collapse (count) total_obs = passed_stack_test ///
         (sum) num_passed = passed_stack_test, ///
         by(pollutant_codes)

gen pass_rate = num_passed / total_obs

sort pass_rate
list pollutant_codes total_obs num_passed pass_rate in 1/10 if total_obs >= 1000, sep(0)
// all common pollution types have a very high passer rating, showcasing its not really pollution dependent

*******************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_TITLEV_CERTS", clear
*******************************************************************

// Dataset: Descibes if a facility passes a Title V test

// Highlights:
// Much less likely to pass a compliance test for Title V than for Air Stacks
// State is more likely to find a Title V violation than EPA

d
// 7 variables, 2,497,595 observations

codebook facility_rpt_deviation_flag
// over half of the variables are missing
// Of the variabels available, about 2/3rds of facilities do not deviate from the Title V ceritification (deviate means non compliance in emissions, reporting, or operational)

encode state_epa_flag, gen(state_epa_num)
encode facility_rpt_deviation_flag, gen(facility_rpt_num)

drop if facility_rpt_num == .
gen passed_title_v = facility_rpt_num == 2
logit passed_title_v i.state_epa_num
// Least likely to pass at the state level, then EPA, than local. All statistically significant

************************************************************************
import delimited "$icis_air_data_path/ICIS-AIR_VIOLATION_HISTORY", clear
************************************************************************

// Dataset: describes the history of air violations along with relevant characters attached towards it

// Highlights:
// FRV and HPV are pretty even with violation percentages, with FRV making up majority
// A lot of missing data loggin the start and end of hpv violations, no direct logging of start and end dates for FRVs
// VOCs, which are the most common pollution, are also are the pollutant that is most subject to violation (combined with ICIS-AIR_pollution)

d
// 16 variables, 97,330 observations

codebook agency_type_desc
// State makes up majority of CAA complaince and enforcement actions, then local, then EPA

codebook enf_response_policy_code
// FRV makes up around 60% of all violations, HPV make up the other 40%
// Context: FRV are any violations, regardless of severity (e.g. late reports). HPVs are only violations that are considered severe (emission cap violations)

codebook dscv_pathway_date
// over 60% of data is missing even though all variables are classified as violators
// describes when the violations were discovered

codebook nftc_pathway_date
// less than half of the data is missing, implying that more facilities were notified than discovery dates. Imporper logging??

bysort pollutant_desc (pollutant_desc): gen count = _N
tab pollutant_desc if count >= 1000
// vocs the pollutant that have the most violations by far and away. Admin/ Facil are 5x more. 
// used formatting to be able to count a string

gen start_date = date(hpv_dayzero_date, "MDY")
gen end_date   = date(hpv_resolved_date, "MDY")
format start_date end_date %td
gen resolution_time = end_date - start_date
encode agency_type_desc, gen(agency_type_num)
drop if resolution_time < 0

reg resolution_time i.agency_type_num
// the length of time it takes to conduct an hpv violation is not statiatiscally signifance (standard errors are diabolically large)


log close
translate "logs.smcl" "logs.pdf", replace


