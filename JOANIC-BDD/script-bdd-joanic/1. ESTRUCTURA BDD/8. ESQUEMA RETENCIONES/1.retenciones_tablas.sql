CREATE SCHEMA retencion
    AUTHORIZATION postgres;

/****** Object:  Tabla dbo.re_retencion ******/
CREATE SEQUENCE retencion.re_retencion_re_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE retencion.re_retencion_re_id_seq
    OWNER TO postgres;
/****** Object:  Tabla tributacion.re_retencion_re_id_seq ******/
CREATE TABLE retencion.re_retencion (
  re_id                  bigint        NOT NULL DEFAULT nextval('retencion.re_retencion_re_id_seq'::regclass),
  em_id                  integer       NOT NULL,
  es_id                  bigint        NOT NULL,
  pe_id                  bigint        NOT NULL,
  pv_id                  integer       NOT NULL,
  co_id                  integer       NOT NULL,
  re_secuencial          varchar(9)    NOT NULL,
  re_clave_acceso        varchar(49)   NULL,
  re_fecha_emision       date          NOT NULL,
  re_total               numeric(15,2) NOT NULL DEFAULT 0,
  re_xml                 text          NULL,
  re_origen_documento    varchar(5)    NULL,                       --catalogo: pa_origen_documento_sri
  re_documento_id        bigint        NULL,
  re_usuario_ing         varchar(16)   NOT NULL,
  re_fecha_ing           timestamp without time zone NOT NULL,
  re_usuario_act         varchar(16)   NULL,
  re_fecha_act           timestamp without time zone NULL,
  re_estado              varchar(5)    NOT NULL,                   --catalogo: pa_estado_sri 
  CONSTRAINT PK_re_retencion_re_id PRIMARY KEY (re_id),
  CONSTRAINT FK_re_retencion_em_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT FK_re_retencion_ts_establecimiento_es_id FOREIGN KEY (es_id)
  REFERENCES tributario_sri.ts_establecimiento (es_id),
  CONSTRAINT FK_re_retencion_ts_punto_emision_pe_id FOREIGN KEY (pe_id)
  REFERENCES tributario_sri.ts_punto_emision (pe_id)
  --CONSTRAINT FK_re_retencion_pv_proveedor FOREIGN KEY (pv_id)
  --REFERENCES proveedor.pv_proveedor (pv_id)
  --CONSTRAINT FK_re_retencion_co_corte FOREIGN KEY (co_id)
  --REFERENCES contable.co_corte (co_id)
);
ALTER TABLE retencion.re_retencion
  OWNER TO postgres;

/****** Object:  Tabla dbo.re_retencion_detalle ******/
CREATE SEQUENCE retencion.re_retencion_detalle_rd_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE retencion.re_retencion_detalle_rd_id_seq
    OWNER TO postgres;
/****** Object:  Tabla retencion.re_retencion_detalle ******/
CREATE TABLE retencion.re_retencion_detalle (
  rd_id                              bigint        NOT NULL DEFAULT nextval('retencion.re_retencion_detalle_rd_id_seq'::regclass),
  re_id                              bigint        NOT NULL,
  rd_tipo_impuesto                   varchar(5)    NOT NULL,       --catalogo: pa_tipo_impuesto
  rd_codigo_retencion                varchar(10)   NOT NULL,
  rd_base_imponibleo                 numeric(15,2) NOT NULL,
  rd_porcentaje                      numeric(5,2)  NOT NULL,
  rd_valor                           numeric(5,2)  NOT NULL,
  ce_usuario_ing                     varchar(16)   NOT NULL,
  ce_fecha_ing                       timestamp without time zone NOT NULL,
  ce_usuario_act                     varchar(16)   NULL,
  ce_fecha_act                       timestamp without time zone NULL,
  ce_estado                          char(1)       NOT NULL,
  CONSTRAINT PK_re_retencion_detalle_rd_id PRIMARY KEY (rd_id),
  CONSTRAINT FK_re_retencion_re_retencion_detalle_re_id FOREIGN KEY (re_id)
  REFERENCES retencion.re_retencion (re_id)
);
ALTER TABLE retencion.re_retencion_detalle
  OWNER TO postgres;
