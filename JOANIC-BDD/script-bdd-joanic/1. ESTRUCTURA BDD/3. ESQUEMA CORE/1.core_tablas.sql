CREATE SCHEMA core
    AUTHORIZATION postgres;

/****** Object:  Tabla dbo.co_tenant  ******/
CREATE TABLE core.co_tenant
(
  te_id                   BIGSERIAL     PRIMARY KEY,
  te_nombre               varchar(100)  NOT NULL,
  te_moneda               varchar(5)    NOT NULL,    --catalogo: pa_moneda
  te_descripcion          varchar(1024) NULL,
  te_tipo_normativa       varchar(5)    NOT NULL,    --catalogo: pa_tipo_normativa
  te_tipo_cliente_erp     varchar(5)    NOT NULL,    --catalogo: pa_tipo_cliente_erp
  te_usuario_ing          varchar(16)   NOT NULL,
  te_fecha_ing            timestamp without time zone NOT NULL,
  te_usuario_act          varchar(16)   NULL,
  te_fecha_act            timestamp without time zone NULL,
  te_estado               varchar(5)    NOT NULL,    --catalogo: pa_estado_general
  UNIQUE (te_nombre)
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_co_tenant_te_nombre
    ON core.co_tenant (te_nombre);

/****** Object:  Tabla dbo.em_empresa ******/
CREATE TABLE core.co_empresa
(
  em_id                       SERIAL       PRIMARY KEY,
  te_id                       BIGINT       NOT NULL,
  em_moneda                   varchar(5)   NOT NULL,   --catalogo: pa_moneda
  em_identificacion_fiscal    varchar(13)  NOT NULL,
  em_imagen                   bytea        NULL,
  em_nombre_legal             varchar(256) NOT NULL,
  em_nombre_comercial         varchar(80)  NOT NULL,
  em_fecha_inicio_actividad   date         NOT NULL,
  em_descripcion              text         NULL,
  em_email                    varchar(100) NOT NULL,
  em_telefono                 varchar(15)  NOT NULL,
  em_direccion                varchar(256) NOT NULL,
  em_niu_representante        varchar(80)  NULL,
  em_representante_legal      varchar(80)  NULL,
  em_usuario_ing              varchar(16)  NOT NULL,
  em_fecha_ing                timestamp without time zone NOT NULL,
  em_usuario_act              varchar(16)  NULL,
  em_fecha_act                timestamp without time zone NULL,
  em_estado                   varchar(5)   NOT NULL,   --catalogo: pa_estado_general
  CONSTRAINT FK_co_empresa_co_tenant FOREIGN KEY (te_id) 
  REFERENCES core.co_tenant (te_id)
);
/****** Índices para optimizar búsquedas ******/
-- Índice por entidad
COMMENT ON COLUMN core.co_empresa.te_id
    IS 'ID clave foránea de la tabla Tenant';
COMMENT ON COLUMN core.co_empresa.em_fecha_inicio_actividad
    IS 'Fecha en la inicia actividades la empresa';
COMMENT ON COLUMN core.co_empresa.em_descripcion
    IS 'Descripción de la empresa';
COMMENT ON COLUMN core.co_empresa.em_usuario_ing
    IS 'Usuario del sistema que registra la empresa';
COMMENT ON COLUMN core.co_empresa.em_fecha_ing
    IS 'Fecha en la que se registro en el sistema la empresa';
COMMENT ON COLUMN core.co_empresa.em_usuario_act
    IS 'Usuario del sistema que actualiza la empresa';
COMMENT ON COLUMN core.co_empresa.em_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la empresa';
COMMENT ON COLUMN core.co_empresa.em_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.em_oficina ******/
CREATE TABLE core.co_oficina
(
  of_id              SERIAL       PRIMARY KEY,
  of_id_superior     integer      NULL,
  em_id              integer      NOT NULL,
  of_nombre          varchar(60)  NOT NULL,
  of_direccion       varchar(256) NULL,
  of_descripcion     text         NULL,
  of_contabiliza     boolean      NOT NULL,
  of_consolida       boolean      NOT NULL,
  of_usuario_ing     varchar(16)  NOT NULL,
  of_fecha_ing       timestamp without time zone NOT NULL,
  of_usuario_act     varchar(16)  NULL,
  of_fecha_act       timestamp without time zone NULL,
  of_estado          varchar(5)   NOT NULL,   --catalogo: pa_estado_general
  UNIQUE (em_id, of_nombre),
  CONSTRAINT FK_co_oficina_co_empresa_em_id FOREIGN KEY (em_id) 
  REFERENCES core.co_empresa (em_id),
  CONSTRAINT FK_co_oficina_of_id_superior FOREIGN KEY (of_id_superior)
    REFERENCES core.co_oficina (of_id)
  ON UPDATE NO ACTION ON DELETE CASCADE
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_co_oficina_of_nombre
    ON core.co_oficina (of_nombre);
/****** Comentarios de campos ******/
COMMENT ON COLUMN core.co_oficina.of_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN core.co_oficina.of_id_superior
    IS 'ID padre relacionado con la oficina superior en caso de ser oficina derivada';
COMMENT ON COLUMN core.co_oficina.em_id
    IS 'FK de la empresa a la que pertence la oficina';
COMMENT ON COLUMN core.co_oficina.of_nombre
    IS 'Nombre de la oficina';
COMMENT ON COLUMN core.co_oficina.of_direccion
    IS 'Direccion de la oficina';
COMMENT ON COLUMN core.co_oficina.of_contabiliza
    IS 'Oficina genera movimientos contables (SI: true o NO: false)';
COMMENT ON COLUMN core.co_oficina.of_consolida
    IS 'Oficina consolida saldos (SI: true o NO: false)';
COMMENT ON COLUMN core.co_oficina.of_usuario_ing
    IS 'Usuario del sistema que registra la oficina';
COMMENT ON COLUMN core.co_oficina.of_fecha_ing
    IS 'Fecha en la que se registro en el sistema la oficina';
COMMENT ON COLUMN core.co_oficina.of_usuario_act
    IS 'Usuario del sistema que actualiza la oficina';
COMMENT ON COLUMN core.co_oficina.of_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la oficina';
COMMENT ON COLUMN core.co_oficina.of_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.co_departamento ******/
CREATE TABLE core.co_departamento
(
  de_id                   SERIAL       PRIMARY KEY,
  de_id_superior          integer      NULL,
  em_id                   integer      NOT NULL,
  de_nombre               varchar(60)  NOT NULL,
  de_nivel                varchar(5)   NULL,
  de_contabiliza          boolean      NOT NULL,
  de_consolida            boolean      NOT NULL,
  de_usuario_ing          varchar(16)  NOT NULL,
  de_fecha_ing            timestamp without time zone NOT NULL,
  de_usuario_act          varchar(16)  NULL,
  de_fecha_act            timestamp without time zone NULL,
  de_estado               varchar(5)   NOT NULL,   --catalogo: pa_estado_general
  UNIQUE (em_id, de_nombre),
  CONSTRAINT FK_co_departamento_co_empresa_em_id FOREIGN KEY (em_id)
  REFERENCES core.co_empresa (em_id),
  CONSTRAINT FK_co_departamento_de_id_superior FOREIGN KEY (de_id_superior)
  REFERENCES core.co_departamento (de_id)
  ON UPDATE NO ACTION ON DELETE CASCADE
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_co_departamento_de_nombre
    ON core.co_departamento (de_nombre);
/****** Comentarios de campos ******/
COMMENT ON COLUMN core.co_departamento.de_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN core.co_departamento.de_id_superior
    IS 'ID padre relacionado con el departamento superior en caso de ser departamento derivado';
COMMENT ON COLUMN core.co_departamento.em_id
    IS 'FK de la empresa a la que pertence el departamento';
COMMENT ON COLUMN core.co_departamento.de_nombre
    IS 'Nombre del departamento';
COMMENT ON COLUMN core.co_departamento.de_nivel
    IS 'Nivel del departamento en la estructura jerarquica de la empresa';
COMMENT ON COLUMN core.co_departamento.de_contabiliza
    IS 'Departamento genera movimientos contables (SI: true o NO: false)';
COMMENT ON COLUMN core.co_departamento.de_consolida
    IS 'Departamento consolida saldos (SI: true o NO: false)';
COMMENT ON COLUMN core.co_departamento.de_usuario_ing
    IS 'Usuario del sistema que registra el departamento';
COMMENT ON COLUMN core.co_departamento.de_fecha_ing
    IS 'Fecha en la que se registro en el sistema el departamento';
COMMENT ON COLUMN core.co_departamento.de_usuario_act
    IS 'Usuario del sistema que actualiza el departamento';
COMMENT ON COLUMN core.co_departamento.de_fecha_act
    IS 'Fecha en la que se actualiza en el sistema el departamento';
COMMENT ON COLUMN core.co_departamento.de_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.co_persona  ******/
CREATE TABLE core.co_persona
(
  pe_id                       BIGSERIAL    PRIMARY KEY,
  pe_tipo_persona             varchar(5)   NOT NULL,   --catalogo: pa_tipo_persona
  pe_nombre                   varchar(80)  NULL,
  pe_apellido                 varchar(80)  NULL,
  pe_razon_social             varchar(160) NULL,
  pe_fecha_nacimiento         date         NULL,
  pe_genero                   varchar(5)   NOT NULL,   --catalogo: pa_genero
  pe_estado_civil             varchar(5)   NULL,       --catalogo: pa_estado_civil
  pe_tipo_identificacion      varchar(5)   NOT NULL,   --catalogo: pa_tipo_identificacion
  pe_identificacion           varchar(15)  UNIQUE,
  pe_identificacion_fiscal    varchar(15)  UNIQUE,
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
  pe_estado                   varchar(5)   NOT NULL   --catalogo: pa_estado_general
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_co_persona_pe_razon_social
    ON core.co_persona (pe_razon_social);
CREATE INDEX idx_co_persona_pe_identificacion
    ON core.co_persona (pe_identificacion);
CREATE INDEX idx_co_persona_pe_identificacion_fiscal
    ON core.co_persona (pe_identificacion_fiscal);

/****** Object:  Tabla core.co_contacto ******/
CREATE TABLE core.co_contacto (
  cc_id             BIGSERIAL    PRIMARY KEY,
  cc_tipo_contacto  varchar(5)   NOT NULL,     --catalogo: pa_tipo_contacto
  cc_valor          varchar(256) NOT NULL,
  cc_descripcion    varchar(512) NULL,
  cc_entidad        varchar(30)  NOT NULL,
  cc_entidad_id     bigint       NOT NULL,
  cc_estado         varchar(5)   NOT NULL,     --catalogo: pa_estado_general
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

/****** Object:  Tabla dbo.co_rol  ******/
CREATE TABLE core.co_rol
(
  ro_id              SMALLSERIAL  PRIMARY KEY,
  ro_nombre          varchar(60)  NOT NULL,
  ro_descripcion     varchar(256) NULL,
  ro_usuario_ing     varchar(16)  NOT NULL,
  ro_fecha_ing       timestamp without time zone NOT NULL,
  ro_usuario_act     varchar(16)  NULL,
  ro_fecha_act       timestamp without time zone NULL,
  ro_estado          varchar(5)   NOT NULL,   --catalogo: pa_estado_general
  UNIQUE (ro_nombre)
);

/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_co_rol_ro_nombre
    ON core.co_rol (ro_nombre);
COMMENT ON COLUMN core.co_rol.ro_id
    IS 'ID clave primaria de tabla';
COMMENT ON COLUMN core.co_rol.ro_nombre
    IS 'Nombre del rol';
COMMENT ON COLUMN core.co_rol.ro_descripcion
    IS 'Descripcion definicion del rol';
COMMENT ON COLUMN core.co_rol.ro_usuario_ing
    IS 'Usuario del sistema que registra el rol';
COMMENT ON COLUMN core.co_rol.ro_fecha_ing
    IS 'Fecha en la que se registro en el sistema el rol';
COMMENT ON COLUMN core.co_rol.ro_usuario_act
    IS 'Usuario del sistema que actualiza el rol';
COMMENT ON COLUMN core.co_rol.ro_fecha_act
    IS 'Fecha en la que se actualiza en el sistema el rol';
COMMENT ON COLUMN core.co_rol.ro_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Tabla dbo.co_usuario  ******/
CREATE TABLE core.co_usuario
(
  us_id                       BIGSERIAL     PRIMARY KEY,
  te_id                       BIGINT        NOT NULL,
  pe_id                       BIGINT        NOT NULL,
  us_username                 varchar(16)   NOT NULL,
  us_password                 varchar(256)  NOT NULL,
  us_email                    varchar(100)  NOT NULL,
  us_metas                    numeric(15,2) NULL,
  us_factor                   numeric(5,2)  NULL,
  us_imagen                   bytea         NULL,
  us_usuario_ing              varchar(16)   NOT NULL,
  us_fecha_ing                timestamp without time zone NOT NULL,
  us_usuario_act              varchar(16)   NULL,
  us_fecha_act                timestamp without time zone NULL,
  us_estado                   varchar(5)    NOT NULL,   --catalogo: pa_estado_general
  UNIQUE (te_id, us_username),
  UNIQUE (te_id, us_email),
  CONSTRAINT "FK_co_usuario_co_tenant_te_id"
  FOREIGN KEY (te_id) REFERENCES core.co_tenant (te_id),
  CONSTRAINT "FK_co_usuario_co_persona_pe_id"
  FOREIGN KEY (pe_id) REFERENCES core.co_persona (pe_id)
);
CREATE INDEX idx_co_usuario_te_id
    ON core.co_usuario (te_id);
CREATE INDEX idx_co_usuario_us_username
    ON core.co_usuario (us_username);
CREATE INDEX idx_co_usuario_us_email
    ON core.co_usuario (us_email);

/****** Object:  Table core.co_usuario_empresa_rol ******/
CREATE TABLE core.co_usuario_empresa_rol
(
  ue_id             BIGSERIAL   PRIMARY KEY,
  us_id             BIGINT      NOT NULL,
  em_id             INTEGER     NOT NULL,
  ro_id             smallint    NOT NULL,
  ue_usuario_ing    varchar(16) NOT NULL,
  ue_fecha_ing      timestamp without time zone NOT NULL,
  ue_usuario_act    varchar(16) NULL,
  ue_fecha_act      timestamp without time zone NULL,
  ue_estado         varchar(5)  NOT NULL,   --catalogo: pa_estado_general
  UNIQUE (us_id, em_id, ro_id)
  CONSTRAINT "FK_co_usuario_empresa_rol_co_usuario_us_id" FOREIGN KEY (us_id)
  REFERENCES core.co_usuario (us_id),
  CONSTRAINT "FK_co_usuario_empresa_rol_co_empresa_em_id" FOREIGN KEY (em_id)
  REFERENCES core.co_empresa (em_id),
  CONSTRAINT "FK_co_usuario_empresa_rol_co_rol_ro_id" FOREIGN KEY (ro_id)
  REFERENCES core.co_rol (ro_id)
);
CREATE INDEX idx_co_usuario_empresa_rol
ON core.co_usuario_empresa_rol (us_id, em_id);

COMMENT ON COLUMN core.co_usuario_empresa_rol.ue_id
    IS 'ID clave primaria de la tabla';
COMMENT ON COLUMN core.co_usuario_empresa_rol.us_id
    IS 'FK del usuario a la que pertenece la relacion';
COMMENT ON COLUMN core.co_usuario_empresa_rol.em_id
    IS 'FK de la empresa a la que pertenece la relacion';
COMMENT ON COLUMN core.co_usuario_empresa_rol.ro_id
    IS 'FK del rol a la que pertenece la relacion';
COMMENT ON COLUMN core.co_usuario_empresa_rol.ue_usuario_ing
    IS 'Usuario del sistema que registra la relacion usuario rol';
COMMENT ON COLUMN core.co_usuario_empresa_rol.ue_fecha_ing
    IS 'Fecha en la que se registro en el sistema la relacion usuario rol';
COMMENT ON COLUMN core.co_usuario_empresa_rol.ue_usuario_act
    IS 'Usuario del sistema que actualiza la relacion usuario rol';
COMMENT ON COLUMN core.co_usuario_empresa_rol.ue_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la relacion usuario rol';
COMMENT ON COLUMN core.co_usuario_empresa_rol.ue_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

/****** Object:  Table core.co_menu_rol ******/
CREATE TABLE core.co_menu_rol
(
  me_id             smallint    NOT NULL,
  ro_id             smallint    NOT NULL,
  mr_usuario_ing    varchar(16) NOT NULL,
  mr_fecha_ing      timestamp without time zone NOT NULL,
  mr_usuario_act    varchar(16) NULL,
  mr_fecha_act      timestamp without time zone NULL,
  mr_estado         varchar(5)  NOT NULL,   --catalogo: pa_estado_general
  CONSTRAINT "PK_co_menu_rol" PRIMARY KEY (me_id, ro_id),
  CONSTRAINT "FK_co_menu_rol_pa_menu_me_id" FOREIGN KEY (me_id) REFERENCES parametro.pa_menu (me_id),
  CONSTRAINT "FK_co_menu_rol_co_rol_ro_id" FOREIGN KEY (ro_id) REFERENCES core.co_rol (ro_id)
);
COMMENT ON COLUMN core.co_menu_rol.me_id
    IS 'FK del menu a la que pertenece la relacion del rol';
COMMENT ON COLUMN core.co_menu_rol.ro_id
    IS 'FK del rol a la que pertenece el menu';
COMMENT ON COLUMN core.co_menu_rol.mr_usuario_ing
    IS 'Usuario del sistema que registra la relacion menu rol';
COMMENT ON COLUMN core.co_menu_rol.mr_fecha_ing
    IS 'Fecha en la que se registro en el sistema la relacion menu rol';
COMMENT ON COLUMN core.co_menu_rol.mr_usuario_act
    IS 'Usuario del sistema que actualiza la relacion menu rol';
COMMENT ON COLUMN core.co_menu_rol.mr_fecha_act
    IS 'Fecha en la que se actualiza en el sistema la relacion menu rol';
COMMENT ON COLUMN core.co_menu_rol.mr_estado
    IS 'Estado relacionado con la tabla [pa_estado_general]';

CREATE TABLE core.co_conexion
(
  cn_id            BIGSERIAL   PRIMARY KEY,
  us_id            bigint     NOT NULL,
  cn_login         varchar(16) NOT NULL,
  cn_terminal      varchar(50) NOT NULL,
  cn_token         text        NOT NULL,
  cn_fecha_ing     timestamp without time zone NOT NULL,
  cn_fecha_sal     timestamp without time zone NULL,
  cn_revocado      boolean     NOT NULL DEFAULT FALSE,
  CONSTRAINT "FK_co_conexion_co_usuario_us_id" FOREIGN KEY (us_id) REFERENCES core.co_usuario (us_id)
);

