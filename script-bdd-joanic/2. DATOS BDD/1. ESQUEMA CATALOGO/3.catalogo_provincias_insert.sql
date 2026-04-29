/******* TABLA pa_provincia ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_provincia', 'Tabla de provincias', 'V');

INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'), '01', 'AZUAY', '01', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'02','BOLÍVAR', '02', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'03','CAÑAR', '03', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'04','CARCHI', '04', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'05','COTOPAXI', '05', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'06','CHIMBORAZO', '06', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'07','EL ORO', '07', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'08','ESMERALDAS', '08', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'09','GUAYAS', '09', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'10','IMBABURA', '10', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'11','LOJA', '11', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'12','LOS RÍOS', '12', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'13','MANABÍ', '13', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'14','MORONA SANTIAGO', '14', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'15','NAPO', '15', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'16','PASTAZA', '16', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'17','PICHINCHA', '17', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'18','TUNGURAHUA', '18', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'19','ZAMORA CHINCHIPE', '19', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'20','GALÁPAGOS', '20', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'21','SUCUMBÍOS', '21', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'22','ORELLANA', '22', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'23','SANTO DOMINGO DE LOS TSÁCHILAS', '23', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'24','SANTA ELENA', '24', 'V');
INSERT INTO catalogo.ca_catalogo(
            ca_id_superior, ta_id, ca_codigo, ca_valor, ca_valor_aux_1, ca_estado)
    VALUES ((select ca_id from catalogo.ca_catalogo where ta_id = (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_pais') and ca_codigo = 'EC'), (select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_provincia'),'90','ZONAS NO DELIMITADAS', '90', 'V');