CREATE SCHEMA tributario_sri
    AUTHORIZATION postgres;

/****** Object:  Secuencia para PK ******/
CREATE SEQUENCE tributario_sri.ts_establecimiento_es_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;

ALTER SEQUENCE tributario_sri.ts_establecimiento_es_id_seq
    OWNER TO postgres;

/****** Object:  Tabla tributario_sri.ts_establecimiento ******/
CREATE TABLE tributario_sri.ts_establecimiento (
  es_id             bigint        NOT NULL DEFAULT nextval('tributario_sri.ts_establecimiento_es_id_seq'::regclass),
  em_id             integer       NOT NULL,
  es_codigo         varchar(3)    NOT NULL,
  es_nombre         varchar(254)  NULL,
  es_direccion      varchar(508)  NOT NULL,
  es_usuario_ing    varchar(16)   NOT NULL,
  es_fecha_ing      timestamp without time zone NOT NULL,
  es_usuario_act    varchar(16)   NULL,
  es_fecha_act      timestamp without time zone NULL,
  es_estado         char(1)       NOT NULL,
  CONSTRAINT PK_ts_establecimiento_es_id PRIMARY KEY (es_id),
  CONSTRAINT FK_ts_establecimiento_em_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  UNIQUE (em_id, es_codigo)
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_ts_establecimiento_entidad
    ON tributario_sri.ts_establecimiento (es_codigo);
CREATE INDEX idx_ts_establecimiento_empresa_id
    ON tributario_sri.ts_establecimiento (em_id, es_codigo);
ALTER TABLE tributario_sri.ts_establecimiento
  OWNER TO postgres;
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.em_id
    IS 'Codigo de empresa relacionado con la tabla [core.em_empresa]';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_codigo
    IS 'El codigo SRI del establecimiento [001, 002, 003]';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_nombre
    IS 'Nombre comercial del establecimiento';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_direccion
    IS 'Direccion del establecimiento';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_usuario_ing
    IS 'Usuario del sistema que registra el contacto';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_fecha_ing
    IS 'Fecha en la que se registro en el sistema el contacto';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_usuario_act
    IS 'Usuario del sistema que actualiza el contacto';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_fecha_act
    IS 'Fecha en la que se actualiza en el sistema el contacto';
COMMENT ON COLUMN tributario_sri.ts_establecimiento.es_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.ts_punto_emision  ******/
CREATE SEQUENCE tributario_sri.ts_punto_emision_pe_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE tributario_sri.ts_punto_emision_pe_id_seq
    OWNER TO postgres;
CREATE TABLE tributario_sri.ts_punto_emision
(
  pe_id                   bigint       NOT NULL DEFAULT nextval('tributario_sri.ts_punto_emision_pe_id_seq'::regclass),
  es_id                   bigint       NOT NULL,
  pe_codigo               varchar(3)   NOT NULL,
  pe_nombre               varchar(254) NULL,
  pe_usuario_ing          varchar(16)  NOT NULL,
  pe_fecha_ing            timestamp without time zone NOT NULL,
  pe_usuario_act          varchar(16)  NULL,
  pe_fecha_act            timestamp without time zone NULL,
  pe_estado               char(1)      NOT NULL,
  CONSTRAINT "PK_ts_punto_emision_pe_id" PRIMARY KEY (pe_id),
  CONSTRAINT FK_ts_punto_emision_ts_establecimiento_es_id FOREIGN KEY (es_id) 
  REFERENCES tributario_sri.ts_establecimiento (es_id),
  UNIQUE (es_id, pe_codigo)
);
ALTER TABLE tributario_sri.ts_punto_emision
  OWNER TO postgres;