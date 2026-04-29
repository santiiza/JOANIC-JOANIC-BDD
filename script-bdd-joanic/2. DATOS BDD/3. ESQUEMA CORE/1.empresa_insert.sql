--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
----------------------------------------CORE------------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
/******* TABLA core.em_tenant ******/
INSERT INTO core.em_tenant
            (te_nombre,       te_tipo_cliente_erp, te_usuario_ing, te_fecha_ing, te_estado)
     VALUES ('Administrador', 'P',                 'admuser',      current_date,  'V');

/******* TABLA core.pm_empresa ******/
INSERT INTO core.em_empresa
            (te_id,
             em_moneda,                 em_identificacion_fiscal, em_nombre_legal, em_nombre_comercial, em_tipo_persona,
             em_fecha_inicio_actividad, em_direccion,             em_usuario_ing,  em_fecha_ing,        em_estado)
     VALUES ((select te_id from core.em_tenant where te_nombre = 'Administrador'),
             '1',                       'DEFAULT',                'DEFAULT',       'DEFAULT',           'PN',
             current_date,              'DEFAULT',                'admuser',       current_date,        'V');

/******* TABLA core.pm_oficina ******/
INSERT INTO core.em_oficina
            (em_id,                                                                    of_nombre,         of_contabiliza,
             of_consolida,                                                             of_usuario_ing,    of_fecha_ing,   of_estado)
     VALUES ((select em_id from core.em_empresa where em_nombre_legal = 'DEFAULT'), 'OFICINA DEFAULT', false,
             false,                                                                    'admuser',         current_date,   'V');
