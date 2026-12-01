* Q 3;
data work.lowchol work.highchol work.misschol;
set sashelp.heart;
if cholesterol < 200 AND not MISSING(cholesterol) THEN output work.lowchol;
if cholesterol > 200 THEN output work.highchol ;
if MISSING(cholesterol) THEN  output work.misschol;
run;
*Q5;
proc Contents data=work.highchol;
run;
*Q6;
proc contents  data=work.lowchol;
run;



