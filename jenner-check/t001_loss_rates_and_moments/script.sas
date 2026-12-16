data alior;
	informat data yymmdd10. alior_otwarcie 6.2 alior_zamkniecie 6.2;
	format data DDMMYYS10.;
	input data alior_otwarcie alior_zamkniecie;

	/* 	stopa strat */
	L_alior=round(((alior_otwarcie-alior_zamkniecie)/alior_otwarcie)*100, 0.0001);
	datalines;
2016-01-04 50.00 48.82
2016-01-05 48.82 47.70
2016-01-06 47.70 48.34
2016-01-07 48.34 46.12
2016-01-08 46.12 45.99
2016-01-11 45.99 43.91
2016-01-12 43.91 44.88
2016-01-13 44.88 45.06
2016-01-14 45.06 46.28
2016-01-15 46.28 45.81
2016-01-18 45.81 46.17
2016-01-19 46.17 45.91
2016-01-20 45.91 45.23
2016-01-21 45.23 45.36
2016-01-22 45.36 44.22
2016-01-25 44.22 43.91
2016-01-26 43.91 44.52
2016-01-27 44.52 44.57
2016-01-28 44.57 44.20
2016-01-29 44.20 46.14
2016-02-01 46.14 46.19
2016-02-02 46.19 45.65
2016-02-03 45.65 45.80
2016-02-04 45.80 45.32
2016-02-05 45.32 44.97
2016-02-08 44.97 44.66
2016-02-09 44.66 46.47
2016-02-10 46.47 46.49
2016-02-11 46.49 46.65
2016-02-12 46.65 47.28
2016-02-15 47.28 49.19
2016-02-16 49.19 48.97
2016-02-17 48.97 48.36
2016-02-18 48.36 50.75
2016-02-19 50.75 49.27
2016-02-22 49.27 48.91
2016-02-23 48.91 49.56
2016-02-24 49.56 51.82
2016-02-25 51.82 50.84
2016-02-26 50.84 48.37
;
run;

data pko;
	informat data yymmdd10. pko_otwarcie 6.2 pko_zamkniecie 6.2;
	format data DDMMYYS10.;
	input data pko_otwarcie pko_zamkniecie;

	/* 	stopa strat */
	L_pko=round(((pko_otwarcie-pko_zamkniecie)/pko_otwarcie)*100, 0.0001);
	datalines;
2016-01-04 30.00 30.40
2016-01-05 30.40 30.08
2016-01-06 30.08 29.85
2016-01-07 29.85 30.13
2016-01-08 30.13 30.26
2016-01-11 30.26 30.44
2016-01-12 30.44 30.18
2016-01-13 30.18 30.96
2016-01-14 30.96 31.89
2016-01-15 31.89 31.91
2016-01-18 31.91 31.62
2016-01-19 31.62 32.08
2016-01-20 32.08 32.39
2016-01-21 32.39 31.72
2016-01-22 31.72 31.43
2016-01-25 31.43 32.09
2016-01-26 32.09 32.03
2016-01-27 32.03 31.82
2016-01-28 31.82 31.96
2016-01-29 31.96 31.94
2016-02-01 31.94 31.94
2016-02-02 31.94 30.71
2016-02-03 30.71 31.78
2016-02-04 31.78 31.91
2016-02-05 31.91 31.35
2016-02-08 31.35 31.96
2016-02-09 31.96 32.16
2016-02-10 32.16 32.17
2016-02-11 32.17 32.84
2016-02-12 32.84 34.32
2016-02-15 34.32 34.70
2016-02-16 34.70 35.80
2016-02-17 35.80 37.34
2016-02-18 37.34 36.58
2016-02-19 36.58 36.20
2016-02-22 36.20 36.76
2016-02-23 36.76 35.50
2016-02-24 35.50 35.31
2016-02-25 35.31 36.22
2016-02-26 36.22 36.98
;
run;

/* STATYSTYKI OPISOWE*/
proc univariate data=alior;
	var L_alior;
	output out=alior_stat n=N min=Min max=Max mean=Srednia median=Mediana 
		var=Wariancja std=STD skew=Skosnosc kurt=Kurtoza;
run;

proc transpose data=alior_stat out=alior_stat(drop=_LABEL_ 
		rename=(_NAME_=Moment COL1=alior_m));
run;

proc univariate data=pko;
	var L_pko;
	output out=pko_stat n=N min=Min max=Max mean=Srednia median=Mediana 
		var=Wariancja std=STD skew=Skosnosc kurt=Kurtoza;
run;

proc transpose data=pko_stat out=pko_stat(drop=_LABEL_ rename=(_NAME_=Moment 
		COL1=pko_m));
run;

data aliorpko_stat;
	merge alior_stat pko_stat;
	input number;
	datalines;
1
4
7
8
6
9
3
5
2
;
run;

proc sort data=aliorpko_stat;
	by number;
run;

data aliorpko_stat;
	set aliorpko_stat;
	drop number;
run;

proc report data=aliorpko_stat nowd;
	column moment ('Momenty' alior_m pko_m);
	define moment / '    ' style(column)=[fontweight=bold] display;
	define alior_m / 'Alior Bank S.A.' display;
	define pko_m / 'PKO Bank Polski S.A.' display;
run;
