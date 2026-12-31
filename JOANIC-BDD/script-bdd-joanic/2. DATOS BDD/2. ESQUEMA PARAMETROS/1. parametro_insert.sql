--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
------------------------------------------MENU----------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido, me_descripcion,
            me_ruta,     me_parametros,  me_icono,       me_estado)
    VALUES (null,        'ADMINI',        false,          'Administración',
            null,        null,          'fal fa-cogs',     'V');

/****** TABLA parametro.pa_menu Administracion hijos******/
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido, me_descripcion,
            me_ruta,     me_parametros,  me_icono,      me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMINI'),  'ADMMNT', false, 'Mantenimiento',
            null,        null,           'fal fa-building',     'V');
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido,     me_descripcion,
            me_ruta,     me_parametros,  me_icono,          me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), 'ADTENA', false, 'Tenants',
            '/administracion/tenant',  null,           'fal fa-suitcase', 'V');
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido,     me_descripcion,
            me_ruta,     me_parametros,  me_icono,          me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), 'ADTENT', false, 'Personas',
            '/administracion/persona',  null,           'fal fa-clipboard-user', 'V');
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido,     me_descripcion,
            me_ruta,     me_parametros,  me_icono,          me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), 'ADUSER', false, 'Usuarios',
            '/administracion/usuario',  null,           'fal fa-user', 'V');
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido,     me_descripcion,
            me_ruta,     me_parametros,  me_icono,          me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), 'ADEMPR', false, 'Empresas',
            '/administracion/empresa',  null,           'fal fa-suitcase', 'V');
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido,     me_descripcion,
            me_ruta,     me_parametros,  me_icono,          me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), 'ADOFIC', false, 'Oficinas',
            '/administracion/oficina',  null,           'fal fa-map-marker',           'V');
INSERT INTO parametro.pa_menu(
            me_id_superior,   me_abreviatura, me_expandido,     me_descripcion,
            me_ruta,       me_parametros,  me_icono,          me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), 'ADEJER', false, 'Estructura',
            '/administracion/estructura-organizacional', null,           'fal fa-sitemap',             'V');
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido, me_descripcion,
            me_ruta,     me_parametros,  me_icono,      me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), 'ADAREA', false, 'Areas',
            '/administracion/areas',    null,           'fal fa-folder-tree',   'V');
INSERT INTO parametro.pa_menu(
            me_id_superior,       me_abreviatura, me_expandido, me_descripcion,
            me_ruta,           me_parametros,  me_icono,       me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMMNT'), 'ADPFIS', false, 'Período Fiscal',
            '/administracion/periodo-fiscal', null,           'fal fa-calendar',   'V');
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido, me_descripcion,
            me_ruta,     me_parametros,  me_icono,      me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADMINI'), 'ADPCTA', false, 'Plan de Cuentas',
            null,        null,           'fal fa-clipboard-list',     'V');
INSERT INTO parametro.pa_menu(
            me_id_superior,     me_abreviatura, me_expandido,  me_descripcion,
            me_ruta,         me_parametros,  me_icono,       me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADPCTA'), 'ADNIVL', false, 'Niveles',
            '/contabilidad/nivel-cuenta', null,           'fal fa-sitemap', 'V');
INSERT INTO parametro.pa_menu(
            me_id_superior,    me_abreviatura, me_expandido, me_descripcion,
            me_ruta,        me_parametros,  me_icono,      me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'ADPCTA'), 'ADCCTB', false, 'Cuentas',
            '/contabilidad/plan-cuenta', null,           'fal fa-list-alt',   'V');

--REPORTES
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido, me_descripcion,
            me_ruta,     me_parametros,  me_icono,        me_estado)
    VALUES (null,        'REPORT',        false,          'Reportes',
            null,        null,          'fal fa-file-excel',    'V');

/****** TABLA parametro.pa_menu Reportes hijos******/
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido, me_descripcion,
            me_ruta,     me_parametros,  me_icono,      me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'REPORT'),  'RPTCLI', false, 'Clientes',
            null,        null,           'file-prescription',     'V');
INSERT INTO parametro.pa_menu(
            me_id_superior, me_abreviatura, me_expandido,     me_descripcion,
            me_ruta,     me_parametros,  me_icono,          me_estado)
    VALUES ((select me_id from parametro.pa_menu where me_abreviatura = 'RPTCLI'), 'ESTCTA', false, 'Estado de cuenta',
            '/reportes/estado-cuenta',  null,           'fal fa-file-invoice-dollar', 'V');

--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
------------------------------------------CONTABLE------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
/****** TABLA parametro.pa_nivel_defecto ******/
INSERT INTO parametro.pa_nivel_defecto(
            ni_nivel, ni_longitud, ni_descripcion)
     VALUES (1,       1,           'NIVEL 1');
INSERT INTO parametro.pa_nivel_defecto(
            ni_nivel, ni_longitud, ni_descripcion)
     VALUES (2,       1,           'NIVEL 2');
INSERT INTO parametro.pa_nivel_defecto(
            ni_nivel, ni_longitud, ni_descripcion)
     VALUES (3,       1,           'NIVEL 3');
INSERT INTO parametro.pa_nivel_defecto(
            ni_nivel, ni_longitud, ni_descripcion)
     VALUES (4,       2,           'NIVEL 4');
INSERT INTO parametro.pa_nivel_defecto(
            ni_nivel, ni_longitud, ni_descripcion)
     VALUES (5,       2,           'NIVEL 5');
INSERT INTO parametro.pa_nivel_defecto(
            ni_nivel, ni_longitud, ni_descripcion)
     VALUES (6,       2,           'NIVEL 6');

/****** TABLA parametro.pa_cuenta_defecto*/
/****** ACTIVO ******/
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1',            null,            1,        'ACTIVOS',                                                        false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11',           '1',             2,        'CORRIENTE',                                                      false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('111',          '11',            3,        'EFECTIVO Y EQUIVALENTES AL EFECTIVO',                            false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11101',        '111',           4,        'CAJA',                                                           false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1110101',      '11101',         5,        'CAJA PRINCIPAL',                                                 true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1110102',      '11101',         5,        'CAJA OFICINA GPS',                                               true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11102',        '111',           4,        'CAJA CHICA',                                                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1110201',      '11102',         5,        'CAJA CHICA CUSTODIO',                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11103',        '111',           4,        'BANCOS',                                                         false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1110301',      '11103',         5,        'BANCOS LOCALES',                                                 false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('111030101',    '1110301',       6,        'BANCO LOCAL 1',                                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1110302',      '11103',         5,        'BANCOS DEL EXTERIOR',                                            false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('111030201',    '1110302',       6,        'BANCO DEL EXTERIOR 1',                                           true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112',          '11',            3,        'ACTIVOS FINANCIEROS',                                            false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11201',        '112',           4,        'ACTIVOS FINANCIEROS A VALOR RAZONABLE CON CAMBIOS',              false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1120101',      '11201',         5,        'INVERSIONES',                                                    true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11206',        '112',           4,        'DOCUMENTOS Y CUENTAS POR COBRAR CLIENTES RELACIONA',             false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1120601',      '11206',         5,        'CUENTAS POR COBRAR CLIENTES',                                    false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112060101',    '1120601',       6,        'C x C CLIENTES',                                                 true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112060102',    '1120601',       6,        'C X C  TARJETAS DE CREDITO',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11207',        '112',           4,        'OTRAS CUENTAS POR COBRAR RELACIONADAS',                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1120701',      '11207',         5,        'PRESTAMOS ACCIONISTAS',                                          true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1120702',      '11207',         5,        'OTRAS CUENTAS POR COBRAR',                                       true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11208',        '112',           4,        'OTRAS CUENTAS POR COBRAR',                                       false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1120801',      '11208',         5,        'C x C EMPLEADOS',                                                false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112080101',    '1120801',       6,        'PRESTAMOS A EMPLEADOS',                                          true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112080102',    '1120801',       6,        'ANTICIPOS A EMPLEADOS',                                          true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112080103',    '1120801',       6,        'ANTICIPOS GASTOS VIAJE',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112080105',    '1120801',       6,        'DESCUENTOS EN ROL',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112080106',    '1120801',       6,        'LIQUIDACION TARJETAS DE CREDITO',                                true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1120803',      '11208',         5,        'DEPOSITOS EN GARANTIA',                                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('112080301',    '1120803',       6,        'GARANTIAS GENERALES',                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11209',        '112',           4,        '(-) PROVISION CUENTAS INCOBRABLES',                              false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1120901',      '11209',         5,        'PROVISION CUENTAS INCOBRABLES',                                  true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('113',          '11',            3,        'INVENTARIOS',                                                    false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11301',        '113',           4,        'INVENTARIO (REPUESTOS Y ACCESORIOS)',                            false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1130101',      '11301',         5,        'REPUESTOS Y ACCESORIOS',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1130102',      '11301',         5,        'ETC',                                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11302',        '113',           4,        'IMPORTACIONES  EN TRANSITO',                                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1130201',      '11302',         5,        'IMPORTACIONES  EN TRANSITO',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1130202',      '11302',         5,        'REEXPORTACIONES DE BIENES',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('114',          '11',            3,        'SERVICIOS Y OTROS PAGOS ANTICIPADOS',                            false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11401',        '114',           4,        'SEGUROS PAGADOS POR ANTICIPADO',                                 false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1140101',      '11401',         5,        'SEGUROS GENERALES',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11403',        '114',           4,        'ANTICIPOS A PROVEEDORES',                                        false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1140301',      '11403',         5,        'PROVEEDOR 1',                                                    true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1140302',      '11403',         5,        'PROVEEDOR 2',                                                    true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('115',          '11',            3,        'ACTIVOS POR IMPUESTOS CORRIENTES',                               false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11501',        '115',           4,        'CREDITO TRIBUTARIO A FAVOR DE LA EMPRESA (IVA)',                 false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1150101',      '11501',         5,        'CREDITO TRIBUTARIO',                                             true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1150102',      '11501',         5,        'I.V.A EN COMPRAS',                                               true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11502',        '115',           4,        'CRÉDITO TRIBUTARIO A FAVOR DE LA EMPRESA ( I. R.) VTAS',         false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1150201',      '11502',         5,        'RETENCION EN LA FUENTE VENTAS',                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1150202',      '11502',         5,        'RETENCION EN LA I.V.A. VENTAS',                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1150203',      '11502',         5,        'ANTICIPO IMPUESTO A LA RENTA',                                   true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('117',          '11',            3,        'OTRAS CUENTAS POR COBRAR',                                       false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('11701',        '117',           4,        'CORTO PLAZO (MENOR 1 AÑO)',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1170101',      '11701',         4,        'OTRAS CUENTA POR COBRAR 1',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1170102',      '11701',         4,        'OTRAS CUENTA POR COBRAR 2',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('12',           '1',             2,        'ACTIVO NO CORRIENTE',                                            false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121',          '12',            3,        'PROPIEDADES, PLANTA Y EQUIPO',                                   false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('12101',        '121',           4,        'ACTIVO FIJO NO DEPRECIABLE',                                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1210101',      '12101',         5,        'TERRENOS',                                                       true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('12102',        '121',           4,        'ACTIVO FIJO DEPRECIABLES',                                       false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1210201',      '12102',         5,        'COSTO HISTORICO',                                                false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121020101',    '1210201',       6,        'EDIFICIOS E INSTALACIONES',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121020102',    '1210201',       6,        'VEHICULOS',                                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121020103',    '1210201',       6,        'MUEBLES Y ENSERES',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121020104',    '1210201',       6,        'EQUIPOS DE COMPUTACION',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1210202',      '12102',         5,        'DEPRECIACION ACUMULADA ACTIVO FIJO',                             false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121020201',    '1210202',       6,        'DEPREC. EDIFICIOS E INSTALACIONES',                              true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121020202',    '1210202',       6,        'DEPREC. VEHICULOS',                                              true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121020203',    '1210202',       6,        'DEPREC. MUEBLES Y ENSERES',                                      true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('121020204',    '1210202',       6,        'DEPREC. EQUIPOS DE COMPUTACION',                                 true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('122',          '12',            3,        'IMPUESTOS DIFERIDOS',                                            false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('12201',        '122',           4,        'ACTIVOS POR IMPUESTOS DIFERIDOS',                                false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1220101',      '12201',         5,        'POR GANANCIAS Y PERDIDAS ACTURIALES',                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1220102',      '12201',         5,        'POR PROVISION DE OBSOLECENCIA DE INVENTARIOS',                   true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('123',          '12',            3,        'CUENTAS POR COBRAR LARGO PLAZO',                                 false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('12301',        '123',           4,        'CUENTAS POR COBRAR A RELACIONADOS',                              false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1230101',      '12301',         5,        'EMPRESA RELACIONADAS 1',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1230102',      '12301',         5,        'EMPRESA RELACIONADAS 2',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('124',          '12',            3,        'OTRAS CUENTAS POR COBRAR',                                       false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('12401',        '124',           4,        'LARGO PLAZO (MAYOR 1 AÑO)',                                      false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1240101',      '12401',         5,        'OTRAS CUENTAS POR COBRAR 1',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('1240102',      '12401',         5,        'OTRAS CUENTAS POR COBRAR 1',                                     true,           'D');

/****** PASIVO ******/
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2',            null,            1,        'PASIVO',                                                         false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21',           '2',             2,        'PASIVO CORRIENTE',                                               false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('212',          '21',            3,        'PROVEEDORES',                                                    false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21201',        '212',           4,        'PROVEEDORES LOCALES',                                            false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2120101',      '21201',         5,        'PROVEEDOR 1',                                                    true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2120102',      '21201',         5,        'PROVEEDOR 2',                                                    true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213',          '21',            3,        'OTRAS OBLIGACIONES CORRIENTES',                                  false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21301',        '213',           4,        'CON LA ADMINISTRACION TRIBUTARIA',                               false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130101',      '21301',         5,        'I.V.A',                                                          false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010101',    '2130101',       6,        'I.V.A. EN VENTAS',                                               true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130102',      '21301',         5,        'RETENCIONES EN LA FUENTE I. R.',                                 false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010201',    '2130102',       6,        'IMPUESTO A LA RENTA EMPLEADOS',                                  true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010202',    '2130102',       6,        'RET: 1% BIENES MUEBLES NATURALEZA CORPORAL',                     true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010203',    '2130102',       6,        'RET: 1% PUBLICIDAD Y COMUNICACION',                              true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010204',    '2130102',       6,        'RET: 1% TRANSPORTE PRIVADO Y PUBLICO',                           true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010205',    '2130102',       6,        'RET: 0.10% SEGUROS',                                             true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010206',    '2130102',       6,        'RET: 2% OTRAS RETENCIONES APLICABLES',                           true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010208',    '2130102',       6,        'RET: 8% ARRENDAMIENTO BIENES INMUEBLES',                         true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010209',    '2130102',       6,        'RET: 8% SERVICIOS PREDOMINA EL INTELECTO',                       true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010210',    '2130102',       6,        'RET: 10% HONORARIOS PROFESIONALES CON TITULO',                   true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010213',    '2130102',       6,        'RET: 5% IMPUESTO SALIDA DE DIVISAS',                             true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130103',      '21301',         5,        'RETENCIONES IVA POR PAGAR',                                      false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010301',    '2130103',       6,        'RET: 100 % IVA BIENES Y SERVICIOS',                              true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010302',    '2130103',       6,        'RET: 30 % IVA BIENES',                                           true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010303',    '2130103',       6,        'RET: 70 % IVA SERVICIOS',                                        true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130104',      '21301',         4,        'IMPUESTOS POR PAGAR DE LA COMPANIA',                             false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('213010401',    '2130104',       6,        'IMPUESTO A LA RENTA POR PAGAR',                                  true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21302',        '213',           4,        'CON EL IESS',                                                    false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130201',      '21302',         5,        'APORTE PERSONAL',                                                true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130202',      '21302',         5,        'APORTE PATRONAL',                                                true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130203',      '21302',         5,        'PRESTAMOS IESS',                                                 true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130204',      '21302',         5,        'FONDO DE RESERVA',                                               true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21303',        '213',           4,        'POR BENEFICIOS DE LEY A EMPLEADOS',                              false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130301',      '21303',         5,        'PROV. DECIMO TERCER SUELDO',                                     true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130302',      '21303',         5,        'PROV. DECIMO CUARTO SUELDO',                                     true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130303',      '21303',         5,        'PROV. FONDO DE RESERVA',                                         true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130304',      '21303',         5,        'DESCTO. OFICINA',                                                true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130305',      '21303',         5,        'DESCTO. MULTAS',                                                 true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130306',      '21303',         5,        'FINIQUITOS',                                                     true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130307',      '21303',         5,        'DSCTO. SEGUROS',                                                 true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130308',      '21303',         5,        'DSCTO. RETENCION JUDICIAL',                                      true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130309',      '21303',         5,        'DSCTO. RETENCION JUDICIAL',                                      true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21304',        '213',           4,        'PARTICIPACION TRABAJADORES POR PAGAR DEL EJERCICIO',             false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2130401',      '21304',         5,        '15 % UTILID.PARTI. TRABAJADORES',                                true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('214',          '21',            3,        'CUENTAS POR PAGAR DIVERSAS',                                     false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21401',        '214',           4,        'RELACIONADAS',                                                   false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2140101',      '21401',         5,        'CUENTAS POR PAGAR RELACIONADO 1',                                true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2140102',      '21401',         5,        'CUENTAS POR PAGAR RELACIONADO 2',                                true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21402',        '214',           4,        'VARIOS ACREEDORES',                                              false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2140202',      '21402',         5,        'C X P  DEPOSITOS NO IDENTIFICADOS',                              true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21403',        '214',           4,        'OTRAS CUENTAS  POR PAGAR',                                       false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2140301',      '21403',         5,        'OTRAS CUENTAS  POR PAGAR 1',                                     true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2140302',      '21403',         5,        'OTRAS CUENTAS  POR PAGAR 2',                                     true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('215',          '21',            3,        'ANTICIPOS',                                                      false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('21501',        '215',           4,        'ANTICIPO CLIENTES',                                              false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2150101',      '21501',         5,        'ANTICIPOS CLIENTE 1',                                            true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2150102',      '21501',         5,        'ANTICIPOS CLIENTE 2',                                            true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('22',           '2',             2,        'PASIVO NO CORRIENTE',                                            false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('221',          '22',            3,        'PROVISIONES',                                                    false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('22101',        '221',           4,        'OBLIGACIONES POR BENEFICIOS DEFINIDOS',                          false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2210101',      '22101',         5,        'JUBILACION PATRONAL',                                            true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2210102',      '22101',         5,        'DESHAUCIO',                                                      true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('22102',        '221',           4,        'CUENTAS POR PAGAR DIVERSAS/RELACIONADAS',                        false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2210201',      '22102',         5,        'RELACIONADO 1',                                                  true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('22103',        '221',           4,        'PASIVO DIFERIDO',                                                false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2210301',      '22103',         5,        'PASIVOS POR IMPUESTOS DIFERIDOS',                                true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('22104',        '221',           4,        'OTRAS CUENTAS POR PAGAR',                                        false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2210401',      '22104',         5,        'OTRAS CUENTAS POR COBRAR 1',                                     true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('2210402',      '22104',         5,        'OTRAS CUENTAS POR COBRAR 2',                                     true,           'C');

/****** PATRIMONIO ******/
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('3',            null,            1,        'PATRIMONIO',                                                     false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('31',           '3',             2,        'PATRIMONIO',                                                     false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('311',          '31',            3,        'PATRIMONIO',                                                     false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('31101',        '311',           4,        'CAPITAL SOCIAL',                                                 false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('3110101',      '31101',         5,        'CAPITAL SUSCRITO Y PAGADO',                                      false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('311010101',    '3110101',       6,        'ACCIONISTA 1',                                                   true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('31102',        '311',           4,        'RESERVAS',                                                       false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('3110201',      '31102',         5,        'RESERVAS',                                                       false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('311020101',    '3110201',       6,        'RESERVA LEGAL',                                                  true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('311020102',    '3110201',       6,        'RESERVA FACULTATIVA',                                            true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('311020103',    '3110201',       6,        'RESERVA DE CAPITAL',                                             true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('31103',        '311',           4,        'APORTES FUTURAS CAPITALIZACIONES',                               false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('3110301',      '31103',         5,        'APORTES FUTURAS CAPITALIZACIONES',                               true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('31104',        '311',           4,        'RESULTADOS',                                                     false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('3110401',      '31104',         5,        'RESULTADOS ACUMULADOS',                                          false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('311040101',    '3110401',       6,        'RESULTADOS PERIODOS ANTERIORES',                                 true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('311040102',    '3110401',       6,        'UTILIDAD EJERCICIO',                                             true,           'C');

/****** INGRESOS ******/
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('4',            null,            1,        'INGRESOS',                                                       false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('41',           '4',             2,        'INGRESOS OPERACIONALES',                                         false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('411',          '41',            3,        'INGRESOS DE ACTIVIDADES ORDINARIAS',                             false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('41101',        '411',           4,        'VENTAS DE MERCADERIA',                                           false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('4110101',      '41101',         5,        'VENTA DE REPUESTOS Y ACCESORIOS',                                true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('42',           '4',             2,        'OTROS INGRESOS',                                                 false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('421',          '42',            3,        'INGRESOS NO OPERACIONALES',                                      false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('42101',        '421',           4,        'OTROS ING. NO OPERACIONALES',                                    false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('4210101',      '42101',         5,        'INGRESOS FINANCIEROS',                                           true,           'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('4210102',      '42101',         5,        'OTROS INGRESOS',                                                 true,           'C');

/****** COSTOS VENTAS ******/
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5',            null,            1,        'COSTOS VENTAS',                                                  false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('51',           '5',             2,        'COSTOS  DE OPERACION',                                           false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('511',          '51',            3,        'COSTOS DIRECTOS DE OPERACION',                                   false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('51101',        '511',           4,        'COSTOS DE VENTAS',                                               false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110102',      '51101',         5,        'COSTO DE VENTAS REPUESTOS',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('51102',        '511',           4,        'BENEFICIOS DE LEY',                                              false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110201',      '51102',         5,        'C.D. DECIMO TERCER SUELDO',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110202',      '51102',         5,        'C.D. DECIMO CUARTO SUELDO',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110204',      '51102',         5,        'C.D. APORTE PATRONAL IESS',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110205',      '51102',         5,        'C.D. FONDO DE RESERVA',                                          true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110206',      '51102',         5,        'C.D. JUBILACION PATRONAL',                                       true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110207',      '51102',         5,        'C.D. DESHAUCIO',                                                 true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('51103',        '511',           4,        'OTROS COSTOS DE PERSONAL',                                       false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110301',      '51103',         5,        'C.D. HOSPEDAJE',                                                 true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110302',      '51103',         5,        'C.D. MOVILIZACION',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110303',      '51103',         5,        'C.D. UNIFORMES',                                                 true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110304',      '51103',         5,        'C.D. ALIMENTACION',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110305',      '51103',         5,        'C.D. BOLETOS AEREOS',                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110306',      '51103',         5,        'C.D. MEDICINAS Y ASISTENCIA MEDICA',                             true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110307',      '51103',         5,        'C.D. CAPACITACION',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110308',      '51103',         5,        'C.D. BONIFICACIONES',                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110309',      '51103',         5,        'C.D. ATENCION AL PERSONAL',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('51104',        '511',           4,        'SERVICIOS DE TERCEROS',                                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110401',      '51104',         5,        'C.D. HONORARIOS PROFESIONALES',                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110402',      '51104',         5,        'C.D. HONORARIOS VARIOS',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110403',      '51104',         5,        'C.D. SERVICIOS OCASIONALES',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('51106',        '511',           4,        'OTROS COSTOS DIRECTOS',                                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5110602',      '51106',         5,        'COSTOS GENERALES DIRECTOS',                                      false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('511060201',    '5110602',       6,        'C.D. COMBUSTIBLES',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('511060202',    '5110602',       6,        'C.D. LUBRICANTES',                                               true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('511060203',    '5110602',       6,        'C.D. BOLETOS AEREOS PASAJEROS',                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512',          '51',            3,        'COSTOS INDIRECTOS',                                              false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('51201',        '512',           4,        'GASTOS GENERALES OPERATIVOS',                                    false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5120101',      '51201',         5,        'MANTENIMIENTO Y REPARACIONES',                                   false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010101',    '5120101',       6,        'C.I. VEHICULOS',                                                 true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5120102',      '51201',         5,        'COMUNICACIONES',                                                 false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010201',    '5120102',       6,        'C.I. TELEFONO FIJO',                                             true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010202',    '5120102',       6,        'C.I. TELEFONO CELULAR',                                          true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010206',    '5120102',       6,        'C.I. INTERNET',                                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5120103',      '51201',         5,        'SERVICIOS DE TERCEROS',                                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010301',    '5120103',       6,        'C.I. SERVICIOS VARIOS',                                          true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5120104',      '51201',         5,        'SERVICIOS BASICOS',                                              false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010401',    '5120104',       6,        'C.I. ENERGIA ELECTRICA',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010402',    '5120104',       6,        'C.I. AGUA POTABLE',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('5120105',      '51201',         5,        'AMORTIZACIONES Y DEPRECIACIONES',                                false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010501',    '5120105',       6,        'C.I. DEPRECIACION',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('512010502',    '5120105',       6,        'C.I. AMORTIZACIONES',                                            true,           'D');

/****** GASTOS GENERALES DE ADMINISTRACION ******/
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6',            null,            1,        'GASTOS GENERALES DE ADMINISTRACION',                             false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('61',           '6',             2,        'GASTOS DE ADMINISTRACION',                                       false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611',          '61',            3,        'GASTOS CORRIENTES DE ADMISTRACION',                              false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('61101',        '611',           4,        'GASTOS DE PERSONAL',                                             false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110101',      '61101',         5,        'SUELDOS Y SALARIOS',                                             false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010101',    '6110101',       6,        'G.A. SUELDO UNIFICADO',                                          true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010102',    '6110101',       6,        'G.A. HORAS EXTRAS',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010103',    '6110101',       6,        'G.A. VACACIONES PAGADAS',                                        true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110102',      '61101',         5,        'BENEFICIOS SOCIALES DE LEY',                                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010201',    '6110102',       6,        'G.A. DECIMO TERCER SUELDO',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010202',    '6110102',       6,        'G.A. DECIMO CUARTO SUELDO',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010203',    '6110102',       6,        'G.A. APORTE PATRONAL',                                           true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010204',    '6110102',       6,        'G.A. FONDO DE RESERVA IESS',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010205',    '6110102',       6,        'G.A. JUBILACION PATRONAL',                                       true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010206',    '6110102',       6,        'G.A. DESHAUCIO',                                                 true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110103',      '61101',         5,        'OTROS GASTOS DE PERSONAL',                                       false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010301',    '6110103',       6,        'G.A. BONIFICACIONES',                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010302',    '6110103',       6,        'G.A. UNIFORMES',                                                 true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010303',    '6110103',       6,        'G.A. CAPACITACION',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010304',    '6110103',       6,        'G.A. ALIMENTACION',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611010305',    '6110103',       6,        'G.A. ATENCIONES AL PERSONAL',                                    true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('61102',        '611',           4,        'GASTOS GENERALES DE ADMINISTRACION',                             false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110201',      '61102',         5,        'SERVICIOS BASICOS',                                              false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020101',    '6110201',       6,        'G.A. AGUA',                                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020102',    '6110201',       6,        'G.A. ENERGIA ELECTRICA',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110202',      '61102',         5,        'COMUNICACIONES',                                                 false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020201',    '6110202',       6,        'G.A  TELEFONIA FIJA LOCAL',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020202',    '6110202',       6,        'G.A. TELEFONO CELULAR',                                          true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020203',    '6110202',       6,        'G.A. INTERNET',                                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110203',      '61102',         5,        'ARRIENDOS Y SEGURIDAD',                                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020301',    '6110203',       6,        'G.A. ARRIENDO OFICINAS',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110204',      '61102',         5,        'SERVICIOS DE TERCEROS',                                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020401',    '6110204',       6,        'G.A. GASTOS LEGALES',                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020402',    '6110204',       6,        'G.A. HONORARIOS PROFESIONALES',                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020403',    '6110204',       6,        'G.A. SERVICIOS DE FOTOCOPIADO',                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020404',    '6110204',       6,        'G.A. SERVICIOS OCASIONALES',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020405',    '6110204',       6,        'G.A. ALQUILER DE EQUIPOS',                                       true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110205',      '61102',         5,        'GASTOS GENERALES',                                               false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020501',    '6110205',       6,        'G.A. SUMINISTROS DE OFICINA',                                    true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020502',    '6110205',       6,        'G.A. SUMINISTROS DE COMPUTACION',                                true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020503',    '6110205',       6,        'G.A. PAPELERIA / IMPRESOS / IMPRENTA',                           true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020504',    '6110205',       6,        'G.A. MOVILIZACION GESTIONES OFICINA',                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110206',      '61102',         5,        'MANTENIMIENTO Y REPARACIONES',                                   false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020601',    '6110206',       6,        'G.A. MANT. EQ. OFICINA',                                         true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020602',    '6110206',       6,        'G.A. MANT. EDIFICIOS',                                           true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020603',    '6110206',       6,        'G.A. MANT. VEHICULOS',                                           true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110207',      '61102',         5,        'COMBUSTIBLE Y LUBRICANTES',                                      false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611020701',    '6110207',       6,        'G.A. COMBUSTIBLE VEHICULO',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110210',      '61102',         5,        'IMPUESTOS Y CONTRIBUCIONES',                                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021001',    '6110210',       6,        'G.A. IMPUESTOS MUNICIPALES',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021002',    '6110210',       6,        'G.A.  CONTRIBUCIONES',                                           true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021003',    '6110210',       6,        'G.A. OTROS IMPUESTOS',                                           true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110211',      '61102',         5,        'CUOTAS Y AFILIACIONES',                                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021101',    '6110211',       6,        'G.A. CAMARAS Y ORGANISMOS',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110213',      '61102',         5,        'GASTOS DE VIAJE',                                                false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021301',    '6110213',       6,        'G.A. HOSPEDAJE Y ALIMENTACION',                                  true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021302',    '6110213',       6,        'G.A. MOVILIZACION',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021303',    '6110213',       6,        'G.A. PASAJES AEREOS',                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021304',    '6110213',       6,        'G.A. OTROS GASTOS DE VIAJE',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110214',      '61102',         5,        'GASTOS DE REPRESENTACION',                                       false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021401',    '6110214',       6,        'G.A. ATENCIONES',                                                true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110215',      '61102',         5,        'AMORTIZACIONES, DEPRECIACIONES Y DETERIORO',                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021501',    '6110215',       6,        'G.A. DEPRECICION VEHICULO',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021502',    '6110215',       6,        'G.A. DEPRECIACION MUEBLES',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021503',    '6110215',       6,        'G.A. DEPREC. EQUIPOS DE COMPUTACION',                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021504',    '6110215',       6,        'G.A. AMORTIZACION SEGUROS',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6110216',      '61102',         5,        'OTROS GASTOS DE ADMINISTRACION',                                 false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021601',    '6110216',       6,        'G.A. 10% SERV/ TASAS/ OTROS IMPTS.',                             true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021602',    '6110216',       6,        'G.A. ICE EN COMPRAS',                                            true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021603',    '6110216',       6,        'G.A. IVA NO APLICADO A CREDITO TRIBUTARIO',                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('611021604',    '6110216',       6,        'G.A. IMPUESTO A LA SALIDA DE DIVISAS',                           true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('62',           '6',             2,        'GASTOS DE VENTAS',                                               false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('621',          '62',            3,        'GASTOS DE COMERCIALIZACION',                                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('62102',        '621',           4,        'GASTOS GENERALES DE COMERCIALIZACION',                           false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6210201',      '62102',         5,        'COMISIONES A TERCEROS',                                          false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('621020102',    '6210201',       6,        'G.V. TARJETAS DE CREDITO',                                       true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6210206',      '62102',         5,        'GASTOS DE VIAJE',                                                false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('621020602',    '6210206',       6,        'G.V. MOVILIZACION',                                              true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6210207',      '62102',         5,        'PUBLICIDAD',                                                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('621020701',    '6210207',       6,        'G.V. PERIODICOS Y REVISTAS',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('621020704',    '6210207',       6,        'G.V. MATERIAL PROMOCIONAL',                                      true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('63',           '6',             2,        'COSTOS Y GASTOS FINANCIEROS',                                    false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('631',          '63',            3,        'COSTOS Y GASTOS FINANCIEROS',                                    false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('63101',        '631',           4,        'GASTOS BANCARIOS Y T/C',                                         false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6310101',      '63101',         5,        'GASTOS BANCARIOS',                                               false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('631010101',    '6310101',       6,        'G.F.INT. POR SOBREGIROS',                                        true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('631010103',    '6310101',       6,        'G.F.SERVICIOS Y COMISIONES',                                     true,           'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('6310102',      '63101',         5,        'GASTOS T/C',                                                     false,          'D');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('631010201',    '6310102',       6,        'G.F.COMISIONES INTERESES Y SERVICIOS',                           true,           'D');

/****** OTROS EGRESOS ******/
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('8',            null,            1,        'OTROS EGRESOS',                                                  false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('81',           '8',             2,        'NO OPERACIONALES',                                               false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('812',          '81',            3,        'EGRESOS NO DEDUCIBLES',                                          false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('81201',        '812',           4,        'EGRESOS NO DEDUCIBLES',                                          false,          'C');
INSERT INTO parametro.pa_cuenta_defecto (
            pc_cuenta,       pc_cuenta_padre, pc_nivel, pc_nombre,                                                        pc_contabiliza, pc_naturaleza)
     VALUES ('8120101',      '81201',         5,        'OTROS EGRESOS NO DEDUCIBLES',                                    true,           'C');