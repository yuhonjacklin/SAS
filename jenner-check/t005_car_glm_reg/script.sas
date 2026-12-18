data car;
input name $1-29 weight disp mileage fuel type $;
label 	name='Model name'
		weight='Weight'
		disp='Disposition'
		mileage='Mileage'
		fuel='Fuel'
		type='Type';
datalines;
Eagle Summit 4               2560  97 33 3.03 Small
Ford Escort   4              2345  114 33 3.03 Small
Ford Festiva 4               1845  81 37 2.70 Small
Honda Civic 4                2260  91 32 3.12 Small
Mazda Protege 4              2440  113 32 3.12 Small
Mercury Tracer 4             2285  97 26 3.85 Small
Nissan Sentra 4              2275  97 33 3.03 Small
Pontiac LeMans 4             2350  98 28 3.57 Small
Subaru Loyale 4              2295  109 25 4.00 Small
Chevrolet Camaro V8          3320  305 20 5.00 Sporty
Dodge Daytona                2885  153 27 3.70 Sporty
Ford Mustang V8              3310  302 19 5.26 Sporty
Honda Prelude Si 4WS         2865  133 24 4.17 Sporty
Mazda MX-5 Miata             2330  97 31 3.23 Sporty
Chevrolet Lumina V6          3195  191 22 4.54 Medium
Ford Taurus V6               3325  182 22 4.54 Medium
Buick Century 4              2865  151 24 4.17 Medium
Oldsmobile Calais 4          2700  151 25 4.00 Medium
Dodge Dynasty V6             3080  181 23 4.35 Medium
Plymouth Acclaim V6          3075  181 23 4.35 Medium
Mercury Cougar V6            3610  232 20 5.00 Medium
Buick LeSabre V6             3325  231 23 4.35 Large
Chevrolet Caprice V8         3855  305 18 5.55 Large
Ford LTD Crown Victoria V8   3850  302 18 5.55 Large
;
run;

proc glm data=car;
class type;
model mileage=weight disp fuel;
output out = outdata r = resid p = yhat;
title 'GLM with TYPE accounted for';
run;

/* Part 2 */
proc glm data=car;
model mileage=weight disp fuel;
output out = outdata r = resid p = yhat;
title 'GLM without TYPE accounted for';
run;

proc reg data=car;
model mileage=weight disp fuel / selection=backward;
title 'REG without TYPE accounted for (backward)';
run;

proc reg data=car;
model mileage=weight disp fuel / selection=forward;
title 'REG without TYPE accounted for (forward)';
run;

proc reg data=car;
model mileage=weight disp fuel / selection=stepwise;
title 'REG without TYPE accounted for (stepwise)';
run;

/* Part 3 */
proc reg data=car;
model mileage=weight disp fuel / collin influence tol vif;
output out = outdata r = resid p = yhat;
title 'REG without TYPE accounted for';
run;

proc plot data=outdata hpct=50 vpct=33;
plot resid*(weight disp fuel yhat)='*';
run;

proc univariate data=outdata plot;
var resid;
run;



