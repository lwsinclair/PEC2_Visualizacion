/* Tratamiento.sas — selección de campos importantes del dataset PAX
   Fuente: Tratamiento.sas del repositorio PEC2_Visualizacion         */

data work.campos_importantes;
    set pax_all_agreements_data;
    keep Con
        Contp
        Reg
        Dat
        Agtp
        Status
        Stage
        Loc1ISO;
run;

proc print data=work.campos_importantes;
    title "Campos importantes del dataset PAX";
run;

proc freq data=work.campos_importantes;
    tables Stage / nocum;
    title "Distribución por etapa del acuerdo";
run;
