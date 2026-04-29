/******* TABLA pa_parroquia ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_parroquia', 'Tabla de parroquías', 'V');

/******* TABLA AZUAY ******/
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'01','BELLAVISTA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'02','CAÑARIBAMBA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'03','EL BATÁN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'04','EL SAGRARIO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'05','EL VECINO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'06','GIL RAMÍREZ DÁVALOS', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'07','HUAYNACÁPAC', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'08','MACHÁNGARA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'09','MONAY', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'10','SAN BLAS', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'11','SAN SEBASTIÁN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'12','SUCRE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'13','TOTORACOCHA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'14','YANUNCAY', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'15','HERMANO MIGUEL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'16','CUENCA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'17','BAÑOS', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'18','CUMBE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'19','CHAUCHA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'20','CHECA (JIDCAY)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'21','CHIQUINTAD', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'22','LLACAO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'23','MOLLETURO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'24','NULTI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'25','OCTAVIO CORDERO PALACIOS (SANTA ROSA)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'26','PACCHA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'27','QUINGEO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'28','RICAURTE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'29','SAN JOAQUÍN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'30','SANTA ANA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'31','SAYAUSÍ', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'32','SIDCAY', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'33','SININCAY', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'34','TARQUI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'35','TURI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'36','VALLE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'37','VICTORIA DEL PORTETE (IRQUIS)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'38','GIRÓN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'39','ASUNCIÓN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'40','SAN GERARDO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'41','GUALACEO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'42','CHORDELEG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'43','DANIEL CÓRDOVA TORAL (EL ORIENTE)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'44','JADÁN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'45','MARIANO MORENO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'46','PRINCIPAL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'47','REMIGIO CRESPO TORAL (GÚLAG)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'48','SAN JUAN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'49','ZHIDMAD', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'50','LUIS CORDERO VEGA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'51','SIMÓN BOLÍVAR (CAB. EN GAÑANZOL)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '04'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'52','NABÓN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '04'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'53','COCHAPATA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '04'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'54','EL PROGRESO (CAB.EN ZHOTA)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '04'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'55','LAS NIEVES (CHAYA)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '04'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'56','OÑA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'57','PAUTE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'58','AMALUZA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'59','BULÁN (JOSÉ VÍCTOR IZQUIERDO)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'60','CHICÁN (GUILLERMO ORTEGA)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'61','EL CABO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'62','GUACHAPALA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'63','GUARAINAG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'64','PALMAS', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'65','PAN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'66','SAN CRISTÓBAL (CARLOS ORDÓÑEZ LAZO)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'67','SEVILLA DE ORO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'68','TOMEBAMBA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '05'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'69','DUG DUG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '06'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'70','PUCARÁ', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '06'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'71','CAMILO PONCE ENRÍQUEZ (CAB. EN RÍO 7 DE MOLLEPONGO)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '06'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'72','SAN RAFAEL DE SHARUG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '07'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'73','SAN FERNANDO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '07'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'74','CHUMBLÍN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '08'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'75','SANTA ISABEL (CHAGUARURCO)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '08'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'76','ABDÓN CALDERÓN (LA UNIÓN)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '08'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'77','EL CARMEN DE PIJILÍ', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '08'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'78','ZHAGLLI (SHAGLLI)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '08'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'79','SAN SALVADOR DE CAÑARIBAMBA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '09'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'80','SIGSIG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '09'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'81','CUCHIL (CUTCHIL)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '09'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'82','GIMA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '09'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'83','GUEL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '09'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'84','LUDO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '09'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'85','SAN BARTOLOMÉ', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '09'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'86','SAN JOSÉ DE RARANGA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '10'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'87','SAN FELIPE DE OÑA CABECERA CANTONAL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '10'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'88','SUSUDEL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '11'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'89','CHORDELEG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '11'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'90','PRINCIPAL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '11'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'91','LA UNIÓN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '11'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'92','LUIS GALARZA ORELLANA (CAB.EN DELEGSOL)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '11'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'93','SAN MARTÍN DE PUZHIO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '12'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'94','EL PAN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '12'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'95','AMALUZA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '12'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'96','PALMAS', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '12'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'97','SAN VICENTE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '13'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'98','SEVILLA DE ORO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '13'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'99','AMALUZA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '13'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'100','PALMAS', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '14'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'101','GUACHAPALA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '15'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'102','CAMILO PONCE ENRÍQUEZ', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '15'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'),'103','EL CARMEN DE PIJILÍ', 'V');

/******* TABLA BOLIVAR ******/
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '104', 'ÁNGEL POLIBIO CHÁVES', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '105', 'GABRIEL IGNACIO VEINTIMILLA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '106', 'GUANUJO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '107', 'GUARANDA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '108', 'FACUNDO VELA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '109', 'GUANUJO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '110', 'JULIO E. MORENO (CATANAHUÁN GRANDE)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '111', 'LAS NAVES', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '112', 'SALINAS', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '113', 'SAN LORENZO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '114', 'SAN SIMÓN (YACOTO)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '115', 'SANTA FÉ (SANTA FÉ)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '116', 'SIMIÁTUG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '16'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '117', 'SAN LUIS DE PAMBIL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '17'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '118', 'CHILLANES', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '17'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '119', 'SAN JOSÉ DEL TAMBO (TAMBOPAMBA)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '18'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '120', 'SAN JOSÉ DE CHIMBO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '18'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '121', 'ASUNCIÓN (ASANCOTO)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '18'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '122', 'CALUMA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '18'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '123', 'MAGDALENA (CHAPACOTO)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '18'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '124', 'SAN SEBASTIÁN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '18'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '125', 'TELIMBELA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '19'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '126', 'ECHEANDÍA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '20'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '127', 'SAN MIGUEL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '20'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '128', 'BALSAPAMBA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '20'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '129', 'BILOVÁN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '20'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '130', 'RÉGULO DE MORA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '20'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '131', 'SAN PABLO (SAN PABLO DE ATENAS)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '20'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '132', 'SANTIAGO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '20'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '133', 'SAN VICENTE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '21'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '134', 'CALUMA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '22'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '135', 'LAS MERCEDES', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '22'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '136', 'LAS NAVES', 'V');

/******* TABLA CAÑAR ******/
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '137', 'AURELIO BAYAS MARTÍNEZ', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '138', 'AZOGUES', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '139', 'BORRERO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '140', 'SAN FRANCISCO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '141', 'AZOGUES', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '142', 'COJITAMBO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '143', 'DÉLEG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '144', 'GUAPÁN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '145', 'JAVIER LOYOLA (CHUQUIPATA)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '146', 'LUIS CORDERO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '147', 'PINDILIG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '148', 'RIVERA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '149', 'SAN MIGUEL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '150', 'SOLANO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '23'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '151', 'TADAY', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '24'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '152', 'BIBLIÁN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '24'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '153', 'NAZÓN (CAB. EN PAMPA DE DOMÍNGUEZ)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '24'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '154', 'SAN FRANCISCO DE SAGEO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '24'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '155', 'TURUPAMBA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '24'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '156', 'JERUSALÉN', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '157', 'CAÑAR', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '158', 'CHONTAMARCA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '159', 'CHOROCOPTE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '160', 'GENERAL MORALES (SOCARTE)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '161', 'GUALLETURO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '162', 'HONORATO VÁSQUEZ (TAMBO VIEJO)', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '163', 'INGAPIRCA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '164', 'JUNCAL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '165', 'SAN ANTONIO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '166', 'SUSCAL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '167', 'TAMBO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '168', 'ZHUD', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '169', 'VENTURA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '25'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '170', 'DUCUR', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '26'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '171', 'LA TRONCAL', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '26'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '172', 'MANUEL J. CALLE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '26'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '173', 'PANCHO NEGRO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '27'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '174', 'EL TAMBO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '28'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '175', 'DÉLEG', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '28'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '176', 'SOLANO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton') and ca_codigo = '29'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_parroquia'), '177', 'SUSCAL', 'V');
