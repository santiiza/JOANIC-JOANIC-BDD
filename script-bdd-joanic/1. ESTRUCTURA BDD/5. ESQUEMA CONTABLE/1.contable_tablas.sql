CREATE SCHEMA contable
    AUTHORIZATION postgres;

/****** Object:  Tabla dbo.co_nivel ******/
CREATE SEQUENCE contable.co_nivel_ni_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    MAXVALUE 32000
    CACHE 1;

ALTER SEQUENCE contable.co_nivel_ni_id_seq
    OWNER TO postgres;

CREATE TABLE contable.co_nivel
(
  ni_id                   smallint     NOT NULL DEFAULT nextval('contable.co_nivel_ni_id_seq'::regclass),
  ni_nivel                smallint     NOT NULL,
  em_id                   integer      NOT NULL,
  ni_longitud             smallint     NOT NULL,
  ni_descripcion          char(1)      NOT NULL,
  ni_usuario_ing          varchar(16)  NOT NULL,
  ni_fecha_ing            timestamp without time zone NOT NULL,
  ni_usuario_act          varchar(16)  NULL,
  ni_fecha_act            timestamp without time zone NULL,
  CONSTRAINT "PK_co_nivel_ni_id" PRIMARY KEY (ni_id),
  CONSTRAINT "FK_co_nivel_em_empresa_em_id" FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id)
)
WITH (
  OIDS=FALSE
);
ALTER TABLE contable.co_nivel
    OWNER TO postgres;

COMMENT ON COLUMN contable.co_nivel.ni_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN contable.co_nivel.ni_nivel
    IS 'FK de la tabla nivel a la que pertenece la cuenta';
COMMENT ON COLUMN contable.co_nivel.em_id
    IS 'FK de la tabla empresa a la que pertenece la cuenta';
COMMENT ON COLUMN contable.co_nivel.ni_longitud
    IS 'Longitud total que tendra la cuenta';
COMMENT ON COLUMN contable.co_nivel.ni_descripcion
    IS 'Descripcion de la cuenta contable';
COMMENT ON COLUMN contable.co_nivel.ni_usuario_ing
    IS 'Usuario del sistema que registra la cuenta contable';
COMMENT ON COLUMN contable.co_nivel.ni_fecha_ing
    IS 'Fecha en la que se registro en el sistema la cuenta contable';
COMMENT ON COLUMN contable.co_nivel.ni_usuario_act
    IS 'Usuario del sistema que actualiza la cuenta contable';
COMMENT ON COLUMN contable.co_nivel.ni_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la cuenta contable';

/****** Object:  Tabla dbo.co_plan_cuenta ******/
CREATE TABLE contable.co_plan_cuenta
(
  em_id                   integer      NOT NULL,
  pc_cuenta               varchar(30)  NOT NULL,
  pc_cuenta_padre         varchar(30)  NULL,
  pc_nivel                smallint     NOT NULL,
  pc_nombre               varchar(80)  NOT NULL,
  pc_detalle              varchar(254) NULL,
  pc_contabiliza          boolean      NOT NULL,
  pc_naturaleza           varchar(5)   NOT NULL,
  pc_moneda               varchar(5)   NOT NULL,
  pc_cuenta_puente        boolean      NOT NULL,
  pc_usuario_ing          varchar(16)  NOT NULL,
  pc_fecha_ing            timestamp without time zone NOT NULL,
  pc_usuario_act          varchar(16)  NULL,
  pc_fecha_act            timestamp without time zone NULL,
  pc_estado               char(1)      NOT NULL,
  CONSTRAINT "PK_co_plan_cuenta_pc_id" PRIMARY KEY (em_id, pc_cuenta),
  CONSTRAINT "FK_co_plan_cuenta_pc_cuenta_padre" FOREIGN KEY (em_id, pc_cuenta_padre)
  REFERENCES contable.co_plan_cuenta (em_id, pc_cuenta) MATCH SIMPLE
  ON UPDATE NO ACTION ON DELETE NO ACTION,
  CONSTRAINT "FK_co_plan_cuenta_em_empresa_em_id" FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id)
)
WITH (
  OIDS=FALSE
);
ALTER TABLE contable.co_plan_cuenta
    OWNER TO postgres;

COMMENT ON COLUMN contable.co_plan_cuenta.em_id
    IS 'ID y FK de la tabla empresa a la que pertenece la cuenta';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_cuenta
    IS 'ID de la tabla define cuenta contable por empresa';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_cuenta_padre
    IS 'Cuenta contable padre plan de cuentas derivada';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_nivel
    IS 'Nivel definido para la cuenta contable';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_nombre
    IS 'Nombre de la cuenta contable por defecto';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_contabiliza
    IS 'Establece si la cuenta contable genera movimiento [SI: true, NO: false]';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_naturaleza
    IS 'Naturaleza de la cuenta D: DEBITO, C: CREDITO catalogo [pa_naturaleza_cuenta]';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_moneda
    IS 'Codigo de moneda de la cuenta contable relacion con la tabla [pa_moneda]';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_cuenta_puente
    IS 'Establece si la cuenta contable es una cuenta puente [SI: true, NO: false]';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_usuario_ing
    IS 'Usuario del sistema que registra la cuenta contable';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_fecha_ing
    IS 'Fecha en la que se registro en el sistema la cuenta contable';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_usuario_act
    IS 'Usuario del sistema que actualiza la cuenta contable';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la cuenta contable';
COMMENT ON COLUMN contable.co_plan_cuenta.pc_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.co_periodo_fiscal ******/
CREATE SEQUENCE contable.co_periodo_fiscal_pf_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    MAXVALUE 32000
    CACHE 1;

ALTER SEQUENCE contable.co_periodo_fiscal_pf_id_seq
    OWNER TO postgres;

CREATE TABLE contable.co_periodo_fiscal
(
  pf_id                   smallint     NOT NULL DEFAULT nextval('contable.co_periodo_fiscal_pf_id_seq'::regclass),
  em_id                   integer      NOT NULL,
  pf_fecha_inicio         date         NOT NULL,
  pf_fecha_fin            date         NOT NULL,
  pf_tipo_periodo         varchar(5)   NOT NULL,
  pf_usuario_ing          varchar(16)  NOT NULL,
  pf_fecha_ing            timestamp without time zone NOT NULL,
  pf_usuario_act          varchar(16)  NULL,
  pf_fecha_act            timestamp without time zone NULL,
  pf_estado               char(1)      NOT NULL,
  CONSTRAINT "PK_co_periodo_fiscal_pf_id" PRIMARY KEY (pf_id),
  CONSTRAINT "FK_co_periodo_fiscal_em_empresa_em_id" FOREIGN KEY (em_id)
  REFERENCES core.em_empresa (em_id)
)
WITH (
  OIDS=FALSE
);
ALTER TABLE contable.co_periodo_fiscal
    OWNER TO postgres;

COMMENT ON COLUMN contable.co_periodo_fiscal.pf_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN contable.co_periodo_fiscal.em_id
    IS 'FK de la tabla empresa a la que pertenece la cuenta';
COMMENT ON COLUMN contable.co_periodo_fiscal.pf_fecha_inicio
    IS 'Fecha de inicio del periodo fiscal contable';
COMMENT ON COLUMN contable.co_periodo_fiscal.pf_fecha_fin
    IS 'Fecha de finalizacion del periodo fiscal contable';
COMMENT ON COLUMN contable.co_periodo_fiscal.pf_tipo_periodo
    IS 'Define tipo de perido relacionado con la tabla logica[pa_tipo_corte]';
COMMENT ON COLUMN contable.co_periodo_fiscal.pf_usuario_ing
    IS 'Usuario del sistema que registra el periodo fiscal';
COMMENT ON COLUMN contable.co_periodo_fiscal.pf_fecha_ing
    IS 'Fecha en la que se registro en el sistema el periodo fiscal';
COMMENT ON COLUMN contable.co_periodo_fiscal.pf_usuario_act
    IS 'Usuario del sistema que actualiza el periodo fiscal';
COMMENT ON COLUMN contable.co_periodo_fiscal.pf_fecha_act
    IS 'Fecha en la que se actualiza en el sistema el periodo fiscal';
COMMENT ON COLUMN contable.co_periodo_fiscal.pf_estado
    IS 'Estado relacionado con la tabla logica [pa_estado_periodo]';

/****** Object:  Tabla dbo.co_corte ******/
CREATE SEQUENCE contable.co_corte_co_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    MAXVALUE 2147483647
    CACHE 1;
ALTER SEQUENCE contable.co_corte_co_id_seq
    OWNER TO postgres;
CREATE TABLE contable.co_corte
(
  co_id                   integer      NOT NULL DEFAULT nextval('contable.co_corte_co_id_seq'::regclass),
  pf_id                   smallint     NOT NULL,
  co_fecha_inicio         date         NOT NULL,
  co_fecha_fin            date         NOT NULL,
  co_tipo_corte           varchar(5)   NOT NULL,
  co_usuario_ing          varchar(16)  NOT NULL,
  co_fecha_ing            timestamp without time zone NOT NULL,
  co_usuario_act          varchar(16)  NULL,
  co_fecha_act            timestamp without time zone NULL,
  co_estado               char(1)      NOT NULL,
  CONSTRAINT "PK_co_corte_co_id" PRIMARY KEY (co_id),
  CONSTRAINT "FK_co_corte_co_periodo_fiscal_pf_id" FOREIGN KEY (pf_id)
  REFERENCES contable.co_periodo_fiscal (pf_id)
)
WITH (
  OIDS=FALSE
);
ALTER TABLE contable.co_corte
    OWNER TO postgres;

COMMENT ON COLUMN contable.co_corte.co_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN contable.co_corte.pf_id
    IS 'FK de la tabla periodo fisccal a la que pertenece el corte';
COMMENT ON COLUMN contable.co_corte.co_fecha_inicio
    IS 'Fecha de inicio del corte';
COMMENT ON COLUMN contable.co_corte.co_fecha_fin
    IS 'Fecha de finalizacion del corte';
COMMENT ON COLUMN contable.co_corte.co_tipo_corte
    IS 'Define tipo de corte relacionado con la tabla logica[pa_tipo_corte]';
COMMENT ON COLUMN contable.co_corte.co_usuario_ing
    IS 'Usuario del sistema que registra el corte';
COMMENT ON COLUMN contable.co_corte.co_fecha_ing
    IS 'Fecha en la que se registro en el sistema el corte';
COMMENT ON COLUMN contable.co_corte.co_usuario_act
    IS 'Usuario del sistema que actualiza el corte';
COMMENT ON COLUMN contable.co_corte.co_fecha_act
    IS 'Fecha en la que se actualiza en el sistema el corte';
COMMENT ON COLUMN contable.co_corte.co_estado
    IS 'Estado relacionado con la tabla logica [pa_estado_corte]';