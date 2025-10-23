** Purpose: Familiarity with Air Emissions
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 
*****************************************************************
ssc install estout, replace

** Creating globals for ease of data collection

global class_path "/Users/jonahwilentz/Desktop"
global raw_data_path "$class_path/rawdata/clean_air"
global log_path "$class_path/logs"
log using "$log_path", replace

********************************************************************
import delimited "$raw_data_path/POLL_RPT_COMBINED_EMISSIONS", clear
********************************************************************

// Macro trends:
// 9 observations, 10,439,831 observations

tab reporting_year
// every tri years is when the NEI data is released, large discreapancy based on the three years so that means that NEI provides most of the data (2020, 2017, 2014 all have 1.8 mill +, the other ones do not eclipse 110k)

bysort pollutant_name (pollutant_name): gen count = _N
tab pollutant_name if count > 300000
// most common are vocs (381,481), Primary PM10 (319,156), Primary PM2.5 (318,606)

