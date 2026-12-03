filename t temp;
/* sample rows standing in for the medals.csv download */
data _null_;
  file t;
  put 'Year,City,Sport,Discipline,NOC,Event,Event gender,Medal';
  put '1924,Chamonix,Skating,Figure skating,AUT,individual,M,Silver';
  put '1924,Chamonix,Skating,Figure skating,AUT,individual,W,Gold';
  put '1924,Chamonix,Skating,Figure skating,AUT,pairs,X,Gold';
  put '1924,Chamonix,Bobsleigh,Bobsleigh,BEL,four-man,M,Bronze';
  put '1924,Chamonix,Ice Hockey,Ice Hockey,CAN,ice hockey,M,Gold';
  put '1928,St. Moritz,Skeleton,Skeleton,USA,individual,M,Silver';
  put '1932,Lake Placid,Speed skating,Speed skating,USA,500m,M,Gold';
run;

/* Tell SAS to allow "nonstandard" names */
options validvarname=any;

/* import to a SAS data set */
proc import
  file=t
  out=work.medals1 replace
  dbms=csv;
run;

data casuser.medals1(promote=yes);
set work.medals1;
run;
