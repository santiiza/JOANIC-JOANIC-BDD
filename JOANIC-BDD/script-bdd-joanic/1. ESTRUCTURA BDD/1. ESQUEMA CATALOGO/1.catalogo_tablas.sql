CREATE SCHEMA catalogo
    AUTHORIZATION postgres;

/****** Object:  Tabla dbo.ca_tabla ******/
CREATE SEQUENCE catalogo.ca_tabla_ta_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
CREATE TABLE catalogo.ca_tabla
(
  ta_id             integer      NOT NULL DEFAULT nextval('catalogo.ca_tabla_ta_id_seq'::regclass),
  ta_nombre         varchar(30)  NOT NULL,
  ta_descripcion    varchar(80)  NULL,
  ta_estado         char(1)      NOT NULL,
  CONSTRAINT "PK_ca_tabla_ta_id" PRIMARY KEY (ta_id),
  UNIQUE (ta_nombre)
);
COMMENT ON COLUMN catalogo.ca_tabla.ta_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN catalogo.ca_tabla.ta_nombre
    IS 'Nombre de la tabla logica';
COMMENT ON COLUMN catalogo.ca_tabla.ta_descripcion
    IS 'Descripcion de la tabla logica';
COMMENT ON COLUMN catalogo.ca_tabla.ta_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Table dbo.ca_catalogo ******/
CREATE SEQUENCE catalogo.ca_catalogo_ca_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
CREATE TABLE catalogo.ca_catalogo
(
  ca_id             integer      NOT NULL DEFAULT nextval('catalogo.ca_catalogo_ca_id_seq'::regclass),
  ca_id_superior    integer      NULL,
  ta_id             integer      NOT NULL,
  ca_codigo         varchar(5)   NOT NULL,
  ca_valor          varchar(80)  NOT NULL,
  ca_descripcion    varchar(200) NULL,
  ca_valor_aux_1    varchar(80)  NULL,
  ca_valor_aux_2    varchar(80)  NULL,
  ca_valor_aux_3    varchar(80)  NULL,
  ca_estado         char(1)      NOT NULL,
  CONSTRAINT "PK_ca_catalogo_ca_id" PRIMARY KEY (ca_id),
  UNIQUE (ca_id_superior, ta_id, ca_codigo),
  CONSTRAINT "FK_ca_catalogo_ca_tabla_ta_id" FOREIGN KEY (ta_id)
  REFERENCES catalogo.ca_tabla (ta_id),
  CONSTRAINT FK_ca_catalogo_ca_id_superior FOREIGN KEY (ca_id_superior)
  REFERENCES catalogo.ca_catalogo (ca_id)
  ON UPDATE NO ACTION ON DELETE CASCADE
);
COMMENT ON COLUMN catalogo.ca_catalogo.ca_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN catalogo.ca_catalogo.ca_id_superior
    IS 'ID padre relacionado con el catalogo superior en caso de ser catalogo derivada';
COMMENT ON COLUMN catalogo.ca_catalogo.ta_id
    IS 'ID clave foranea de ca_tabla [ta_id]';
COMMENT ON COLUMN catalogo.ca_catalogo.ca_codigo
    IS 'Codigo de identificacion del catalogo utilizado en tablas referenciales';
COMMENT ON COLUMN catalogo.ca_catalogo.ca_valor
    IS 'Valor asociado al codigo del catalogo';
COMMENT ON COLUMN catalogo.ca_catalogo.ca_descripcion
    IS 'Descripcion del catalogo detallado';
COMMENT ON COLUMN catalogo.ca_catalogo.ca_valor_aux_1
    IS 'Valor auxiliar 1 relacionado con el codigo del catalogo';
COMMENT ON COLUMN catalogo.ca_catalogo.ca_valor_aux_2
    IS 'Valor auxiliar 2 relacionado con el codigo del catalogo';
COMMENT ON COLUMN catalogo.ca_catalogo.ca_valor_aux_3
    IS 'Valor auxiliar 3 relacionado con el codigo del catalogo';
COMMENT ON COLUMN catalogo.ca_catalogo.ca_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';