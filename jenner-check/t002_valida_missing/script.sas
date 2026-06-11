/* Tratamiento.sas — validación de valores faltantes en campos clave
   del dataset PAX de acuerdos de paz.
   Adaptación de %valida_missing de Tratamiento.sas — PEC2_Visualizacion */

proc sql;
    Create table work.validacion_missing as
        Select "Con" as campo, count(*) as num_missing,
               17 as total_registros
        From pax_all_agreements_data
        Where Con = ''
    union all
        Select "Contp" as campo, count(*) as num_missing,
               17 as total_registros
        From pax_all_agreements_data
        Where Contp = ''
    union all
        Select "Reg" as campo, count(*) as num_missing,
               17 as total_registros
        From pax_all_agreements_data
        Where Reg = ''
    union all
        Select "Dat" as campo, count(*) as num_missing,
               17 as total_registros
        From pax_all_agreements_data
        Where Dat = ''
    union all
        Select "Agtp" as campo, count(*) as num_missing,
               17 as total_registros
        From pax_all_agreements_data
        Where Agtp = ''
    union all
        Select "Stage" as campo, count(*) as num_missing,
               17 as total_registros
        From pax_all_agreements_data
        Where Stage = ''
    union all
        Select "Loc1ISO" as campo, count(*) as num_missing,
               17 as total_registros
        From pax_all_agreements_data
        Where Loc1ISO = '';
quit;

proc print data=work.validacion_missing;
    title "Validación de valores faltantes por campo — dataset PAX";
run;
