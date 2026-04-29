CREATE SCHEMA core
    AUTHORIZATION postgres;

/****** Object:  Tabla dbo.co_persona  ******/
CREATE TABLE core.co_persona
(
  pe_id                       BIGSERIAL    PRIMARY KEY,
  pe_tipo_persona             varchar(5)   NOT NULL,   --catalogo: pa_tipo_persona
  pe_nombre                   varchar(80)  NULL,
  pe_apellido                 varchar(80)  NULL,
  pe_nombre_completo          varchar(160) NULL,
  pe_fecha_nacimiento         date         NULL,
  pe_genero                   varchar(5)   NOT NULL,   --catalogo: pa_genero
  pe_estado_civil             varchar(5)   NULL,       --catalogo: pa_estado_civil
  pe_tipo_identificacion      varchar(5)   NOT NULL,   --catalogo: pa_tipo_identificacion
  pe_identificacion           varchar(15)  UNIQUE,
  pe_identificacion_fiscal    varchar(15)  UNIQUE,
  pe_nombre_legal             varchar(256) NULL,
  pe_nombre_comercial         varchar(80)  NULL,
  pe_imagen                   bytea        NULL,
  pe_email                    varchar(100) NOT NULL,
  pe_telefono                 varchar(15)  NULL,
  pe_origen_ingresos          varchar(5)   NULL,       --catalogo: pa_origen_ingresos
  pe_pais                     varchar(5)   NULL,       --catalogo: pa_pais
  pe_provincia                varchar(5)   NULL,       --catalogo: pa_provincia
  pe_canton                   varchar(5)   NULL,       --catalogo: pa_canton
  pe_parroquia                varchar(5)   NULL,       --catalogo: pa_parroquia
  pe_codigo_zip               varchar(50)  NULL,
  pe_direccion                varchar(256) NULL,
  pe_usuario_ing              varchar(16)  NOT NULL,
  pe_fecha_ing                timestamp without time zone NOT NULL,
  pe_usuario_act              varchar(16)  NULL,
  pe_fecha_act                timestamp without time zone NULL,
  pe_estado                   char(1)      NOT NULL    --catalogo: pa_estado_general
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_co_persona_pe_nombre_completo
    ON core.co_persona (pe_nombre_completo);
CREATE INDEX idx_co_persona_pe_identificacion
    ON core.co_persona (pe_identificacion);
CREATE INDEX idx_co_persona_pe_identificacion_fiscal
    ON core.co_persona (pe_identificacion_fiscal);
CREATE INDEX idx_co_persona_pe_nombre_legal
    ON core.co_persona (pe_nombre_legal);
CREATE INDEX idx_co_persona_pe_nombre_comercial
    ON core.co_persona (pe_nombre_comercial);

/****** Object:  Secuencia para PK ******/
CREATE SEQUENCE core.co_contacto_cc_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
/****** Object:  Tabla core.co_contacto ******/
CREATE TABLE core.co_contacto (
  cc_id             bigint       NOT NULL DEFAULT nextval('core.co_contacto_cc_id_seq'::regclass),
  cc_tipo_contacto  varchar(5)   NOT NULL,     --catalogo: pa_tipo_contacto
  cc_valor          varchar(256) NOT NULL,
  cc_descripcion    varchar(512) NULL,
  cc_entidad        varchar(30)  NOT NULL,
  cc_entidad_id     bigint       NOT NULL,
  cc_estado         char(1)      NOT NULL,
  CONSTRAINT PK_co_contacto_cc_id PRIMARY KEY (cc_id),
  UNIQUE (cc_entidad, cc_entidad_id, cc_tipo_contacto, cc_valor)
);
/****** Índices para optimizar búsquedas ******/
-- Índice por entidad
CREATE INDEX idx_co_contacto_cc_entidad
    ON core.co_contacto (cc_entidad);
-- Índice compuesto entidad + entidad_id
CREATE INDEX idx_co_contacto_cc_entidad_id
    ON core.co_contacto (cc_entidad, cc_entidad_id);
-- Índice por tipo de contacto
CREATE INDEX idx_co_contacto_cc_tipo_contacto
    ON core.co_contacto (cc_tipo_contacto);
-- Índice parcial para registros activos
CREATE INDEX idx_co_contacto_activos
    ON core.co_contacto (cc_entidad, cc_entidad_id)
    WHERE cc_estado = 'V';
/****** Comentarios de campos ******/
COMMENT ON COLUMN core.co_contacto.cc_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN core.co_contacto.cc_tipo_contacto
    IS 'Codigo de tipo de contacto relacionado con la tabla [pa_tipo_contacto]';
COMMENT ON COLUMN core.co_contacto.cc_valor
    IS 'El valor del tipo de contacto ingresado [telefono, url, correo]';
COMMENT ON COLUMN core.co_contacto.cc_descripcion
    IS 'Opcional: etiqueta (ej. personal, trabajo)';
COMMENT ON COLUMN core.co_contacto.cc_entidad
    IS 'Entidad relacionada con el contacto: etiqueta (nombre de la tabla)';
COMMENT ON COLUMN core.co_contacto.cc_entidad_id
    IS 'Código único de la tabla relacionada (clave primaria relacionada)';
COMMENT ON COLUMN core.co_contacto.cc_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.co_tenant  ******/
CREATE SEQUENCE core.co_tenant_te_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
CREATE TABLE core.co_tenant
(
  ct_id                   integer       NOT NULL DEFAULT nextval('core.co_tenant_te_id_seq'::regclass),
  ct_nombre               varchar(100)  NOT NULL,
  ct_moneda               varchar(5)    NOT NULL,    --catalogo: pa_moneda
  ct_descripcion          varchar(1024) NULL,
  ct_tipo_normativa       varchar(5)    NOT NULL,        --catalogo: pa_tipo_normativa
  ct_tipo_cliente_erp     varchar(5)    NOT NULL,        --catalogo: pa_tipo_cliente_erp
  ct_estado               char(1)       NOT NULL,
  CONSTRAINT "PK_co_tenant_ct_id" PRIMARY KEY (ct_id),
  UNIQUE (ct_nombre)
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_co_tenant_ct_nombre
    ON core.co_tenant (ct_nombre);

/****** Object:  Tabla dbo.em_empresa ******/
CREATE SEQUENCE core.em_empresa_em_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
CREATE TABLE core.em_empresa
(
  em_id                       bigint       NOT NULL DEFAULT nextval('core.em_empresa_em_id_seq'::regclass),
  te_id                       integer      NOT NULL,
  em_moneda                   varchar(5)   NOT NULL,   --catalogo: pa_moneda
  em_identificacion_fiscal    varchar(13)  NOT NULL,
  em_nombre_legal             varchar(254) NOT NULL,
  em_nombre_comercial         varchar(80)  NOT NULL,
  em_fecha_inicio_actividad   date         NOT NULL,
  em_descripcion              text         NULL,
  em_logo                     bytea        NULL,
  em_direccion                varchar(254) NOT NULL,
  em_niu_representante        varchar(80)  NULL,
  em_representante_legal      varchar(80)  NULL,
  em_usuario_ing              varchar(16)  NOT NULL,
  em_fecha_ing                timestamp without time zone NOT NULL,
  em_usuario_act              varchar(16)  NULL,
  em_fecha_act                timestamp without time zone NULL,
  em_estado                   char(1)      NOT NULL,
  CONSTRAINT "PK_em_empresa_em_id" PRIMARY KEY (em_id),
  UNIQUE (em_nombre_legal),
  CONSTRAINT FK_em_empresa_em_tenant FOREIGN KEY (te_id) 
  REFERENCES core.em_tenant (te_id)
);
/****** Índices para optimizar búsquedas ******/
-- Índice por entidad
CREATE INDEX idx_em_empresa_em_identificacion_fiscal
    ON core.em_empresa (em_identificacion_fiscal);
CREATE INDEX idx_em_empresa_em_nombre_legal
    ON core.em_empresa (em_nombre_legal);
CREATE INDEX idx_em_empresa_em_nombre_comercial
    ON core.em_empresa (em_nombre_comercial);
CREATE INDEX idx_em_empresa_em_representante_legal
    ON core.em_empresa (em_representante_legal);
COMMENT ON COLUMN core.em_empresa.em_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN core.em_empresa.te_id
    IS 'ID clave foránea de la tabla Tenant';
COMMENT ON COLUMN core.em_empresa.em_moneda
    IS 'Codigo de moneda base que la empresa utiliza relacionado con la tabla [pa_moneda]';
COMMENT ON COLUMN core.em_empresa.em_identificacion_fiscal
    IS 'Numero o identificacion fiscal de la empresa';
COMMENT ON COLUMN core.em_empresa.em_nombre_legal
    IS 'Razón social o nombre legal de la empresa';
COMMENT ON COLUMN core.em_empresa.em_nombre_comercial
    IS 'Nombre comercial de la empresa';
COMMENT ON COLUMN core.em_empresa.em_tipo_persona
    IS 'Codigo tipo de persona relacionado con la tabla [pa_tipo_persona]';
COMMENT ON COLUMN core.em_empresa.em_fecha_inicio_actividad
    IS 'Fecha en la inicia actividades la empresa';
COMMENT ON COLUMN core.em_empresa.em_logo
    IS 'Imagen o logo en bytes de la empresa';
COMMENT ON COLUMN core.em_empresa.em_direccion
    IS 'Direccion de la empresa';
COMMENT ON COLUMN core.em_empresa.em_pais
    IS 'Pais de la empresa relacionado con la tabla [pa_pais]';
COMMENT ON COLUMN core.em_empresa.em_provincia
    IS 'Provincia de la empresa relacionado con la tabla [pa_provincia]';
COMMENT ON COLUMN core.em_empresa.em_ciudad
    IS 'Ciudad de la empresa relacionado con la tabla [pa_ciudad]';
COMMENT ON COLUMN core.em_empresa.em_codigo_zip
    IS 'Codigo postal de la empresa';
COMMENT ON COLUMN core.em_empresa.em_niu_representante
    IS 'Identificacion del representante ';
COMMENT ON COLUMN core.em_empresa.em_representante_legal
    IS 'Nombre del representante legal de la empresa';
COMMENT ON COLUMN core.em_empresa.em_usuario_ing
    IS 'Usuario del sistema que registra la empresa';
COMMENT ON COLUMN core.em_empresa.em_fecha_ing
    IS 'Fecha en la que se registro en el sistema la empresa';
COMMENT ON COLUMN core.em_empresa.em_usuario_act
    IS 'Usuario del sistema que actualiza la empresa';
COMMENT ON COLUMN core.em_empresa.em_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la empresa';
COMMENT ON COLUMN core.em_empresa.em_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.em_oficina ******/
CREATE SEQUENCE core.em_oficina_of_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
CREATE TABLE core.em_oficina
(
  of_id              integer      NOT NULL DEFAULT nextval('core.em_oficina_of_id_seq'::regclass),
  of_id_superior     integer      NULL,
  em_id              integer      NOT NULL,
  of_nombre          varchar(60)  NOT NULL,
  of_direccion       varchar(254) NULL,
  of_contabiliza     boolean      NOT NULL,
  of_consolida       boolean      NOT NULL,
  of_usuario_ing     varchar(16)  NOT NULL,
  of_fecha_ing       timestamp without time zone NOT NULL,
  of_usuario_act     varchar(16)  NULL,
  of_fecha_act       timestamp without time zone NULL,
  of_estado          char(1)      NOT NULL,
  CONSTRAINT PK_em_oficina_of_id PRIMARY KEY (of_id),
  UNIQUE (em_id, of_nombre),
  CONSTRAINT FK_em_oficina_em_empresa_em_id FOREIGN KEY (em_id) 
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT FK_em_oficina_of_id_superior FOREIGN KEY (of_id_superior)
    REFERENCES core.em_oficina (of_id)
  ON UPDATE NO ACTION ON DELETE CASCADE
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_em_oficina_of_nombre
    ON core.em_oficina (of_nombre);
/****** Comentarios de campos ******/
COMMENT ON COLUMN core.em_oficina.of_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN core.em_oficina.of_id_superior
    IS 'ID padre relacionado con la oficina superior en caso de ser oficina derivada';
COMMENT ON COLUMN core.em_oficina.em_id
    IS 'FK de la empresa a la que pertence la oficina';
COMMENT ON COLUMN core.em_oficina.of_nombre
    IS 'Nombre de la oficina';
COMMENT ON COLUMN core.em_oficina.of_direccion
    IS 'Direccion de la oficina';
COMMENT ON COLUMN core.em_oficina.of_contabiliza
    IS 'Oficina genera movimientos contables (SI: true o NO: false)';
COMMENT ON COLUMN core.em_oficina.of_consolida
    IS 'Oficina consolida saldos (SI: true o NO: false)';
COMMENT ON COLUMN core.em_oficina.of_usuario_ing
    IS 'Usuario del sistema que registra la oficina';
COMMENT ON COLUMN core.em_oficina.of_fecha_ing
    IS 'Fecha en la que se registro en el sistema la oficina';
COMMENT ON COLUMN core.em_oficina.of_usuario_act
    IS 'Usuario del sistema que actualiza la oficina';
COMMENT ON COLUMN core.em_oficina.of_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la oficina';
COMMENT ON COLUMN core.em_oficina.of_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.pm_departamento ******/
CREATE SEQUENCE core.em_departamento_de_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
CREATE TABLE core.em_departamento
(
  de_id                   bigint       NOT NULL DEFAULT nextval('core.em_departamento_de_id_seq'::regclass),
  de_id_superior          bigint       NULL,
  em_id                   integer      NOT NULL,
  de_nombre               varchar(60)  NOT NULL,
  de_nivel                varchar(5)   NULL,
  de_contabiliza          boolean      NOT NULL,
  de_consolida            boolean      NOT NULL,
  de_usuario_ing          varchar(16)  NOT NULL,
  de_fecha_ing            timestamp without time zone NOT NULL,
  de_usuario_act          varchar(16)  NULL,
  de_fecha_act            timestamp without time zone NULL,
  de_estado               char(1)      NOT NULL,
  CONSTRAINT PK_em_departamento_de_id PRIMARY KEY (de_id),
  UNIQUE (em_id, de_nombre),
  CONSTRAINT FK_em_departamento_em_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT FK_em_departamento_de_id_superior FOREIGN KEY (de_id_superior)
    REFERENCES core.em_departamento (de_id)
  ON UPDATE NO ACTION ON DELETE CASCADE
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_em_departamento_de_nombre
    ON core.em_departamento (de_nombre);
/****** Comentarios de campos ******/
COMMENT ON COLUMN core.em_departamento.de_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN core.em_departamento.de_id_superior
    IS 'ID padre relacionado con el departamento superior en caso de ser departamento derivado';
COMMENT ON COLUMN core.em_departamento.em_id
    IS 'FK de la empresa a la que pertence el departamento';
COMMENT ON COLUMN core.em_departamento.de_nombre
    IS 'Nombre del departamento';
COMMENT ON COLUMN core.em_departamento.de_nivel
    IS 'Nivel del departamento en la estructura jerarquica de la empresa';
COMMENT ON COLUMN core.em_departamento.de_contabiliza
    IS 'Departamento genera movimientos contables (SI: true o NO: false)';
COMMENT ON COLUMN core.em_departamento.de_consolida
    IS 'Departamento consolida saldos (SI: true o NO: false)';
COMMENT ON COLUMN core.em_departamento.de_usuario_ing
    IS 'Usuario del sistema que registra el departamento';
COMMENT ON COLUMN core.em_departamento.de_fecha_ing
    IS 'Fecha en la que se registro en el sistema el departamento';
COMMENT ON COLUMN core.em_departamento.de_usuario_act
    IS 'Usuario del sistema que actualiza el departamento';
COMMENT ON COLUMN core.em_departamento.de_fecha_act
    IS 'Fecha en la que se actualiza en el sistema el departamento';
COMMENT ON COLUMN core.em_departamento.de_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';