* use macro variable ;
%Let height = 60;
%Let weight =100 ;
%Let Sex = 'M';
title1 'proc print statement' ;
proc print data=SAShelp.CLASS;
where height > &height AND weight > &weight
 AND Sex =&sex;
run;
title1;
title2 'roc report statement';
PROC REPORT DATA=SASHELP.CLASS;
WHERE SEX=&SEX;
RUN;
title2;

* RETAIN & delete statement;
data retain_delete (drop=name height weight age);
set sashelp.class;
if SEX =&sex then Delete ;
length condition $6 ;
if height < &height and weight<&weight 
then condition = 'weak';
else condition = 'strong';
retain height_  50;
cum_height= height_ + height;
run;
proc print data=retain_delete;
run;
proc freq data=retain_delete;
table condition;
run;





