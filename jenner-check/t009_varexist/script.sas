data work.fs_out; length valid 8 name $8; valid=1; name="a"; output; run;

%macro varexist(dsn=class,varname=age);
%local dsid vnum;
%let vnum=0;
%let dsid = %sysfunc(open(&dsn));
%if &dsid %then %do;
 %let vnum = %sysfunc(varnum(&dsid,&varname));
 %let dsid = %sysfunc(close(&dsid));
%end;
&vnum
%mend varexist;

%if %varexist(dsn=work.fs_out,varname=valid) %then %do; %put 'hello world';%end;
