/******* TABLA pa_canton ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_canton', 'Tabla de cantones', 'V');
/******* TABLA AZUAY ******/
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'01','CUENCA', '01', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'02','GIRÓN', '02', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'03','GUALACEO', '03', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'04','NABÓN', '04', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'05','PAUTE', '05', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'06','PUCARA', '06', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'07','SAN FERNANDO', '07', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'08','SANTA ISABEL', '08', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'09','SIGSIG', '09', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'10','OÑA', '10', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'11','CHORDELEG', '11', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'12','EL PAN', '12', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'13','SEVILLA', '13', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'14','GUACHAPALA', '14', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '01'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'15','CAMILO PONCE ENRÍQUEZ', '15', 'V');

/******* TABLA BOLIVAR ******/
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'16','GUARANDA', '01', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'17','CHILLANES', '02', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'18','CHIMBO', '03', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'19','ECHEANDÍA', '04', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'20','SAN MIGUEL', '05', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'21','CALUMA', '06', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '02'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'22','LAS NAVES', '07', 'V');

/******* TABLA BOLIVAR ******/
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'23','AZOGUES', '01', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'24','BIBLIÁN', '02', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'25','CAÑAR', '03', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'26','LA TRONCAL', '04', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'27','EL TAMBO', '05', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'28','DÉLEG', '06', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia') and ca_codigo = '03'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_canton'),'29','SUSCAL', '07', 'V');