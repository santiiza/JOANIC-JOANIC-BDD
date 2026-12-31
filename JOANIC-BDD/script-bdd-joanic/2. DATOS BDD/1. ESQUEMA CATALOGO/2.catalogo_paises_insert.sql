/******* TABLA pa_pais ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_pais', 'Tabla de paises', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AS','AMERICAN SAMOA','ASM','016','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AR','ARGENTINA','ARG','032','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BO','BOLIVIA','BOL','068','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BR','BRASIL','BRA','076','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CA','CANADA','CAN','124','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CO','COLOMBIA','COL','170','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CR','COSTA RICA','CRI','188','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CU','CUBA','CUB','192','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CL','CHILE','CHL','152','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AI','ANGUILA','AIA','660','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'US','ESTADOS UNIDOS','USA','840','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GT','GUATEMALA','GTM','320','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'HT','HAITI','HTI','332','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'HN','HONDURAS','HND','340','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'JM','JAMAICA','JAM','388','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'FK','MALVINAS ISLAS (FALKLAND)','FLK','238','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MX','MEXICO','MEX','484','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NI','NICARAGUA','NIC','558','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PA','PANAMA','PAN','591','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PY','PARAGUAY','PRY','600','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PE','PERU','PER','604','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PR','PUERTO RICO','PRI','630','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'DO','REPUBLICA DOMINICANA','DOM','214','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SV','EL SALVADOR','SLV','222','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TT','TRINIDAD Y TOBAGO','TTO','780','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'UY','URUGUAY','URY','858','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'VE','VENEZUELA','VEN','862','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CW','CURAZAO','CUW','531','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BS','BAHAMAS','BHS','044','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BB','BARBADOS','BRB','052','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GD','GRANADA','GRD','308','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GY','GUYANA','GUY','328','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SR','SURINAM','SUR','740','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AG','ANTIGUA Y BARBUDA','ATG','028','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BZ','BELICE','BLZ','084','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'DM','DOMINICA','DMA','212','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KN','SAN CRISTOBAL Y NEVIS','KNA','659','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LC','SANTA LUCIA','LCA','662','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'VC','SAN VICENTE Y LAS GRANAD.','VCT','670','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AW','ARUBA','ABW','533','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BM','BERMUDA','BMU','060','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GP','GUADALUPE','GLP','312','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GF','GUYANA FRANCESA','GUF','254','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KY','ISLAS CAIMAN','CYM','136','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'VG','ISLAS VIRGENES (BRITANICAS)','VGB','092','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MQ','MARTINICA','MTQ','474','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MS','MONTSERRAT ISLA','MSR','500','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TC','TURCAS Y CAICOS ISLAS','TCA','796','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'VI','VIRGENES, ISLAS (NORT.AMER.)','VIR','850','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'EC','ECUADOR','ECU','218','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AL','ALBANIA','ALB','008','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'DE','ALEMANIA','DEU','276','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AT','AUSTRIA','AUT','040','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BE','BELGICA','BEL','056','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BG','BULGARIA','BGR','100','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'DK','DINAMARCA','DNK','208','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ES','ESPAÑA','ESP','724','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'FR','FRANCIA','FRA','250','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'FI','FINLANDIA','FIN','246','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GB','REINO UNIDO','GBR','826','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GR','GRECIA','GRC','300','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NL','PAISES BAJOS (HOLANDA)','NLD','528','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'HU','HUNGRIA','HUN','348','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'IE','IRLANDA','IRL','372','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'IS','ISLANDIA','ISL','352','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'IT','ITALIA','ITA','380','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LU','LUXEMBURGO','LUX','442','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MT','MALTA','MLT','470','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NO','NORUEGA','NOR','578','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PL','POLONIA','POL','616','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PT','PORTUGAL','PRT','620','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'RO','RUMANIA','ROU','642','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SE','SUECIA','SWE','752','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CH','SUIZA','CHE','756','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'UA','UCRANIA','UKR','804','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'RU','RUSIA','RUS','643','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AD','ANDORRA','AND','020','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LI','LIECHTENSTEIN','LIE','438','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MC','MONACO','MCO','492','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SM','SAN MARINO','SMR','674','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'VA','VATICANO (SANTA SEDE)','VAT','336','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GI','GIBRALTAR','GIB','292','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BY','BELARUS','BLR','112','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BA','BOSNIA Y HERZEGOVINA','BIH','070','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'HR','CROACIA','HRV','191','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SI','ESLOVENIA','SVN','705','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'EE','ESTONIA','EST','233','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GE','GEORGIA','GEO','268','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GL','GROENLANDIA','GRL','304','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LV','LETONIA','LVA','428','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LT','LITUANIA','LTU','440','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MD','MOLDOVA','MDA','498','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MK','MACEDONIA (NORTE)','MKD','807','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SK','ESLOVAQUIA','SVK','703','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'FO','ISLAS FAROE','FRO','234','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'RS','SERBIA','SRB','688','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ME','MONTENEGRO','MNE','499','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GG','GUERNSEY','GGY','831','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'JE','JERSEY','JEY','832','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'IM','ISLE OF MAN','IMN','833','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AF','AFGANISTAN','AFG','004','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SA','ARABIA SAUDITA','SAU','682','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MM','MYANMAR (BURMA)','MMR','104','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KH','CAMBOYA','KHM','116','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KP','COREA NORTE','PRK','408','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TW','TAIWAN (CHINA)','TWN','158','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PH','FILIPINAS','PHL','608','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'IN','INDIA','IND','356','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ID','INDONESIA','IDN','360','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'IQ','IRAK','IRQ','368','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'IR','IRAN (REPUBLICA ISLAMICA)','IRN','364','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'IL','ISRAEL','ISR','376','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'JP','JAPON','JPN','392','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'JO','JORDANIA','JOR','400','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KW','KUWAIT','KWT','414','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LA','LAOS, REP. POP. DEMOC.','LAO','418','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LB','LIBANO','LBN','422','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MY','MALASIA','MYS','458','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MN','MONGOLIA (MANCHURIA)','MNG','496','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PK','PAKISTAN','PAK','586','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SY','SIRIA','SYR','760','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TH','TAILANDIA','THA','764','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BH','BAHREIN','BHR','048','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BD','BANGLADESH','BGD','050','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BT','BUTAN','BTN','064','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KR','COREA DEL SUR','KOR','410','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CN','CHINA POPULAR','CHN','156','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CY','CHIPRE','CYP','196','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AE','EMIRATOS ARABES UNIDOS','ARE','784','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'QA','QATAR','QAT','634','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MV','MALDIVAS','MDV','462','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NP','NEPAL','NPL','524','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'OM','OMAN','OMN','512','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SG','SINGAPUR','SGP','702','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LK','SRI LANKA (CEILAN)','LKA','144','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'VN','VIETNAM','VNM','704','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'YE','YEMEN','YEM','887','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BN','BRUNEI DARUSSALAM','BRN','096','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TR','TURQUIA','TUR','792','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AZ','AZERBAIJAN','AZE','031','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KZ','KAZAJSTAN','KAZ','398','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KG','KIRGUIZISTAN','KGZ','417','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TJ','TAJIKISTAN','TJK','762','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TM','TURKMENISTAN','TKM','795','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'UZ','UZBEKISTAN','UZB','860','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PS','PALESTINA','PSE','275','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'HK','HONG KONG','HKG','344','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MO','MACAO','MAC','446','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AM','ARMENIA','ARM','051','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BF','BURKINA FASO','BFA','854','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'DZ','ARGELIA','DZA','012','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BI','BURUNDI','BDI','108','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CM','CAMERUN','CMR','120','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CG','CONGO','COG','178','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CD','ZAIRE (HOY RDC)','COD','180','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ET','ETIOPIA','ETH','231','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GM','GAMBIA','GMB','270','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GN','GUINEA','GIN','324','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LR','LIBERIA','LBR','430','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MG','MADAGASCAR','MDG','450','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MW','MALAWI','MWI','454','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ML','MALI','MLI','466','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MA','MARRUECOS','MAR','504','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MR','MAURITANIA','MRT','478','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NG','NIGERIA','NGA','566','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ZW','ZIMBABWE (RHODESIA)','ZWE','716','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SN','SENEGAL','SEN','686','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SD','SUDAN','SDN','729','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ZA','SUDAFRICA (CISKEI)','ZAF','710','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SL','SIERRA LEONA','SLE','694','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TZ','TANZANIA','TZA','834','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'UG','UGANDA','UGA','800','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ZM','ZAMBIA','ZMB','894','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BJ','BENIN','BEN','204','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BW','BOTSWANA','BWA','072','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CF','REPUBLICA CENTROAFRICANA','CAF','140','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CI','COSTA DE MARFIL','CIV','384','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TD','CHAD','TCD','148','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'EG','EGIPTO','EGY','818','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GA','GABON','GAB','266','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GH','GHANA','GHA','288','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GW','GUINEA-BISSAU','GNB','624','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GQ','GUINEA ECUATORIAL','GNQ','226','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KE','KENIA','KEN','404','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LS','LESOTHO','LSO','426','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MU','MAURICIO','MUS','480','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MZ','MOZAMBIQUE','MOZ','508','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NE','NIGER','NER','562','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'RW','RWANDA','RWA','646','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SC','SEYCHELLES','SYC','690','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'EH','SAHARA OCCIDENTAL','ESH','732','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SO','SOMALIA','SOM','706','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ST','SANTO TOME Y PRINCIPE','STP','678','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SZ','SWAZILANDIA (ESWATINI)','SWZ','748','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TG','TOGO','TGO','768','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TN','TUNEZ','TUN','788','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AO','ANGOLA','AGO','024','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CV','CABO VERDE','CPV','132','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KM','COMORAS','COM','174','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'DJ','DJIBOUTI','DJI','262','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NA','NAMIBIA','NAM','516','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'ER','ERITREA','ERI','232','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'RE','REUNION','REU','638','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SH','SANTA ELENA','SHN','654','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'LY','LIBIA','LBY','434','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'AU','AUSTRALIA','AUS','036','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NZ','NUEVA ZELANDA','NZL','554','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'WS','SAMOA OCCIDENTAL (SAMOA)','WSM','882','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'FJ','FIJI','FJI','242','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PG','PAPUA NUEVA GUINEA','PNG','598','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TO','TONGA','TON','776','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PW','PALAO (BELAU) ISLAS','PLW','585','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'KI','KIRIBATI','KIR','296','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MH','MARSHALL ISLAS','MHL','584','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'FM','MICRONESIA','FSM','583','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NR','NAURU','NRU','520','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SB','SALOMON ISLAS','SLB','090','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TV','TUVALU','TUV','798','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'VU','VANUATU','VUT','548','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'GU','GUAM','GUM','316','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CC','ISLAS COCOS (KEELING)','CCK','166','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CK','ISLAS COOK','COK','184','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'CX','ISLAS NAVIDAD (CHRISTMAS)','CXR','162','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NU','NIUE ISLA','NIU','570','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NF','NORFOLK ISLA','NFK','574','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'NC','NUEVA CALEDONIA','NCL','540','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PN','PITCAIRN, ISLA','PCN','612','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PF','POLINESIA FRANCESA','PYF','258','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TL','TIMOR DEL ESTE','TLS','626','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'TK','TOKELAU','TKL','772','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'WF','WALLIS Y FUTUNA, ISLAS','WLF','876','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'MP','NORTHERN MARIANA ISL','MNP','580','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'SX','SINT MAARTEN (DUTCH PART)','SXM','534','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'BL','SAINT BARTHELEMY','BLM','652','V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_valor_aux_2, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais'),'PM','ST. PIERRE AND MIQUE','SPM','666','V');