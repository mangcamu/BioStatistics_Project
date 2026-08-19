/* Adapted from BioStatistics.sas ("Part 2") in mangcamu/BioStatistics_Project.
   Upstream repeats this same PROC FREQ (order=data, nocol nopct chisq cmh)
   for five explanatory variables (Gender, Address, Schoolsup, Activities,
   Nursery) against Final_grade, each imported from its own sheet in
   dataset.xlsx. Address*Final_grade is reproduced here as the representative
   case; the other four are the identical statistical test applied to a
   different column. Data supplied inline as DATALINES (fabricated rows
   matching the UCI Student Performance schema the workbook uses) in place
   of the hardcoded PROC IMPORT path. */
data Address;
	input address $ Final_grade $;
	datalines;
Urban Pass
Rural Pass
Urban Pass
Urban Fail
Rural Pass
Rural Fail
Urban Pass
Urban Pass
Rural Fail
Urban Pass
Urban Pass
Rural Fail
Rural Pass
Urban Pass
Urban Pass
Rural Fail
Urban Pass
Urban Pass
Rural Fail
Urban Pass
Rural Fail
Urban Pass
Urban Pass
Rural Fail
;
run;

title'Address as Categorical variable of interest and Final_grade as the response variable';
proc freq data= Address order=data;
	tables address*Final_grade/ nocol nopct chisq cmh;
run;
