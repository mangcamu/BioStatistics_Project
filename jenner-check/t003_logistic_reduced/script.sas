/* Adapted from BioStatistics.sas ("Part 3", the reduced/best-fitting model)
   in mangcamu/BioStatistics_Project. Upstream fits three PROC LOGISTIC
   models against the imported student-por sheet; this bundle reproduces the
   second one ("Fitted using significant variables" - address + schoolsup),
   which the accompanying project report identifies as the best-fitting
   model after the full model and a goodness-of-fit comparison. Data
   supplied inline as DATALINES (fabricated rows matching the UCI Student
   Performance schema the workbook uses, sized up from the Part 2 sample so
   the model has enough rows per cell to converge) in place of the hardcoded
   PROC IMPORT path. */
data StudentsData;
	input address $ schoolsup $ Final_grade $;
	datalines;
Urban no  Pass
Urban no  Pass
Urban yes Pass
Urban no  Pass
Rural no  Fail
Rural yes Pass
Urban no  Pass
Urban yes Fail
Rural no  Fail
Urban no  Pass
Urban no  Pass
Rural yes Pass
Rural no  Fail
Urban no  Pass
Urban yes Pass
Urban no  Pass
Rural no  Fail
Urban no  Fail
Urban no  Pass
Rural yes Fail
Urban yes Pass
Urban no  Pass
Rural no  Fail
Urban no  Pass
Urban no  Pass
Rural no  Fail
Urban yes Pass
Urban no  Pass
Rural yes Pass
Urban no  Fail
Urban no  Pass
Rural no  Fail
Urban yes Pass
Urban no  Pass
Rural no  Fail
Urban no  Pass
Urban yes Pass
Rural no  Fail
Urban no  Pass
Rural yes Pass
;
run;

/*Fitted using significant variables*/
ods graphics on;
proc logistic data=StudentsData plots=all order=data;
	class final_grade address(ref="Rural") schoolsup(ref="no")/ param=reference;
	model final_grade (event="Pass") = address schoolsup /aggregate scale=none clparm=wald clodds=pl rsquare lackfit influence;
run;
ods graphics off;
