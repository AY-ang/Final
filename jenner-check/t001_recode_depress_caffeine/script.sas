/* mock stand-in for ada.alldata (merged NHANES DEMO_J / DR1TOT_J / DR2TOT_J / DPQ_J extract) */
libname ADA '.';
data ada.alldata;
  input seqn ridreth3 riagendr ridageyr indfmpir dmdeduc2 dr1tcaff dr2tcaff dpq010 dpq020 dpq030 dpq040 dpq050 dpq060 dpq070 dpq080 dpq090;
  datalines;
73001 3 1 45 3.29 1 274 48 1 3 0 3 0 0 0 2 2
73002 1 1 25 2.8 1 289 63 0 3 0 3 3 2 0 0 0
73003 6 1 38 2.15 5 60 292 1 3 0 0 3 3 0 1 0
73004 6 1 56 0.39 2 254 348 3 2 1 2 3 2 1 1 0
73005 2 1 25 2.91 5 253 175 2 1 3 0 0 3 2 0 1
73006 2 2 46 0.29 9 39 391 3 3 1 1 1 3 2 3 2
73007 1 1 37 2.42 9 33 31 1 3 2 1 2 1 0 2 1
73008 2 1 51 0.39 3 66 378 0 2 2 2 0 0 2 2 3
73009 3 1 47 4.33 3 361 212 7 2 0 0 0 0 0 0 0
73010 1 2 57 0.99 3 2 74 2 3 1 3 3 1 0 3 3
73011 7 1 49 4.51 9 286 200 2 2 2 0 2 2 0 0 0
73012 2 2 30 0.64 5 26 52 0 3 0 3 0 1 3 0 0
73013 2 2 29 3.21 3 308 186 2 0 0 2 2 2 2 1 0
73014 2 1 41 3.73 4 354 82 3 0 0 3 1 0 3 0 3
73015 3 1 64 4.24 5 187 85 1 0 3 3 3 1 0 3 0
73016 2 2 34 1.08 4 182 374 0 0 1 2 1 0 3 1 2
73017 7 2 43 0.49 1 116 240 0 1 0 2 3 3 0 2 1
73018 7 1 62 0.69 4 400 364 7 2 0 2 1 0 2 2 2
73019 7 1 66 0.88 2 14 77 3 2 0 3 3 2 1 0 3
73020 6 1 21 0.17 9 332 52 3 0 2 0 0 0 1 0 1
73021 6 1 57 1.7 5 214 67 0 1 2 3 3 2 3 0 3
73022 2 1 48 3.9 5 2 397 0 0 0 2 3 0 3 0 1
73023 7 2 26 4.43 1 127 97 1 0 0 3 2 3 0 0 2
73024 3 1 64 1.46 5 273 244 3 0 3 1 3 0 2 0 2
73025 1 2 48 1.65 9 123 219 0 0 1 0 0 1 0 1 0
73026 4 1 26 2.05 4 83 341 0 0 2 3 2 1 2 0 1
73027 3 1 66 1.89 3 283 234 7 0 2 1 3 3 1 3 0
73028 1 1 26 0.51 3 20 398 0 1 0 2 1 2 0 3 3
73029 6 2 64 1.7 3 29 352 0 2 0 1 0 0 1 0 3
73030 2 1 36 4.33 4 5 173 3 2 1 3 0 0 3 0 0
73031 2 2 23 0.99 3 321 156 3 0 1 2 3 0 1 1 0
73032 3 1 20 0.19 5 282 97 3 2 0 2 0 2 2 3 2
73033 6 2 64 1.15 2 175 101 0 2 1 0 0 0 0 1 2
73034 2 1 25 3.36 4 259 343 1 3 0 1 0 2 0 0 1
73035 4 1 36 1.88 3 280 165 0 0 1 0 1 0 0 1 2
73036 1 2 37 2.56 2 127 258 7 0 1 0 0 2 3 0 2
73037 1 2 39 3.19 1 299 270 0 3 2 1 2 0 1 3 0
73038 1 2 66 3.54 5 71 268 3 3 0 3 0 0 0 0 0
73039 7 2 26 1.95 4 285 25 0 3 0 2 1 0 2 0 3
73040 6 1 62 2.68 9 377 242 1 0 1 0 0 0 2 2 2
;
run;

/* recoding */
data alldata;
set ada.alldata;

rename ridreth3=race riagendr=gender ridageyr=age indfmpir=income dmdeduc2=education;

if dr1tcaff=. then delete;
if dr2tcaff=. then delete;
caff = (dr1tcaff + dr2tcaff)/2;

if dpq010>3 then delete;
if dpq020>3 then delete;
if dpq030>3 then delete;
if dpq040>3 then delete;
if dpq050>3 then delete;
if dpq060>3 then delete;
if dpq070>3 then delete;
if dpq080>3 then delete;
if dpq090>3 then delete;

depress = dpq010+dpq020+dpq030+dpq040+dpq050+dpq060+dpq070+dpq080+dpq090;

run;

data ada.rawdata;
set alldata; 
keep caff depress race gender age income education;
run;


data raw;
set ada.rawdata;

if depress=. then delete;
else if 0<=depress<=4 then depress_cat=1;
else if depress<=9 then depress_cat=2;
else if depress<=14 then depress_cat=3;
else if depress<=19 then depress_cat=4;
else depress_cat=5;

if race=. then delete;
else if race=3 then race_cat=1;
else if 1<=race<=2 then race_cat=2;
else if race=4 then race_cat=3;
else if race=6 then race_cat=4;
else if race=7 then race_cat=5;

if age=. then delete;
else if 20<=age<30 then age_cat=1;
else if age<50 then age_cat=2;
else if age<=65 then age_cat=3;
else delete;

if income=. then delete;
else if 0<income<0.5 then income_cat=1;
else if income<=1.3 then income_cat=2;
else if income<=2.5 then income_cat=3; 
else if income>2.5 then income_cat=4;

if 0<education<3 then edu_cat=1;
else if education=3 then edu_cat=2;
else if education=4 then edu_cat=3;
else if education=5 then edu_cat=4;
else delete;

proc format;
	value depress_cat 1="no depression" 
					  2="mild depression" 
					  3="moderate depression" 
					  4="moderately severe depression" 
					  5="severe depression";

	value race_cat  1="Non-Hispanic White"
					2="Hispanic"
					3="Non-Hispanic Black"
					4="Non-Hispanic Asian"
					5="Other race";
	value gender	1="Male"
					2="Female";
	value age_cat	1="aged 20-29"
					2="aged 30-49"
					3="aged 50-65";
	value income_cat 1="< 50% of FPL"
					2="50%-130% of FPL"
					3="130%-250% of FPL"
					4=" > 250% of FPL";
	value edu_cat	1="less than high school"
					2="high school"
					3="some college"
					4="college";

proc print; 
run;

data ada.mydata;
set raw;
run;


/*linearity*/
ods graphics on;
proc reg data=ada.mydata;
model depress_cat=caff/ partial;
run;
quit;
ods graphics off;

run;
