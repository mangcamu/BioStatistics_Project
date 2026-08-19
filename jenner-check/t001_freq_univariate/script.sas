/* Adapted from BioStatistics.sas ("Part 1") in mangcamu/BioStatistics_Project.
   Upstream reads dataset.xlsx (sheet "student-por") via PROC IMPORT from a
   hardcoded student home path. Here the same column layout is supplied
   inline as DATALINES (fabricated rows matching the UCI Student Performance
   schema the workbook uses) so the bundle is self-contained. famsize is
   coded 3orless/morethan3 to keep DATALINES single-token per field; the
   labels used by the upstream report ("3 or less" / "More than 3") are
   applied with a format so the FREQ table prints the same wording. */
proc format;
	value $famsizef
		"3orless"   = "3 or less"
		"morethan3" = "More than 3";
run;

data StudentsData;
	input gender $ address $ famsize $ schoolsup $ activities $ nursery $
	      Final_grade $ age failures traveltime studytime famrel freetime goout;
	format famsize $famsizef.;
	datalines;
F Urban 3orless   yes no  yes Pass 17 0 1 2 4 3 2
M Rural 3orless   no  no  yes Pass 18 0 2 1 5 4 3
F Urban morethan3 no  yes yes Pass 16 0 1 3 4 2 2
M Urban morethan3 no  yes yes Fail 19 2 3 1 3 5 4
F Rural 3orless   yes yes yes Pass 17 0 1 2 5 3 3
M Rural morethan3 no  yes no  Fail 18 1 2 1 3 4 4
F Urban 3orless   no  no  yes Pass 16 0 1 3 4 3 2
M Urban morethan3 no  yes yes Pass 17 0 2 2 4 3 3
F Rural morethan3 yes no  no  Fail 19 1 3 1 2 4 5
M Urban 3orless   no  yes yes Pass 16 0 1 3 5 2 2
F Urban morethan3 yes yes yes Pass 18 0 1 2 4 3 3
M Rural 3orless   no  no  no  Fail 20 3 4 1 2 5 5
F Rural morethan3 no  no  yes Pass 17 0 2 2 4 3 2
M Urban 3orless   no  yes yes Pass 16 0 1 3 5 2 1
F Urban morethan3 yes yes yes Pass 17 0 1 3 4 2 2
M Rural morethan3 no  no  no  Fail 19 2 3 1 3 4 4
F Urban 3orless   yes no  yes Pass 16 0 1 2 5 3 2
M Urban morethan3 no  yes yes Pass 18 0 2 2 4 3 3
F Rural 3orless   no  no  yes Fail 17 1 2 1 3 4 3
M Urban morethan3 no  yes yes Pass 16 0 1 3 5 2 2
F Rural morethan3 yes yes no  Fail 19 1 3 1 2 5 4
M Urban 3orless   no  no  yes Pass 17 0 1 2 4 3 3
F Urban morethan3 yes yes yes Pass 16 0 1 3 5 2 1
M Rural 3orless   no  no  no  Fail 18 2 3 1 2 4 5
;
run;

proc freq data=StudentsData;
   tables gender address schoolsup activities nursery Final_grade goout freetime famrel;
run;

proc univariate data = StudentsData;
	var age failures traveltime studytime;
run;
