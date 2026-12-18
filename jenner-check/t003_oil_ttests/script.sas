data crudeoil;
input Date Domestic Imported Composite;
Domestic2 = Domestic - 20;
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
proc means n mean std t prt;
title1 'One-sided t-Test';
var Domestic2;
run;

data crudeoil2;
input Date Domestic Imported Composite;
Imported2 = Imported - 15;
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
proc means n mean std t prt;
title1 'Two-sided t-Test';
var Imported2;
run;

data crudeoil3;
input Date Domestic Imported Composite;
	  Diff = (Domestic - Imported);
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
proc means n mean stderr t prt;
title1 'Paired t-test';
var Diff;
run;

data crudeoil4;
input cost type;
datalines;
20.5 1
18.1 1
17.6 1
16.4 1
15.8 1
17.3 1
18.9 2
16.5 2
16.4 2
14.9 2
14.2 2
15.9 2
;
run;
data crudeoil5;
set crudeoil4;
if type = 1 | type = 2;
run;
proc ttest data=crudeoil5;	/* Use PROC TTEST for analysis. */
class type;
var cost;
title 'Two-sample t-Test';
run;


/* Step e) */
proc anova data=crudeoil5;
class type;
model cost=type;
means type;
title 'One-Way ANOVA';
run;

/* t-statistic in d): 0.19
   F-statistic in e): 0.03
   p-value in d): 0.8531
   p-value in e): 0.8531
   The p-values in d) and e) are identical; but the F statistic in e) is substantially smaller than the t statistic in d).
(end of Step e) */


