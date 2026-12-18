data crudeoil;
input Date Domestic Imported Composite;
datalines;
1990 20.5 18.9 19.8
1991 18.1 16.5 17.2
1992 17.6 16.4 16.9
1993 16.4 14.9 15.6
1994 15.8 14.2 15.0
1995 17.3 15.9 16.6
1996 20.0 19.2 19.5
1997 19.1 17.9 18.6
1998 12.5 11.9 12.1
1999 17.5 16.5 17.1
2000 28.3 26.7 27.6
2001 22.3 20.0 21.2
;
run;

proc univariate data=crudeoil;
run;

/* Domestic:  Mean	16.982	    Std Deviation	2.00037996
   Import:    Mean  16.888	    Std Deviation	1.91463763
   Composite: Mean  16.9336667	Std Deviation	1.94810515 */

proc standard data=crudeoil mean=17 std=2
out=stndoil;
var domestic imported composite;
run;

proc print data=crudeoil;
run;

proc print data=stndoil;
run;
