data winedata;
	input iden alco mali ash alca magn tota flav nonf proa colo hue od28 prol;
	label	iden='Identifier'
			alco='Alcohol'
			mali='Malic acid'
			ash='Ash'
			alca='Alcalinity of ash'
			magn='Magnesium'
			tota='Total phenols'
			flav='Flavanoids'
			nonf='Nonflavanoid phenols'
			proa='Proanthocyanins'
			colo='Color intensity'
			hue='Hue'
			od28='OD280/OD315 of diluted wines'
			prol='Proline';
title 'Wine Summary Data';
datalines;
1 14.23 1.71 2.43 15.6 127 2.80 3.06 .28 2.29 5.64 1.04 3.92 1065
1 13.20 1.78 2.14 11.2 100 2.65 2.76 .26 1.28 4.38 1.05 3.40 1050
1 13.16 2.36 2.67 18.6 101 2.80 3.24 .30 2.81 5.68 1.03 3.17 1185
1 14.37 1.95 2.50 16.8 113 3.85 3.49 .24 2.18 7.80 .86 3.45 1480
2 12.37 .94 1.36 10.6 88 1.98 .57 .28 .42 1.95 1.05 1.82 520
2 12.33 1.10 2.28 16.0 101 2.05 1.09 .63 .41 3.27 1.25 1.67 680
2 12.64 1.36 2.02 16.8 100 2.02 1.41 .53 .62 5.75 .98 1.59 450
3 13.73 4.36 2.26 22.5 88 1.28 .47 .52 1.15 6.62 .78 1.75 520
3 13.45 3.70 2.60 23.0 111 1.70 .92 .43 1.46 10.68 .85 1.56 695
3 12.82 3.37 2.30 19.5 88 1.48 .66 .40 .97 10.26 .72 1.75 685
;
run;
/* step 3) */
proc means data=winedata;
run;
/* step 4) */
proc univariate data=winedata normal plot;
	var mali;
RUN;
/* step 5) */
proc chart data=winedata;
vbar mali/subgroup=iden;
run;
/* step 6) */
proc plot data=winedata;
plot mali*ash;
by iden;
run;

