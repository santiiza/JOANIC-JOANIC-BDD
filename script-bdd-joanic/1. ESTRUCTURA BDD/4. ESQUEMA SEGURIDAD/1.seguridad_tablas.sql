CREATE SCHEMA seguridad
    AUTHORIZATION postgres;

/****** Object:  Tabla dbo.se_audiencia ******/
CREATE TABLE seguridad.se_audiencia
(
  au_id                  SERIAL PRIMARY KEY,
  au_codigo              varchar(100) NOT NULL UNIQUE,
  au_nombre              varchar(150) NOT NULL,
  au_descripcion         varchar(512) NULL,
  au_usuario_ing         varchar(16)  NOT NULL,
  au_fecha_ing           timestamp without time zone NOT NULL,
  au_usuario_act         varchar(16)  NULL,
  au_fecha_act           timestamp without time zone NULL,
  au_estado              varchar(5)   NOT NULL
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_se_audiencia_au_codigo
    ON seguridad.se_audiencia (au_codigo);
CREATE INDEX idx_se_audiencia_au_nombre
    ON seguridad.se_audiencia (au_nombre);

/****** Object:  Tabla dbo.se_servicio ******/
CREATE TABLE seguridad.se_servicio
(
  se_id                  SERIAL PRIMARY KEY,
  se_codigo              varchar(100) NOT NULL UNIQUE,
  se_nombre              varchar(150) NOT NULL,
  se_estado              varchar(5)   NOT NULL
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_se_servicio_se_codigo
    ON seguridad.se_servicio (se_codigo);
CREATE INDEX idx_se_servicio_se_nombre
    ON seguridad.se_servicio (se_nombre);


/****** Object:  Table seguridad.se_servicio_audiencia ******/
CREATE TABLE seguridad.se_servicio_audiencia
(
  se_id                  integer      NOT NULL,
  au_id                  integer      NOT NULL,
  sa_usuario_ing         varchar(16)  NOT NULL,
  sa_fecha_ing           timestamp without time zone NOT NULL,
  sa_usuario_act         varchar(16)  NULL,
  sa_fecha_act           timestamp without time zone NULL,
  sa_estado              varchar(5)   NOT NULL,
  CONSTRAINT "PK_se_servicio_audiencia" PRIMARY KEY (se_id, au_id),
  CONSTRAINT "FK_se_servicio_audiencia_se_servicio_se_id" FOREIGN KEY (se_id)
  REFERENCES seguridad.se_servicio (se_id),
  CONSTRAINT "FK_se_servicio_audiencia_se_audiencia_au_id" FOREIGN KEY (au_id)
  REFERENCES seguridad.se_audiencia (au_id)
);

/****** Object:  Table seguridad.se_cliente_audiencia ******/
CREATE TABLE seguridad.se_oauth_cliente
(
  oc_id                  SERIAL       PRIMARY KEY,
  oc_codigo              varchar(100) NOT NULL,
  oc_descripcion         varchar(150) NOT NULL,
  oc_usuario_ing         varchar(16)  NOT NULL,
  oc_fecha_ing           timestamp without time zone NOT NULL,
  oc_usuario_act         varchar(16)  NULL,
  oc_fecha_act           timestamp without time zone NULL,
  oc_estado              varchar(5)   NOT NULL
);
/****** Índices para optimizar búsquedas ******/
CREATE INDEX idx_se_oauth_cliente_oc_codigo
    ON seguridad.se_oauth_cliente (oc_codigo);

/****** Object:  Table seguridad.se_cliente_audiencia ******/
CREATE TABLE seguridad.se_cliente_audiencia
(
  oc_id                  integer      NOT NULL,
  au_id                  integer      NOT NULL,
  ca_usuario_ing         varchar(16)  NOT NULL,
  ca_fecha_ing           timestamp without time zone NOT NULL,
  ca_usuario_act         varchar(16)  NULL,
  ca_fecha_act           timestamp without time zone NULL,
  ca_estado              varchar(5)   NOT NULL,
  CONSTRAINT "PK_se_cliente_audiencia" PRIMARY KEY (oc_id, au_id),
  CONSTRAINT "FK_se_cliente_audiencia_se_oauth_cliente_oc_id" FOREIGN KEY (oc_id) REFERENCES seguridad.se_oauth_cliente (oc_id),
  CONSTRAINT "FK_se_cliente_audiencia_se_audiencia_au_id" FOREIGN KEY (au_id) REFERENCES seguridad.se_audiencia (au_id)
);
