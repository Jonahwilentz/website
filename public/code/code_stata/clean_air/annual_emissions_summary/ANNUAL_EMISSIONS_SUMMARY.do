*****************************************************************
** Purpose: Annual Emissions Summary dataset cleaning
** Author: Jonah Wilentz
** Company: Environmental Inequality Lab
** Date: 7/1/2025
*****************************************************************
* --- Global Set Up (Optional) ---
global class_path "/Users/jonahwilentz/Library/CloudStorage/Dropbox-TheLab"
global raw_data_path "$class_path/Clean Air Act/Data/Uncleaned"

*-----* Load the Dataset (CHANGE TO OWN DATAPATH), accomodating for commas in csv file *-----*
import delimited "$raw_data_path/annual_emissions_summary.csv", stringcols(_all) clear

*-----* Making a categorical string variables numerical to assist with data exploration *-----*
destring annual_emission, replace

*-----* Converting large numerical variables out of scientific notation and adding commas, will help with monetary data readability *-----*
format annual_emission %15.0gc

*-----* Making reporting year registered in stata as a year *-----*
destring reporting_year, replace
gen fy_date = yearly(string(reporting_year), "Y")
format fy_date %ty
drop reporting_year
rename fy_date reporting_year

*-----* Removing exact row duplicates *-----*
duplicates drop

*-----* Organizing pgm_sys_id to be easily identified *-----*
sort pgm_sys_id
order pgm_sys_id pgm_sys_acrnm

*-----* Saving Cleaned Set (CHANGE TO OWN DATAPATH) *-----*
save  "cleaned_annual_emissions_summary.dta"
