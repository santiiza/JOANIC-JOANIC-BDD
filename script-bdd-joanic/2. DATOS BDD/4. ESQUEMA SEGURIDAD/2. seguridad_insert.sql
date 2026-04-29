--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
-------------------------ROL INICIAL DEL SISTEMA---GENERAR DESDE LA APP---------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
/******* TABLA seguridad.se_rol ******/
INSERT INTO seguridad.se_rol(
            ro_nombre,       ro_usuario_ing, ro_fecha_ing, ro_estado)
    VALUES ('ADMINISTRADOR', 'admuser',      current_date, 'V');
INSERT INTO seguridad.se_rol(
            ro_nombre,  ro_usuario_ing, ro_fecha_ing, ro_estado)
    VALUES ('VENDEDOR', 'admuser',      current_date, 'V');
INSERT INTO seguridad.se_rol(
            ro_nombre,  ro_usuario_ing, ro_fecha_ing, ro_estado)
    VALUES ('REPORTES', 'admuser',      current_date, 'V');


/******* TABLA se_usuario_rol ******/
INSERT INTO seguridad.se_usuario_empresa_rol(
            ro_id,  us_id, em_id, ur_usuario_ing, ur_fecha_ing, ur_estado)
    VALUES ((select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), (select us_id from seguridad.se_usuario where us_login = 'admuser'), (select em_id from core.em_empresa where em_nombre_legal = 'DEFAULT'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_usuario_empresa_rol(
            ro_id,  us_id, em_id, ur_usuario_ing, ur_fecha_ing, ur_estado)
    VALUES ((select ro_id from seguridad.se_rol where ro_nombre = 'VENDEDOR'), (select us_id from seguridad.se_usuario where us_login = 'admuser'), (select em_id from core.em_empresa where em_nombre_legal = 'DEFAULT'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_usuario_empresa_rol(
            ro_id,  us_id, em_id, ur_usuario_ing, ur_fecha_ing, ur_estado)
    VALUES ((select ro_id from seguridad.se_rol where ro_nombre = 'REPORTES'), (select us_id from seguridad.se_usuario where us_login = 'admuser'), (select em_id from core.em_empresa where em_nombre_legal = 'DEFAULT'), 'admuser', current_date, 'V');;


/******* TABLA se_menu_rol ******/
--ROL ADMINISTRADOR
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMINI'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADUSER'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADEMPR'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADOFIC'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADEJER'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADAREA'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADPFIS'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADPCTA'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADNIVL'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADCCTB'), (select ro_id from seguridad.se_rol where ro_nombre = 'ADMINISTRADOR'), 'admuser', current_date, 'V');

--ROL REPORTES
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMINI'), (select ro_id from seguridad.se_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), (select ro_id from seguridad.se_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADUSER'), (select ro_id from seguridad.se_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'REPORT'), (select ro_id from seguridad.se_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'RPTCLI'), (select ro_id from seguridad.se_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
INSERT INTO seguridad.se_menu_rol(
            me_id,  ro_id,  mr_usuario_ing,  mr_fecha_ing,  mr_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ESTCTA'), (select ro_id from seguridad.se_rol where ro_nombre = 'REPORTES'), 'admuser', current_date, 'V');
