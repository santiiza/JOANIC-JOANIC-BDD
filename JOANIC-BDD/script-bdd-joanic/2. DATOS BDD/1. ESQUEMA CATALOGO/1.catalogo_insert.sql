--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
-----------------------------CATALOGOS DEL SISTEMA------------------------------------------
--------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------
/******* TABLA pa_moneda ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_moneda', 'Monedas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_moneda'), '1', 'USD', 'MONEDA DOLAR', 'V');

/******* TABLA pa_estado_general ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_estado_general', 'Estados Generales para tablas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_general'), 'V', 'VIGENTE', 'ESTADO HABILITADO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_general'), 'B', 'BLOQUEADO', 'ESTADO BLOQUEADO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_general'), 'P', 'PENDIENTE', 'ESTADO PENDIENTE', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_general'), 'E', 'ELIMINADO', 'ESTADO ELIMINADO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_general'), 'I', 'INACTIVO', 'ESTADO INACTIVO', 'V');

/******* TABLA pa_estado_civil ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_estado_civil', 'Estados Civiles', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_civil'), 'S', 'Soltero/a', 'Persona que no ha contraído matrimonio ni unión de hecho reconocida.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_civil'), 'C', 'Casado/a', 'Persona que ha contraído matrimonio civil válido en Ecuador.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_civil'), 'D', 'Divorciado/a', 'Persona cuyo matrimonio fue disuelto legalmente mediante sentencia judicial.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_civil'), 'V', 'Viudo/a', 'Persona cuyo cónyuge ha fallecido y no ha contraído nuevo matrimonio.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_civil'), 'U', 'Unión de hecho', 'Relación estable y monogámica reconocida legalmente, inscrita en el Registro Civil.', 'V');

/******* TABLA pa_origen_ingresos ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_origen_ingresos', 'Tipos de origen de ingresos', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_ingresos'), 'D', 'Trabajo dependiente', 'Sueldos, salarios, bonificaciones, décimos, utilidades.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_ingresos'), 'I', 'Trabajo independiente', 'Honorarios profesionales, servicios técnicos, consultorías.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_ingresos'), 'A', 'Actividades económicas', 'Comercio, industria, agricultura, ganadería, pesca, minería.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_ingresos'), 'C', 'Capital e inversiones', 'Intereses, dividendos, utilidades por venta de acciones, alquileres.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_ingresos'), 'T', 'Transferencias y subsidios', 'Pensiones, jubilaciones, ayudas estatales, subsidios.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_ingresos'), 'O', 'Otros ingresos', 'Loterías, juegos de azar, indemnizaciones, herencias, donaciones.', 'V');

/******* TABLA pa_tipo_contibuyente ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_contribuyente', 'Tipos de Contribuyentes para empresas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contribuyente'), 'N', 'PERSONA NATURAL', 'Límtes, RIMPE, no contabilidad', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contribuyente'), 'J', 'PERSONA JURIDICA', 'Obligado a contabilidad', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contribuyente'), 'P', 'ENTIDAD PUBLICA', 'Excenta impuesto a la renta', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contribuyente'), 'S', 'SIN FINES LUCRO', 'Impuesro a la renta especial', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contribuyente'), 'C', 'CONSORCIO', 'Reglas propias', 'V');

/******* TABLA pa_tipo_normativa ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_normativa', 'Tipos de Contribuyentes para empresas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_normativa'), 'NIIFC', 'NIIF completas', 'NIIF completas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_normativa'), 'NIIFP', 'NIIF para PYMES', 'Obligado a contabilidad', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_normativa'), 'NEC', 'Normas Ecuatorianas de Contabilidad ', 'Normas Ecuatorianas de Contabilidad ', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_normativa'), 'TRIB', 'Normativa tributaria local SRI', 'Normativa tributaria local SRI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_normativa'), 'OTRAS', 'Otra normativa especial', 'Otra normativa especial', 'V');

/******* TABLA pa_tipo_industria ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_industria', 'Tipos de Industrias para empresas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_industria'), 'MAN', 'Industria Manufacturera', 'Ensambladora, tecnología', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_industria'), 'ALI', 'Industria Alimenticia', 'Alimentos, bebidas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_industria'), 'AUT', 'Industria Automotriz', 'Partes de autos', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_industria'), 'TEX', 'Industria Textil', 'Ropa', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_industria'), 'FAR', 'Industria Farmaceutica', 'Medicinas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_industria'), 'HTL', 'Industria Hotelera', 'Turismo, hotel', 'V');

/******* TABLA pa_tipo_empresa ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_empresa', 'Tipos de Empresas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_empresa'), 'CNC', 'Compañía en nombre colectivo', 'Compañía en nombre colectivo', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_empresa'), 'CSA', 'Compañía en comandita simple y dividida por acciones', 'Compañía en comandita simple y dividida por acciones', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_empresa'), 'CRL', 'Compañía de responsabilidad limitada Cía. Ltda.', 'Compañía de responsabilidad limitada Cia. Ltda.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_empresa'), 'SA', 'Sociedad anónima  S.A.', 'Sociedad anónima  S.A.', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_empresa'), 'CEM', 'Compañía de economía mixta', 'Compañía de economía mixta', 'V');

/******* TABLA pa_tipo_bodega ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_bodega', 'Tipos de Bodegas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_bodega'), 'P', 'PRINCIPAL', 'Bodega normal o principal', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_bodega'), 'M', 'MANTENIMIENTO', 'Bodega de mantenimiento', 'V');

/******* TABLA pa_estado_periodo ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_estado_periodo', 'Estado de periodos contables', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_periodo'), 'V', 'VIGENTE', 'Periodo vigente', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_periodo'), 'C', 'CERRADO', 'Periodo cerrado', 'V');

/******* TABLA pa_tipo_corte ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_corte', 'Tipo de cortes contables', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_corte'), 'D', 'DIARIO', 'Corte diario', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_corte'), 'Q', 'QUINCENAL', 'Corte quincenal', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_corte'), 'M', 'MENSUAL', 'Corte mensual', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_corte'), 'T', 'TRIMESTRAL', 'Corte trimestral', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_corte'), 'S', 'SEMESTRAL', 'Corte semestral', 'V');

/******* TABLA pa_estado_corte ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_estado_corte', 'Estado de cortes contables', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_corte'), 'G', 'GENERADO', 'Corte generado sin utilizar', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_corte'), 'V', 'VIGENTE', 'Corte vigente', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_corte'), 'C', 'CERRADO', 'Corte cerrado', 'V');

/******* TABLA pa_naturaleza_cuenta ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_naturaleza_cuenta', 'Naturaleza de cuenta', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_valor_aux_1, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_naturaleza_cuenta'), 'C', 'ACREEDORA', 'Naturaleza acreedora', '+', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_valor_aux_1, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_naturaleza_cuenta'), 'D', 'DEUDORA', 'Naturaleza deudora', '-', 'V');

/******* TABLA pa_cargo ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_cargo', 'Cargo u ocupación empleados', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_cargo'), 'GG', 'Gerente General', 'Gerente General', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_cargo'), 'GF', 'Gerente Financiero', 'Gerente Financiero', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_cargo'), 'GV', 'Gerente Ventas', 'Gerente de Ventas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_cargo'), 'V', 'Vendedor', 'Vendedor', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_cargo'), 'CG', 'Contador General', 'Contador General', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_cargo'), 'B', 'Bodeguero', 'Bodeguero', 'V');

/******* TABLA pa_tipo_identificacion ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_identificacion', 'Tipos de identificación', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_identificacion'), 'C', 'CEDULA', 'Cédula', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_identificacion'), 'P', 'PASAPORTE', 'Pasaporte', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_identificacion'), 'R', 'RUC', 'Registro único de Contribuyentes', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_identificacion'), 'F', 'CONSUMIDOR FINAL', 'Consumidor final', 'I');

/******* TABLA pa_genero ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_genero', 'Género', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_genero'), 'M', 'MASCULINO', 'Masculino', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_genero'), 'F', 'FEMENINO', 'Femenino', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_genero'), 'O', 'OTRO', 'Indefinido', 'V');

/******* TABLA pa_tipo_contacto ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_contacto', 'Tipos de contactos', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contacto'), 'W', 'WEB', 'Dirección Web', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contacto'), 'M', 'MAIL', 'Correo', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contacto'), 'T', 'TELEFONO', 'Teléfono', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contacto'), 'C', 'CELULAR', 'Celular', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_contacto'), 'D', 'DIRECCION', 'Dirección', 'V');

/******* TABLA pa_tipo_cliente_erp ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre,             ta_descripcion,         ta_estado)
    VALUES ('pa_tipo_cliente_erp', 'Tipos de cliente ERP', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_cliente_erp'), 'P', 'Persona', 'Persona', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_cliente_erp'), 'G', 'Grupo', 'Grupo empresarial', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_cliente_erp'), 'E', 'Estudio', 'Estudio contable', 'V');

/******* TABLA pa_tipo_persona ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_persona', 'Tipos de personas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_persona'), 'PN', 'PERSONA NATURAL', 'Persona natural', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_persona'), 'PJ', 'PERSONA JURIDICA', 'Persona jurídica', 'V');

/******* TABLA pa_regimen_tributario ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_regimen_tributario', 'Tipos de regimen tributario', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_regimen_tributario'), 'RG', 'Régimen General', 'Régimen ordinario del SRI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_regimen_tributario'), 'RIMPE', 'RIMPE', 'Régimen Simplificado para Emprendedores y Negocios Populares', 'V');

/******* TABLA pa_categoria_rimpe ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_categoria_rimpe', 'Tipos de categoría regimen', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_valor_aux_1, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_categoria_rimpe'), 'RNP', 'Negocio Popular', 'Ingreso max 20000', '20000', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_valor_aux_1, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_categoria_rimpe'), 'REM', 'Emprendedor', 'Ingreso max 300000', '300000', 'V');

/******* TABLA pa_clasificacion_sri ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_clasificacion_sri', 'Clasificación administrativas del SRI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_clasificacion_sri'), 'GC', 'Gran Contribuyente', 'Gran Contribuyente', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_clasificacion_sri'), 'AR', 'Agente de Retención', 'Agente de Retención', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_clasificacion_sri'), 'CE', 'Contribuyente Especial', 'Contribuyente Especial', 'V');

/******* TABLA pa_tipo_documento ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_documento', 'Tipo de documento SRI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_documento'), '01', 'Factura', 'Factura', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_documento'), '03', 'Liquidación Compra', 'Liquidación Compra', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_documento'), '04', 'Nota de Crédito', 'Nota de crédito', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_documento'), '05', 'Nota de Débito', 'Nota de débito', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_documento'), '06', 'Guía de Remisión', 'Guía de remisión', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_documento'), '07', 'Comprobante Retención', 'Comprobante de retención', 'V');

/******* TABLA pa_tipo_documento ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_estado_sri', 'Estado comprobante SRI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_sri'), '1', 'CREADO', 'CREADO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_sri'), '2', 'FIRMADO', 'FIRMADO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_sri'), '3', 'ENVIADO', 'ENVIADO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_sri'), '4', 'AUTORIZADO', 'AUTORIZADO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_sri'), '5', 'RECHAZADO', 'RECHAZADO', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_estado_sri'), '6', 'ANULADO', 'ANULADO', 'V');

/******* TABLA pa_origen_documento ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_origen_documento_sri', 'Orígenes de documentos SRI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '1', 'FACTURA COMPRA', 'Documento de compra', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '2', 'LIQUIDACION COMPRA', 'Documento de liquidación de compra', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '3', 'NOTA DEBITO COMPRA', 'Documento de nota de débito de compra', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '4', 'NOTA CREDITO COMPRA', 'Documento de nota de crédito de compra', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '5', 'IMPORTACION', 'Documento especiales/Externos', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '6', 'FACTURA VENTA', 'Documento de venta', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '7', 'RETENCION', 'Comprobante de retención previamente emitido', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '8', 'AJUSTE CONTABLE', 'Ajustes que no provienen de un comprobante SRI', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_origen_documento_sri'), '9', 'OTRO', 'Migración o datos historicos antiguos', 'V');

/******* TABLA pa_tipo_impuesto ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_impuesto', 'Tipos de impuestos', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '1', 'IVA', 'Impuesto al valor agregado', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '2', 'RENTA', 'Impuesto a la renta', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '3', 'ICE', 'Impuesto a los Consumos Especiales', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '4', 'ISD', 'Impuesto a la Salida de Divisas', 'V');

/******* TABLA pa_tarjeta_credito ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tarjeta_credito', 'Tipos de tarjetas de crédito', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '01', 'AMERICAN EXPRESS', 'AMERICAN EXPRESS', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '02', 'DINERS CLUB', 'DINERS CLUB', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '03', 'MASTERCARD', 'MASTERCARD', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '04', 'VISA', 'VISA', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), '05', 'OTRA TARJETA', 'OTRA TARJETA', 'V');

/******* TABLA pa_tipo_emision_factura ******/
INSERT INTO catalogo.ca_tabla(
            ta_nombre, ta_descripcion, ta_estado)
    VALUES ('pa_tipo_emision_factura', 'Tipos de emisión de facturas', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), 'F', 'Facturación Física', 'Facturación Física', 'V');
INSERT INTO catalogo.ca_catalogo(
            ta_id, ca_codigo, ca_valor, ca_descripcion, ca_estado)
    VALUES ((select ta_id from catalogo.ca_tabla where ta_nombre = 'pa_tipo_impuesto'), 'E', 'Facturación Electrónica', 'Facturación Electrónica', 'V');
