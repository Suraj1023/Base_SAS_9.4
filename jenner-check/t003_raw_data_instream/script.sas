/*
 1----Instream Data --------------
Instream data is a method of entering data into SAS by typing it directly 
into the SAS program instead of reading it from an external file.
it s a convenient and efficient way to enter small amounts of data into SAS for analysis.
*/;
data salary;
input lname $ id sex $ salary age;
cards;
Smith      1028 M     .       .
Williams   1337 F    3500    49
Brun       1829 .   14800    56
Agassi     1553 F   11800    65
Vernon     1626 M  129000    60
  ;
proc print data=salary;
run;
/* 
2---Entering data for more than one case on the same line----------
@@ symbol tells SAS to hold the current input line and read the next input line as well

*/
data test;
   input x y group $ @@;
   datalines;
1  2 A   3 12 A   15 22 B   17 29 B   11 44 C   13 29 C	  
7 21 D  11 29 D   16 19 E   25 27 E   41 12 F   17 19 F
;
proc print data=test;
run;
/*  
-----Reading data from external files-----
infile "" dlm= dsd missover  for tab('09'X)
*/
data class;
infile datalines missover ;
input lname :$12. sex $ age height sbp;      
datalines;
Warren F 29 68 139
Kalbfleisch F 35 64 120
Pierce M . . 112
Walker F 22 56 133
Rogers M 45 68 145
Baldwin M 47 72 128
Mims F 48 67 152
Lambini F 36 . 120
Gossert M . 73 139
;
run;
*------------------------------------------------------------------------------------;
/* 
@ : 
+n <+1>: move the pointer one column to the right
/ move the pointer to the next line
*/ 
data scores; * formated input ;
   input name $12. +4 score1 comma5. +6 score2 comma5.;
   datalines;
Riley           1,132      1,187
Henderson       1,015      1,102
;
