--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
---------------------USUARIO INICIAL DEL SISTEMA---GENERAR DESDE LA APP---------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
/****** TABLA: usuario.pm_usuario ******/
INSERT INTO seguridad.se_usuario(
            us_nombre,       us_apellido,                us_tipo_nui,     us_nui,          us_login,
            us_clave,        us_guid,                    us_fecha_nac,    us_usuario_ing,  us_fecha_ing,
            us_metas,        us_factor,                  us_genero,       us_estado,       us_nombre_completo)
    VALUES ('Administrador', 'Administrador',            'N/A',           'N/A',           'admuser',
            '$2a$10$R/2HiCizXYjPH4R793Wd8en.laF9rFfI7W/w4gGys.i2K/nWnK3TW',    'CjI76mQC4E3J2IdrtNpVRw==', current_date,    'admuser',       current_date,
            0,               0,                          '-',             'V',             'Administrador Administrador');