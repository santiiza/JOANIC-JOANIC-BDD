CREATE SCHEMA documental
    AUTHORIZATION postgres;

/****** Object:  Tabla documental.do_clase ******/
CREATE SEQUENCE documental.do_clase_cs_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    MAXVALUE 32767
    CACHE 1;

ALTER SEQUENCE documental.do_clase_cs_id_seq
    OWNER TO postgres;

CREATE TABLE documental.do_clase
(
  cs_id                  smallint     NOT NULL DEFAULT nextval('documental.do_clase_cs_id_seq'::regclass),
  cs_nombre_clase        varchar(30)  NOT NULL,
  cs_descripcion         text         NOT NULL,
  cs_path                text         NULL,
  cs_usuario_ing         varchar(16)  NOT NULL,
  cs_fecha_ing           timestamp without time zone NOT NULL,
  cs_usuario_act         varchar(16)  NULL,
  cs_fecha_act           timestamp without time zone NULL,
  cs_estado              char(1)      NOT NULL,
  CONSTRAINT "PK_do_clase_cs_id" PRIMARY KEY (cs_id),
  UNIQUE (cs_nombre_clase)
)
WITH (
  OIDS=FALSE
);
ALTER TABLE documental.do_clase
  OWNER TO postgres;

/****** Object:  Tabla documental.do_meta_data ******/
CREATE SEQUENCE documental.do_meta_data_md_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    MAXVALUE 9223372036854775807
    CACHE 1;

ALTER SEQUENCE documental.do_meta_data_md_id_seq
    OWNER TO postgres;

CREATE TABLE documental.do_meta_data
(
  md_id                 bigint       NOT NULL DEFAULT nextval('documental.do_meta_data_md_id_seq'::regclass),
  cs_id                 smallint     NOT NULL,
  md_titulo             varchar(254) NULL,
  md_tipo               varchar(20)  NULL,
  md_fecha_vencimiento  timestamp without time zone NULL,,
  md_usuario_ing        varchar(16)  NOT NULL,
  md_fecha_ing          timestamp without time zone NOT NULL,
  md_usuario_act        varchar(16)  NULL,
  md_fecha_act          timestamp without time zone NULL
  CONSTRAINT "PK_do_meta_data_md_id" PRIMARY KEY (md_id),
  UNIQUE (ro_nombre)
)
WITH (
  OIDS=FALSE
);
ALTER TABLE documental.do_meta_data
  OWNER TO postgres;
