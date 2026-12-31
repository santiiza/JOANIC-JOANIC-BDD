--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
----------------------------------------CORE------------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
/******* TABLA core.co_tenant ******/
INSERT INTO core.co_tenant
            (te_nombre,       te_moneda, te_tipo_normativa, te_tipo_cliente_erp, te_usuario_ing, te_fecha_ing, te_estado)
     VALUES ('Administrador', '1',       'NIIFC',           'P',                 'admuser',      current_date,  'V');

/******* TABLA core.co_empresa ******/
INSERT INTO core.co_empresa
            (te_id,
             em_moneda,                 em_identificacion_fiscal, em_nombre_legal, em_nombre_comercial,
             em_fecha_inicio_actividad, em_email,                 em_telefono,     em_direccion,
             em_usuario_ing,           em_fecha_ing,
             em_estado)
     VALUES ((select te_id from core.co_tenant where te_nombre = 'Administrador'),
             '1',                       'DEFAULT',                'DEFAULT',       'DEFAULT',
             current_date,              'default@empresa.com',   '1234567890',     'PICHINCHA / QUITO / VILLA SOLIDARIDAD / SUSANA LETOR E1B-S38F',
             'admuser',                current_date,
             'V');

/******* TABLA core.co_oficina ******/
INSERT INTO core.co_oficina
            (em_id,                                                                    of_nombre,         of_contabiliza,
             of_consolida,                                                             of_usuario_ing,    of_fecha_ing,
             of_estado)
     VALUES ((select em_id from core.co_empresa where em_nombre_legal = 'DEFAULT'),    'OFICINA DEFAULT', false,
             false,                                                                    'admuser',         current_date,
             'V');

/******* TABLA core.co_persona ******/
INSERT INTO core.co_persona
            (pe_tipo_persona,   pe_nombre,                pe_genero,                     pe_tipo_identificacion,
             pe_identificacion, pe_email,                      pe_usuario_ing,
             pe_fecha_ing,      pe_estado)
     VALUES ('PN',              'Consumidor Final',       'M',                           'F',
             '9999999999999',   'consumidor_final@joanic.com', 'admuser',
             current_date,      'V');

/******* TABLA core.co_rol ******/
INSERT INTO core.co_rol(
            ro_nombre,       ro_usuario_ing, ro_fecha_ing, ro_estado)
    VALUES ('ADMINISTRADOR', 'admuser',      current_date, 'V');
INSERT INTO core.co_rol(
            ro_nombre,  ro_usuario_ing, ro_fecha_ing, ro_estado)
    VALUES ('VENDEDOR', 'admuser',      current_date, 'V');
INSERT INTO core.co_rol(
            ro_nombre,  ro_usuario_ing, ro_fecha_ing, ro_estado)
    VALUES ('REPORTES', 'admuser',      current_date, 'V');

/******* TABLA core.co_usuario ******/
INSERT INTO core.co_usuario
            (te_id,
             pe_id,
             us_username,  us_password,                                                    us_usuario_ing,
             us_fecha_ing, us_email,             us_estado)
     VALUES ((select te_id from core.co_tenant where te_nombre = 'Administrador'),
             (select pe_id from core.co_persona where pe_identificacion = '9999999999999'),
             'admuser',    '$2a$10$R/2HiCizXYjPH4R793Wd8en.laF9rFfI7W/w4gGys.i2K/nWnK3TW', 'admuser',
             current_date, 'santiiza@gmail.com', 'V');

/******* TABLA core.co_usuario_empresa_rol ******/
INSERT INTO core.co_usuario_empresa_rol(
            us_id,          em_id,        ro_id,
            ue_usuario_ing, ue_fecha_ing, ue_estado)
     VALUES ((select us_id from core.co_usuario where us_username = 'admuser'),
            (select em_id from core.co_empresa where em_nombre_legal = 'DEFAULT'),
            (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'),
            'admuser',      current_date, 'V');
INSERT INTO core.co_usuario_empresa_rol(
            us_id,          em_id,        ro_id,
            ue_usuario_ing, ue_fecha_ing, ue_estado)
     VALUES ((select us_id from core.co_usuario where us_username = 'admuser'),
            (select em_id from core.co_empresa where em_nombre_legal = 'DEFAULT'),
            (select ro_id from core.co_rol where ro_nombre = 'VENDEDOR'),
            'admuser',      current_date, 'V');
INSERT INTO core.co_usuario_empresa_rol(
            us_id,          em_id,        ro_id,
            ue_usuario_ing, ue_fecha_ing, ue_estado)
     VALUES ((select us_id from core.co_usuario where us_username = 'admuser'),
            (select em_id from core.co_empresa where em_nombre_legal = 'DEFAULT'),
            (select ro_id from core.co_rol where ro_nombre = 'REPORTES'),
            'admuser',      current_date, 'V');

/******* TABLA co_menu_rol ******/
--ROL ADMINISTRADOR
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMINI'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADTENA'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADUSER'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADEMPR'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADOFIC'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADEJER'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADAREA'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADPFIS'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADPCTA'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADNIVL'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADCCTB'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADTENT'), (select ro_id from core.co_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');

--ROL REPORTES
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMINI'), (select ro_id from core.co_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), (select ro_id from core.co_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADUSER'), (select ro_id from core.co_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'REPORT'), (select ro_id from core.co_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'RPTCLI'), (select ro_id from core.co_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO core.co_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ESTCTA'), (select ro_id from core.co_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
