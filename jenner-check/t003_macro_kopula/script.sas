data transformacja;
	call streaminit(1234);
	do i=1 to 100;
		u=rand('uniform');
		v=min(0.999, max(0.001, 0.6*u+0.4*rand('uniform')));
		L_alior=quantile('Normal', u, 2.4483, 10.362);
		L_pko=quantile('Normal', v, 0.277, 7.0965);
		output;
	end;
	drop i;
run;

/* Obliczenie miar ryzyka dla portfela dwuwymiarowego */
%macro Kopula (a);
	data div;
		set transformacja;
		L=&a*L_alior+(1-&a)*L_pko;
	run;

	proc univariate data=div;
		var L;
	run;

	proc sort data=div out=div_sort;
		by descending L;

	proc means data=div_sort (obs=50) mean;
		var L;
	run;

%mend;

%Kopula (0) %Kopula (0.1) %Kopula (0.2) %Kopula (0.3) %Kopula (0.4) 
	%Kopula (0.5) %Kopula (0.6) %Kopula (0.7) %Kopula (0.8) %Kopula (0.9) 
	%Kopula (1)
