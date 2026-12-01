* Sorting Data ;
proc sort data=SASHELP.baseball out= top_players;
by nHome descending nOuts;
run;
proc print data=top_players noobs;
ID Position;
var Name nHome nOuts Salary ;
where (nHome > 30 AND nOuts <100 );
run;

* Assigning Descriptive Labels temporarily;
title1 'temporary label in proc statement';
proc print data= SASHELP.CLASS label;
var name Sex height weight;
label 
name = 'name_of_student'
Weight= "height_in_cm's"
Height ="weight_in_kg";
run;
title1;
* Assigning Descriptive Labels permanently;
data student_info;
set SASHELP.CLASS;
label 
name = 'name_of_student'
Weight= "height_in_cm's"
Height ="weight_in_kg";
run;
proc print data=student_info label;
run;


