DATA tennis;
	INPUT name $21. matches wins losses bagels_served bagels_eaten male;
DATALINES;
Roger Federer        1500 1200 300 40 12 1
Rafael Nadal         1300 1050 250 35 20 1
Novak Djokovic       1400 1100 300 50 15 1
Andy Murray          1100  750 350 22 18 1
Serena Williams      1000  850 150 30 10 0
Venus Williams        900  650 250 18 14 0
Maria Sharapova       800  600 200 25  9 0
Simona Halep          700  460 240 12 11 0
;
RUN;
PROC PRINT data=tennis;
RUN;
/*end of 1) */

/*beginning of 2) */
DATA tennis1;
	set tennis;
	keep name matches wins losses male;
RUN;
PROC PRINT data=tennis1;
RUN;
/*end of 2) */

/*beginning of 3) */
DATA tennis2;
	set tennis1;
	pct=wins/matches;
	if male=1 then tour='ATP';
	if male=0 then tour='WTA';
RUN;
PROC PRINT data=tennis2;
RUN;
/*end of 3) */

/*beginning of 4) */

PROC SORT DATA=tennis2 OUT=tennis3;
	BY DESCENDING pct;
RUN;

PROC PRINT DATA=tennis3;
RUN;
/*end of 4) */

/*beginning of 5) */
DATA atpdata wtadata;
	SET tennis3;
	IF male=1 then OUTPUT atpdata;
	ELSE output wtadata;
RUN;

PROC PRINT data=atpdata;
RUN;

PROC PRINT data=wtadata;
RUN;
/* end of 5) */
