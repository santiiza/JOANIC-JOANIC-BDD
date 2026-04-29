CREATE SCHEMA tributacion
    AUTHORIZATION postgres;

/****** Object:  Tabla tributacion.tr_contribuyente ******/
CREATE TABLE tributacion.tr_contribuyente (
  em_id                  integer       NOT NULL,
  cn_tipo_contribuyente  varchar(5)    NOT NULL,
  cn_codigo_contibuyente varchar(50)   NULL,
  cn_usuario_ing         varchar(16)   NOT NULL,
  cn_fecha_ing           timestamp without time zone NOT NULL,
  cn_usuario_act         varchar(16)   NULL,
  cn_fecha_act           timestamp without time zone NULL,
  cn_estado              char(1)       NOT NULL,
  CONSTRAINT PK_tr_contribuyente_em_id PRIMARY KEY (em_id),
  CONSTRAINT FK_tr_contribuyente_em_empresa FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id)
);
ALTER TABLE tributacion.tr_contribuyente
  OWNER TO postgres;

/****** Object:  Tabla dbo.tr_contribuyente_regimen ******/
CREATE SEQUENCE tributacion.tr_contribuyente_regimen_ce_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE tributacion.tr_contribuyente_regimen_ce_id_seq
    OWNER TO postgres;
/****** Object:  Tabla tributacion.tr_contribuyente_regimen ******/
CREATE TABLE tributacion.tr_contribuyente_regimen (
  ce_id                              integer       NOT NULL DEFAULT nextval('tributacion.tr_contribuyente_regimen_ce_id_seq'::regclass),
  em_id                              integer       NOT NULL,
  ce_regimen_tributario              varchar(5)    NOT NULL,       --catalogo: pa_regimen_tributario
  ce_categoria_rimpe                 varchar(5)    NOT NULL,       --catalogo: pa_categoria_rimpe
  ce_fecha_inicio                    date          NOT NULL,
  ce_fecha_fin                       date          NULL,
  ce_resolucion_sri                  varchar(50)   NULL,
  ce_observacion                     text          NULL,
  ce_usuario_ing                     varchar(16)   NOT NULL,
  ce_fecha_ing                       timestamp without time zone NOT NULL,
  ce_usuario_act                     varchar(16)   NULL,
  ce_fecha_act                       timestamp without time zone NULL,
  ce_estado                          char(1)       NOT NULL,
  CONSTRAINT PK_tr_contribuyente_regimen_ce_id PRIMARY KEY (ce_id),
  CONSTRAINT FK_tr_contribuyente_regimen_em_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT chk_tr_contribuyente_regimen_fechas CHECK (ce_fecha_fin IS NULL OR ce_fecha_fin >= ce_fecha_inicio)
);
ALTER TABLE tributacion.tr_contribuyente_regimen
  OWNER TO postgres;

/****** Object:  Tabla dbo.tr_contribuyente_contabilidad ******/
CREATE SEQUENCE tributacion.tr_contribuyente_contabilidad_cc_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE tributacion.tr_contribuyente_contabilidad_cc_id_seq
    OWNER TO postgres;
/****** Object:  Tabla tributacion.tr_contribuyente_contabilidad ******/
CREATE TABLE tributacion.tr_contribuyente_contabilidad (
  cc_id                              integer       NOT NULL DEFAULT nextval('tributacion.tr_contribuyente_contabilidad_cc_id_seq'::regclass),
  em_id                              integer       NOT NULL,
  cc_obligado_contabilidad           boolean       NOT NULL,
  cc_base_legal                      varchar(254)  NULL,
  cc_motivo                          varchar(254)  NULL,
  cc_fecha_inicio                    date          NOT NULL,
  cc_fecha_fin                       date          NULL,
  cc_usuario_ing                     varchar(16)   NOT NULL,
  cc_fecha_ing                       timestamp without time zone NOT NULL,
  cc_usuario_act                     varchar(16)   NULL,
  cc_fecha_act                       timestamp without time zone NULL,
  cc_estado                          char(1)       NOT NULL,
  CONSTRAINT PK_tr_contribuyente_contabilidad_cc_id PRIMARY KEY (cc_id),
  CONSTRAINT FK_tr_contribuyente_contabilidad_em_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT chk_tr_contribuyente_contabilidad_fechas CHECK (cc_fecha_fin IS NULL OR cc_fecha_fin >= cc_fecha_inicio)
);
ALTER TABLE tributacion.tr_contribuyente_contabilidad
  OWNER TO postgres;

/****** Object:  Tabla dbo.tr_contribuyente_obligacion ******/
CREATE SEQUENCE tributacion.tr_contribuyente_obligacion_co_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE tributacion.tr_contribuyente_obligacion_co_id_seq
    OWNER TO postgres;
/****** Object:  Tabla tributacion.tr_contribuyente_obligacion ******/
CREATE TABLE tributacion.tr_contribuyente_obligacion (
  co_id                              integer       NOT NULL DEFAULT nextval('tributacion.tr_contribuyente_obligacion_co_id_seq'::regclass),
  em_id                              integer       NOT NULL,
  co_tipo_obligacion                 varchar(5)    NOT NULL,       --catalogo: pa_tipo_obligacion
  co_periodicidad                    varchar(5)    NULL,           --catalogo: pa_tipo_periodicidad
  co_fecha_inicio                    date          NOT NULL,
  co_fecha_fin                       date          NULL,
  co_base_legal                      varchar(254)  NULL,
  co_observacion                     text          NULL,
  co_usuario_ing                     varchar(16)   NOT NULL,
  co_fecha_ing                       timestamp without time zone NOT NULL,
  co_usuario_act                     varchar(16)   NULL,
  co_fecha_act                       timestamp without time zone NULL,
  co_estado                          char(1)       NOT NULL,
  CONSTRAINT PK_tr_contribuyente_obligacion_co_id PRIMARY KEY (co_id),
  CONSTRAINT FK_tr_contribuyente_obligacion_em_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT chk_tr_contribuyente_obligacion_fechas CHECK (co_fecha_fin IS NULL OR co_fecha_fin >= co_fecha_inicio)
);
ALTER TABLE tributacion.tr_contribuyente_obligacion
  OWNER TO postgres;

/****** Object:  Tabla dbo.tr_contribuyente_retencion ******/
CREATE SEQUENCE tributacion.tr_contribuyente_retencion_ct_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE tributacion.tr_contribuyente_retencion_ct_id_seq
    OWNER TO postgres;
/****** Object:  Tabla tributacion.tr_contribuyente_retencion ******/
CREATE TABLE tributacion.tr_contribuyente_retencion (
  ct_id                              integer       NOT NULL DEFAULT nextval('tributacion.tr_contribuyente_retencion_ct_id_seq'::regclass),
  em_id                              integer       NOT NULL,
  ct_agente_retencion                boolean       NOT NULL,
  ct_codigo_retencion                varchar(20)   NOT NULL,
  ct_tipo_retencion                  varchar(5)    NULL,           --catalogo: pa_tipo_retencion
  ce_resolucion_sri                  varchar(100)  NULL,
  ct_fecha_inicio                    date          NOT NULL,
  ct_fecha_fin                       date          NULL,
  ct_observacion                     text          NULL,
  ct_usuario_ing                     varchar(16)   NOT NULL,
  ct_fecha_ing                       timestamp without time zone NOT NULL,
  ct_usuario_act                     varchar(16)   NULL,
  ct_fecha_act                       timestamp without time zone NULL,
  ct_estado                          char(1)       NOT NULL,
  CONSTRAINT PK_tr_contribuyente_retencion_ct_id PRIMARY KEY (ct_id),
  CONSTRAINT FK_tr_contribuyente_retencion_em_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT chk_tr_contribuyente_retencion_fechas CHECK (ct_fecha_fin IS NULL OR ct_fecha_fin >= ct_fecha_inicio)
);
ALTER TABLE tributacion.tr_contribuyente_retencion
  OWNER TO postgres;

/****** Object:  Tabla dbo.tr_contribuyente_actividad ******/
CREATE SEQUENCE tributacion.tr_contribuyente_actividad_ac_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE tributacion.tr_contribuyente_actividad_ac_id_seq
    OWNER TO postgres;
/****** Object:  Tabla tributacion.tr_contribuyente_actividad ******/
CREATE TABLE tributacion.tr_contribuyente_actividad (
  ac_id                              integer       NOT NULL DEFAULT nextval('tributacion.tr_contribuyente_actividad_ac_id_seq'::regclass),
  em_id                              integer       NOT NULL,
  ac_principal                       boolean       NOT NULL DEFAULT FALSE,
  ac_tipo_actividad                  varchar(5)    NULL,           --catalogo: pa_tipo_actividad
  ac_fecha_inicio                    date          NOT NULL,
  ac_fecha_fin                       date          NULL,
  ac_observacion                     text          NULL,
  ac_usuario_ing                     varchar(16)   NOT NULL,
  ac_fecha_ing                       timestamp without time zone NOT NULL,
  ac_usuario_act                     varchar(16)   NULL,
  ac_fecha_act                       timestamp without time zone NULL,
  ac_estado                          char(1)       NOT NULL,
  CONSTRAINT PK_tr_contribuyente_actividad_ac_id PRIMARY KEY (ac_id),
  CONSTRAINT FK_tr_contribuyente_retencion_em_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT chk_tr_contribuyente_actividad_fechas CHECK (ac_fecha_fin IS NULL OR ac_fecha_fin >= ac_fecha_inicio)

);
ALTER TABLE tributacion.tr_contribuyente_actividad
  OWNER TO postgres;
