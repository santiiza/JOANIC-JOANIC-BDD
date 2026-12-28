--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
/******* TABLA seguridad.se_audiencia ******/
INSERT INTO seguridad.se_audiencia(
            au_codigo,         au_nombre,           au_descripcion,                     au_usuario_ing, au_fecha_ing, au_estado)
    VALUES ('jn-security-api', 'API de seguridad',  'API de seguridad para el sistema', 'admuser',      current_date, 'V');
INSERT INTO seguridad.se_audiencia(
            au_codigo,               au_nombre,               au_descripcion,                      au_usuario_ing, au_fecha_ing, au_estado)
    VALUES ('jn-administration-api', 'API de administracion', 'API de adminisrtación del sistema', 'admuser',      current_date, 'V');
