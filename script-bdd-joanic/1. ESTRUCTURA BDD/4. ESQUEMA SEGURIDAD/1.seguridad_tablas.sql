CREATE SCHEMA seguridad
    AUTHORIZATION postgres;

/****** Object:  Tabla seguridad.se_usuario ******/
CREATE SEQUENCE seguridad.se_usuario_us_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;

ALTER SEQUENCE seguridad.se_usuario_us_id_seq
    OWNER TO postgres;

CREATE TABLE seguridad.se_usuario
(
  us_id                  integer      NOT NULL DEFAULT nextval('seguridad.se_usuario_us_id_seq'::regclass),
  us_id_superior         integer      NULL,
  us_nombre              varchar(50)  NOT NULL,
  us_apellido            varchar(50)  NOT NULL,
  us_nombre_completo     varchar(100) NOT NULL,
  us_tipo_nui            varchar(5)   NOT NULL,
  us_nui                 varchar(15)  NOT NULL,
  us_login               varchar(16)  NOT NULL,
  us_clave               character varying(254) NOT NULL,
  us_guid                character varying(254) NOT NULL,
  us_fecha_nac           date         NOT NULL,
  us_foto                text         NULL,
  us_genero              char(1)      NULL,
  us_email               varchar(80)  NULL,
  us_cargo               varchar(5)   NULL,
  us_direccion           varchar(254) NULL,
  us_telefono1           varchar(12)  NULL,
  us_telefono2           varchar(12)  NULL,
  us_metas               double precision NULL,
  us_factor              double precision NULL,
  us_usuario_ing         varchar(16)  NOT NULL,
  us_fecha_ing           timestamp without time zone NOT NULL,
  us_usuario_act         varchar(16)  NULL,
  us_fecha_act           timestamp without time zone NULL,
  us_estado              char(1)      NOT NULL,
  CONSTRAINT "PK_se_usuario_us_id" PRIMARY KEY (us_id),
  CONSTRAINT "FK_se_usuario_us_id_us_id_superior" FOREIGN KEY (us_id_superior)
  REFERENCES seguridad.se_usuario (us_id) MATCH SIMPLE
  ON UPDATE NO ACTION ON DELETE NO ACTION,
  UNIQUE (us_login)
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_se_usuario_us_nombre_completo
    ON seguridad.se_usuario (us_nombre_completo);
CREATE INDEX idx_se_usuario_us_nombre
    ON seguridad.se_usuario (us_nombre);
CREATE INDEX idx_se_usuario_us_apellido
    ON seguridad.se_usuario (us_apellido);
CREATE INDEX idx_se_usuario_us_nui
    ON seguridad.se_usuario (us_nui);
ALTER TABLE seguridad.se_usuario
  OWNER TO postgres;

/****** Object:  Tabla dbo.se_rol ******/
CREATE SEQUENCE seguridad.se_rol_ro_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;

ALTER SEQUENCE seguridad.se_rol_ro_id_seq
    OWNER TO postgres;

CREATE TABLE seguridad.se_rol
(
  ro_id              smallint     NOT NULL DEFAULT nextval('seguridad.se_rol_ro_id_seq'::regclass),
  ro_nombre          varchar(60)  NOT NULL,
  ro_descripcion     varchar(254) NULL,
  ro_usuario_ing     varchar(16)  NOT NULL,
  ro_fecha_ing       timestamp without time zone NOT NULL,
  ro_usuario_act     varchar(16)  NULL,
  ro_fecha_act       timestamp without time zone NULL,
  ro_estado          char(1)      NOT NULL,
  CONSTRAINT "PK_se_rol_ro_id" PRIMARY KEY (ro_id),
  UNIQUE (ro_nombre)
);
ALTER TABLE seguridad.se_rol
  OWNER TO postgres;
COMMENT ON COLUMN seguridad.se_rol.ro_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN seguridad.se_rol.ro_nombre
    IS 'Nombre del rol';
COMMENT ON COLUMN seguridad.se_rol.ro_descripcion
    IS 'Descripcion definicion del rol';
COMMENT ON COLUMN seguridad.se_rol.ro_usuario_ing
    IS 'Usuario del sistema que registra el rol';
COMMENT ON COLUMN seguridad.se_rol.ro_fecha_ing
    IS 'Fecha en la que se registro en el sistema el rol';
COMMENT ON COLUMN seguridad.se_rol.ro_usuario_act
    IS 'Usuario del sistema que actualiza el rol';
COMMENT ON COLUMN seguridad.se_rol.ro_fecha_act
    IS 'Fecha en la que se actualiza en el sistema el rol';
COMMENT ON COLUMN seguridad.se_rol.ro_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Table seguridad.se_usuario_empresa_rol ******/
CREATE TABLE seguridad.se_usuario_empresa_rol
(
  us_id          integer     NOT NULL,
  em_id          integer     NOT NULL,
  ro_id          smallint    NOT NULL,
  ur_usuario_ing varchar(16) NOT NULL,
  ur_fecha_ing   timestamp without time zone NOT NULL,
  ur_usuario_act varchar(16) NULL,
  ur_fecha_act   timestamp without time zone NULL,
  ur_estado      char(1)     NOT NULL,
  CONSTRAINT "PK_se_usuario_empresa_rol" PRIMARY KEY (us_id, em_id, ro_id),
  CONSTRAINT "FK_se_usuario_empresa_rol_se_usuario_us_id" FOREIGN KEY (us_id)
  REFERENCES seguridad.se_usuario (us_id),
  CONSTRAINT "FK_se_usuario_empresa_rol_em_empresa_em_id" FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id),
  CONSTRAINT "FK_se_usuario_empresa_rol_se_rol_ro_id" FOREIGN KEY (ro_id)
  REFERENCES seguridad.se_rol (ro_id)
);
ALTER TABLE seguridad.se_usuario_empresa_rol
  OWNER TO postgres;
COMMENT ON COLUMN seguridad.se_usuario_empresa_rol.ro_id
    IS 'FK del rol a la que pertenece la relacion del usuario';
COMMENT ON COLUMN seguridad.se_usuario_empresa_rol.us_id
    IS 'FK del usuario a la que pertenece el rol';
COMMENT ON COLUMN seguridad.se_usuario_empresa_rol.ur_usuario_ing
    IS 'Usuario del sistema que registra la relacion usuario rol';
COMMENT ON COLUMN seguridad.se_usuario_empresa_rol.ur_fecha_ing
    IS 'Fecha en la que se registro en el sistema la relacion usuario rol';
COMMENT ON COLUMN seguridad.se_usuario_empresa_rol.ur_usuario_act
    IS 'Usuario del sistema que actualiza la relacion usuario rol';
COMMENT ON COLUMN seguridad.se_usuario_empresa_rol.ur_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la relacion usuario rol';
COMMENT ON COLUMN seguridad.se_usuario_empresa_rol.ur_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Table seguridad.se_menu_rol ******/
CREATE TABLE seguridad.se_menu_rol
(
  me_id          smallint    NOT NULL,
  ro_id          smallint    NOT NULL,
  mr_usuario_ing varchar(16) NOT NULL,
  mr_fecha_ing   timestamp without time zone NOT NULL,
  mr_usuario_act varchar(16) NULL,
  mr_fecha_act   timestamp without time zone NULL,
  mr_estado      char(1)     NOT NULL,
  CONSTRAINT "PK_se_menu_rol" PRIMARY KEY (me_id, ro_id),
  CONSTRAINT "FK_se_menu_rol_pa_menu_me_id" FOREIGN KEY (me_id) REFERENCES parametro.pa_menu (me_id),
  CONSTRAINT "FK_se_menu_rol_se_rol_ro_id" FOREIGN KEY (ro_id) REFERENCES seguridad.se_rol (ro_id)
);
ALTER TABLE seguridad.se_menu_rol
  OWNER TO postgres;
COMMENT ON COLUMN seguridad.se_menu_rol.me_id
    IS 'FK del menu a la que pertenece la relacion del rol';
COMMENT ON COLUMN seguridad.se_menu_rol.ro_id
    IS 'FK del rol a la que pertenece el menu';
COMMENT ON COLUMN seguridad.se_menu_rol.mr_usuario_ing
    IS 'Usuario del sistema que registra la relacion menu rol';
COMMENT ON COLUMN seguridad.se_menu_rol.mr_fecha_ing
    IS 'Fecha en la que se registro en el sistema la relacion menu rol';
COMMENT ON COLUMN seguridad.se_menu_rol.mr_usuario_act
    IS 'Usuario del sistema que actualiza la relacion menu rol';
COMMENT ON COLUMN seguridad.se_menu_rol.mr_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la relacion menu rol';
COMMENT ON COLUMN seguridad.se_menu_rol.mr_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla seguridad.se_conexion ******/
CREATE SEQUENCE seguridad.se_conexion_cn_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
ALTER SEQUENCE seguridad.se_conexion_cn_id_seq
    OWNER TO postgres;
CREATE TABLE seguridad.se_conexion
(
  cn_id          bigint      NOT NULL DEFAULT nextval('seguridad.se_conexion_cn_id_seq'::regclass),
  us_id          integer     NOT NULL,
  cn_login       varchar(16) NOT NULL,
  cn_terminal    varchar(50) NOT NULL,
  cn_token       text        NOT NULL,
  cn_fecha_ing   timestamp without time zone NOT NULL,
  cn_fecha_sal   timestamp without time zone NULL,
  cn_revocado    boolean     NOT NULL DEFAULT FALSE,
  CONSTRAINT "PK_se_conexion" PRIMARY KEY (cn_id),
  CONSTRAINT "FK_se_conexion_se_usuario_us_id" FOREIGN KEY (us_id) REFERENCES seguridad.se_usuario (us_id)
);
ALTER TABLE seguridad.se_conexion
  OWNER TO postgres;