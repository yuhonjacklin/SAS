data corn;
	input year yield rain;
	if yield<32 then catyield='poor';
	if yield>=32 then catyield='good';
	if rain<=9.7 then catrain='drought';
	if 9.7<rain<=12 then catrain='normal';
	if rain>12 then catrain='wet';
datalines;
1990 35.1 8.2
1991 30.4 9.5
1992 33.2 11.0
1993 28.7 9.9
1994 36.0 13.4
1995 31.0 8.8
1996 34.5 12.6
1997 29.9 10.4
1998 38.2 14.1
1999 27.5 7.9
2000 32.8 9.1
2001 31.5 11.7
;
run;
/* step 1) */
proc freq data=corn;
tables catyield catrain;
run;

/* Analysis: There are 12 and 7 occurrences of 'good' and 'poor' corn yields, respecitvely.
63.16% of the years examined in the data set were 'good'; whereas 36.84% were 'poor'.

Among the 19 years examined in the data set, nine years (47.37%) were classified as 'drought';
seven years (36.84%) were classified as 'normal'; and three years (15.79%) were classified as
'wet'. */

/* step 2) */
proc freq data=corn;
tables catyield*catrain;
run;

/* Analysis: What appears unusual is that contrary to popular belief, drought does not
negatively affect corn yield. Among the nine years classified as "drought", four yielded
"good" corn production whereas five yielded "poor" corn production. */