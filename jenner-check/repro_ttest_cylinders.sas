/* Simulated cars: 40 rows, 4- and 6-cylinder engines, same variable names as DaanishFiaz.sas */
data cars;
  call streaminit(2024);
  do i = 1 to 40;
    cylinders = ifn(i <= 20, 4, 6);
    horsepower = round(ifn(cylinders = 4, 140, 215) + rand('normal', 0, 18));
    output;
  end;
  drop i;
run;

data cars_sub;
  set cars;
  if cylinders in ("4","6");
run;

title "As written: PROC TTEST DATA = Cars; VAR HORSEPOWER;";
proc ttest data = cars;
  var horsepower;
run;

title "With the groups: DATA = Cars_sub, CLASS CYLINDERS";
proc ttest data = cars_sub;
  class cylinders;
  var horsepower;
run;
