--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
/******* TABLA seguridad.se_audiencia ******/
INSERT INTO seguridad.se_audiencia(
            au_codigo,    au_nombre,      au_descripcion,                              au_usuario_ing, au_fecha_ing, au_estado)
    VALUES ('joanic-api', 'API general',  'Audiencia general de la plataforma JOANIC', 'admuser',      current_date, 'V');
INSERT INTO seguridad.se_audiencia(
            au_codigo,         au_nombre,           au_descripcion,                     au_usuario_ing, au_fecha_ing, au_estado)
    VALUES ('jn-security-api', 'API de seguridad',  'API de seguridad para el sistema', 'admuser',      current_date, 'V');
INSERT INTO seguridad.se_audiencia(
            au_codigo,               au_nombre,               au_descripcion,                      au_usuario_ing, au_fecha_ing, au_estado)
    VALUES ('jn-administration-api', 'API de administracion', 'API de administración del sistema', 'admuser',      current_date, 'V');

/******* TABLA seguridad.se_servicio ******/
INSERT INTO seguridad.se_servicio(
            se_codigo,              se_nombre,                                             se_estado)
    VALUES ('cjn-api-core-gateway', 'Microservicio de punto de entrada de la plataforma',  'V');
INSERT INTO seguridad.se_servicio(
            se_codigo,           se_nombre,                                     se_estado)
    VALUES ('cjn-mws-core-auth', 'Microservicio de autenticación del sistema',  'V');
INSERT INTO seguridad.se_servicio(
            se_codigo,                    se_nombre,                                      se_estado)
    VALUES ('cjn-mws-company-management', 'Microservicio de administración del sistema',  'V');

/******* TABLA seguridad.se_servicio_audiencia ******/
INSERT INTO seguridad.se_servicio_audiencia(
            se_id,           au_id,                                                          sa_usuario_ing, sa_fecha_ing, sa_estado)
    VALUES ((select se_id from seguridad.se_servicio where se_codigo = 'cjn-api-core-gateway'),
            (select au_id from seguridad.se_audiencia where au_codigo = 'joanic-api'),       'admuser',      current_date, 'V');
INSERT INTO seguridad.se_servicio_audiencia(
            se_id,           au_id,                                                          sa_usuario_ing, sa_fecha_ing, sa_estado)
    VALUES ((select se_id from seguridad.se_servicio where se_codigo = 'cjn-mws-core-auth'),
            (select au_id from seguridad.se_audiencia where au_codigo = 'joanic-api'),       'admuser',      current_date, 'V');
INSERT INTO seguridad.se_servicio_audiencia(
            se_id,           au_id,                                                          sa_usuario_ing, sa_fecha_ing, sa_estado)
    VALUES ((select se_id from seguridad.se_servicio where se_codigo = 'cjn-mws-company-management'),
            (select au_id from seguridad.se_audiencia where au_codigo = 'joanic-api'),       'admuser',      current_date, 'V');
INSERT INTO seguridad.se_servicio_audiencia(
            se_id,           au_id,                                                          sa_usuario_ing, sa_fecha_ing, sa_estado)
    VALUES ((select se_id from seguridad.se_servicio where se_codigo = 'cjn-mws-core-auth'),
            (select au_id from seguridad.se_audiencia where au_codigo = 'jn-security-api'),  'admuser',      current_date, 'V');
INSERT INTO seguridad.se_servicio_audiencia(
            se_id,           au_id,                                                                   sa_usuario_ing, sa_fecha_ing, sa_estado)
    VALUES ((select se_id from seguridad.se_servicio where se_codigo = 'cjn-mws-company-management'),
            (select au_id from seguridad.se_audiencia where au_codigo = 'jn-administration-api'),     'admuser',      current_date, 'V');

/******* TABLA seguridad.se_oauth_cliente ******/
INSERT INTO seguridad.se_oauth_cliente(
            oc_codigo,                  oc_descripcion,                                oc_usuario_ing, oc_fecha_ing, oc_estado)
    VALUES ('app-shell-joanic-angular', 'Aplicacion frontend de la aplicación JOANIC', 'admuser',      current_date, 'V');
 
/******* TABLA seguridad.se_cliente_audiencia ******/
INSERT INTO seguridad.se_cliente_audiencia(
            oc_id,                      au_id,
            ca_usuario_ing,             ca_fecha_ing, ca_estado)
    VALUES ((select oc_id from seguridad.se_oauth_cliente where oc_codigo = 'app-shell-joanic-angular'), 
            (select au_id from seguridad.se_audiencia where au_codigo = 'jn-security-api'),
            'admuser',                  current_date, 'V');
 
