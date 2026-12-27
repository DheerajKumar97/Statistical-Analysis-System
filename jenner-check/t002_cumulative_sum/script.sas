
/*=============================================================================================*/
/* 1)  DATASET MANIPULATION */
/*=============================================================================================*/

data sample_char_num (rename=(gender_code=gender) drop=gender);
 input gender $; 
 if upcase(gender) = 'M' then gender_code=1;/*assign 1 to male*/ 
 if upcase(gender) = 'F' then gender_code=2;/*assign 0 to female*/ 
/*if gender_code = 1;/*to filter male(1) rows*/ 
datalines;
m 
F
M 
F
;
run;

data test;
set sample_char_num;
where gender eq 1;
run;

/*=============================================================================================*/
/* 2)  GETTING CUMMULATIVE SUM */
/*=============================================================================================*/

data have;
input ID  AMT;
cards;

10 150
10 100
25 150
25 150
25 150
30 600
30 300
;
run;
proc print data = have;


data want;
  set have;
  by id notsorted;
  if first.id then sumbyid+0;
    sumbyid+amt;
run;
proc print data = want;

