options obs=100;

/* Muestra del dataset PAX de acuerdos de paz — datos reales del repositorio */
data pax_all_agreements_data;
    length Con $40 Contp $30 Reg $35 Dat $12
           Status $35 Agtp $12 Stage $8 Loc1ISO $4;
    infile datalines dsd missover;
    input Con $ Contp $ Reg $ Dat $ Status $ Agtp $ Stage $ Loc1ISO $;
datalines;
Afghanistan,Government/territory,Europe and Eurasia,2019-07-08,Multiparty signed/agreed,Intra,Pre,AFG
Afghanistan,Government,Europe and Eurasia,2016-09-22,Multiparty signed/agreed,Intra,SubPar,AFG
Afghanistan,Government,Europe and Eurasia,2014-09-21,Multiparty signed/agreed,Intra,Imp,AFG
Afghanistan,Government,Europe and Eurasia,2012-07-08,Multiparty signed/agreed,InterIntra,Imp,AFG
Afghanistan,Government,Europe and Eurasia,2011-12-05,Multiparty signed/agreed,InterIntra,Pre,AFG
Afghanistan,Government,Europe and Eurasia,2011-11-02,Multiparty signed/agreed,InterIntra,Imp,AFG
Afghanistan,Government,Europe and Eurasia,2010-07-22,Multiparty signed/agreed,InterIntra,Imp,AFG
Afghanistan,Government,Europe and Eurasia,2010-06-06,Multiparty signed/agreed,Intra,Pre,AFG
Colombia,Government,Americas,2016-11-24,Multiparty signed/agreed,Intra,Imp,COL
Colombia,Government,Americas,2016-08-25,Unilateral,Intra,Ren,COL
Colombia,Government,Americas,2012-08-26,Multiparty signed/agreed,Intra,Pre,COL
Colombia,Government,Americas,2005-07-15,Multiparty signed/agreed,Intra,Imp,COL
Spain,Government,Europe and Eurasia,2006-03-22,Multiparty signed/agreed,Intra,Ren,ESP
Spain,Government,Europe and Eurasia,1998-09-18,Multiparty signed/agreed,Intra,Pre,ESP
Philippines,Government,Asia and Pacific,2014-03-27,Multiparty signed/agreed,Intra,Imp,PHL
Philippines,Government,Asia and Pacific,2012-10-15,Multiparty signed/agreed,Intra,Pre,PHL
Israel,Government,Middle East and North Africa,1993-09-13,Multiparty signed/agreed,InterIntra,Imp,ISR
Sudan,Government,Africa,2011-07-09,Multiparty signed/agreed,Intra,Imp,SDN
Sudan,Government,Africa,2005-01-09,Multiparty signed/agreed,Intra,Imp,SDN
Northern Ireland,Government,Europe and Eurasia,1998-04-10,Multiparty signed/agreed,Intra,Imp,GBR
;
run;
