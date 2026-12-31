CREATE SCHEMA parametro
    AUTHORIZATION postgres;

/****** Object:  Tabla dbo.pa_menu ******/
CREATE SEQUENCE parametro.pa_menu_me_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;
/****** Object:  Table dbo.pa_menu ******/
CREATE TABLE parametro.pa_menu
(
  me_id              smallint     NOT NULL DEFAULT nextval('parametro.pa_menu_me_id_seq'::regclass),
  me_id_superior     smallint     NULL,
  me_abreviatura     varchar(6)   NOT NULL,
  me_expandido       boolean      NULL,
  me_descripcion     varchar(30)  NOT NULL,
  me_ruta            varchar(254) NULL,
  me_parametros      varchar(100) NULL,
  me_icono           varchar(254) NULL,
  me_estado          char(1)      NOT NULL,
  CONSTRAINT "PK_pa_menu_me_id" PRIMARY KEY (me_id),
  CONSTRAINT "FK_pa_menu_me_id_me_id_superior" FOREIGN KEY (me_id_superior)
  REFERENCES parametro.pa_menu (me_id) MATCH SIMPLE
  ON UPDATE NO ACTION ON DELETE NO ACTION,
  UNIQUE (me_abreviatura)
);
COMMENT ON COLUMN parametro.pa_menu.me_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN parametro.pa_menu.me_id_superior
    IS 'ID padre relacionado con el menu superior en caso de ser submenu';
COMMENT ON COLUMN parametro.pa_menu.me_abreviatura
    IS 'Abreviatura unica utilizada en busquedas o agrupaciones';
COMMENT ON COLUMN parametro.pa_menu.me_expandido
    IS 'Componente que indica si esta expandido o no el menu';
COMMENT ON COLUMN parametro.pa_menu.me_descripcion
    IS 'Descripcion que se visualizara en el menu';
COMMENT ON COLUMN parametro.pa_menu.me_ruta
    IS 'url de la pagina a ser invocada';
COMMENT ON COLUMN parametro.pa_menu.me_parametros
    IS 'Parametros iniciales que necesite la pagina al ser invocada';
COMMENT ON COLUMN parametro.pa_menu.me_icono
    IS 'Icono que se mostrara en la aplicacion';
COMMENT ON COLUMN parametro.pa_menu.me_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla parametro.pa_nivel ******/
CREATE TABLE parametro.pa_nivel_defecto
(
  ni_nivel                smallint     NULL,
  ni_longitud             smallint     NULL,
  ni_descripcion          varchar(80)  NULL,
  UNIQUE (ni_nivel, ni_longitud, ni_descripcion)
);
COMMENT ON COLUMN parametro.pa_nivel_defecto.ni_nivel
    IS 'ID clave primaria de tabla por defecto';
COMMENT ON COLUMN parametro.pa_nivel_defecto.ni_longitud
    IS 'Longitud de campo por defecto definido en el nivel';
COMMENT ON COLUMN parametro.pa_nivel_defecto.ni_descripcion
    IS 'Descripcion del campo por defecto';

/****** Object:  Tabla parametro.pa_nivel ******/
CREATE TABLE parametro.pa_cuenta_defecto
( pc_cuenta               varchar(30)  NOT NULL,
  pc_cuenta_padre         varchar(30)  NULL,
  pc_nivel                smallint     NOT NULL,
  pc_nombre               varchar(80)  NOT NULL,
  pc_contabiliza          boolean      NOT NULL,
  pc_naturaleza           varchar(5)   NOT NULL,
  UNIQUE (pc_cuenta)
);
COMMENT ON COLUMN parametro.pa_cuenta_defecto.pc_cuenta
    IS 'Cuenta contable definida en el plan de cuentas por defecto';
COMMENT ON COLUMN parametro.pa_cuenta_defecto.pc_cuenta_padre
    IS 'Cuenta contable padre definda en el plan de cuentas por defecto';
COMMENT ON COLUMN parametro.pa_cuenta_defecto.pc_nivel
    IS 'Nivel definido para la cuenta contable';
COMMENT ON COLUMN parametro.pa_cuenta_defecto.pc_nombre
    IS 'Nombre de la cuenta contable por defecto';
COMMENT ON COLUMN parametro.pa_cuenta_defecto.pc_contabiliza
    IS 'Establece si la cuenta contable debe ser contabilizada valor definido por defecto';
COMMENT ON COLUMN parametro.pa_cuenta_defecto.pc_naturaleza
    IS 'Naturaleza de la cuenta D: DEBITO, C: CREDITO catalogo [pa_naturaleza_cuenta]';