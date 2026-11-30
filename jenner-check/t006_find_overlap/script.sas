%let ID_Var=id;
data work.a; do id=1 to 10; output; end; run;
data work.b; do id=6 to 15; output; end; run;
%let _input1=work.a;
%let _input2=work.b;

/*      This code will find out if we have overlapping records based off of a unique record ID  */
proc sql;
   title 'A INTERSECT B';
   Create table overlap as select &ID_Var.  from &_input1.
   intersect
   select  &ID_Var. from &_input2.;
   select count(&ID_Var) as overlap_cnt from work.overlap;
QUIT;