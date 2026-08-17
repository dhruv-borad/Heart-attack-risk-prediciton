/* Adapted from "DSC 323_423 final project.sas" (dhruv-borad/Heart-attack-risk-prediciton)
   Original section: PROC CORR correlation table + PROC REG multiple linear
   regression of `output` on the full clinical/demographic predictor set, with
   VIF diagnostics -- the script's variable-screening step before its reduced
   "heart_new" model.
   Substitution: the original `proc import datafile = "heart.csv"` read the
   repo's individual-level clinical records; replaced here with an inline
   DATALINES block carrying the same 14-column schema and realistic synthetic
   value ranges, so the bundle is self-contained. Model statements and
   options below are unchanged from the original. */

data heart;
  input age sex cp trtbps chol fbs restecg thalachh exng oldpeak slp caa thall output;
  datalines;
52 1 0 125 212 0 1 168 0 1.0 2 2 3 0
53 1 0 140 203 1 0 155 1 3.1 0 0 3 0
70 1 0 145 174 0 1 125 1 2.6 0 0 3 0
61 1 0 148 203 0 1 161 0 0.0 2 1 3 0
62 0 0 138 294 1 1 106 0 1.9 1 3 2 0
58 0 0 100 248 0 0 122 0 1.0 1 0 2 1
58 1 0 114 318 0 2 140 0 4.4 0 3 1 0
55 1 0 160 289 0 0 145 1 0.8 1 1 3 0
46 1 0 120 249 0 0 144 0 0.8 2 0 3 0
54 1 0 122 286 0 0 116 1 3.2 1 2 2 0
71 0 0 112 149 0 1 125 0 1.6 1 0 2 1
43 1 0 132 247 1 0 143 1 0.1 1 4 3 0
34 0 1 118 210 0 1 192 0 0.7 2 0 2 1
51 1 2 94 227 0 1 154 1 0.0 2 1 3 1
52 1 1 120 325 0 1 172 0 0.2 2 0 2 1
34 0 1 118 210 0 1 192 0 0.7 2 0 2 1
51 1 2 100 222 0 1 143 1 1.2 1 0 2 1
54 1 0 110 239 0 1 126 0 2.8 1 1 3 0
50 0 0 110 254 0 0 159 0 0.0 2 0 2 1
41 1 1 135 203 0 1 132 0 0.0 1 0 1 1
44 1 2 140 235 0 0 180 0 0.0 2 0 2 1
57 1 0 150 276 0 0 112 1 0.6 1 1 1 0
60 1 0 145 282 0 0 142 1 2.8 1 2 3 0
64 1 0 120 246 0 0 96 1 2.2 0 1 2 0
43 1 0 115 303 0 1 181 0 1.2 1 0 3 0
59 1 0 138 271 0 0 182 0 0.0 2 0 2 1
57 0 0 140 241 0 1 123 1 0.2 1 0 3 0
45 1 3 110 264 0 1 132 0 1.2 1 0 3 0
68 1 0 144 193 1 1 141 0 3.4 1 2 3 0
57 1 0 130 131 0 1 115 1 1.2 1 1 3 0
;
run;

title "correlation table";
proc corr data = heart;
var output sex cp trtbps chol fbs restecg thalachh exng oldpeak slp caa thall age;
run;

proc reg data = heart;
model output = sex cp trtbps chol fbs restecg thalachh exng oldpeak slp caa thall age/vif;
run;
