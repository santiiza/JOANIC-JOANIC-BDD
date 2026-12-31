CREATE SCHEMA cartera
    AUTHORIZATION postgres;

/****** Object:  Tabla cartera.ca_prestamo ******/
CREATE SEQUENCE cartera.ca_prestamo_pr_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;

ALTER SEQUENCE cartera.ca_prestamo_pr_id_seq
    OWNER TO postgres;

CREATE TABLE cartera.ca_prestamo
(
  pr_id                  bigint        NOT NULL DEFAULT nextval('cartera.ca_prestamo_pr_id_seq'::regclass),
  pr_codigo              varchar(24)   NOT NULL,
  pr_codigo_padre        varchar(24)   NULL,
  pr_codigo_migrado      varchar(24)   NULL,
  pr_solicitud           bigint        NULL,
  cl_id                  integer       NOT NULL,
  pr_nombre              varchar(80)   NULL,
  pr_sector              varchar(5)    NOT NULL,  --CATALOGO
  pr_tipo_prestamo       varchar(5)    NOT NULL,
  of_id                  integer       NOT NULL,
  pr_moneda              varchar(5)    NOT NULL,  --CATALOGO
  ej_id                  integer       NOT NULL,
  pr_fecha_ini           date          NOT NULL,
  pr_fecha_fin           date          NOT NULL,
  pr_fecha_ult_proceso   timestamp without time zone NOT NULL,
  pr_fecha_liquidacion   date          NULL,
  pr_fecha_desembolso    date          NULL,
  pr_fecha_reajuste      date          NULL,
  pr_monto               decimal(15,2) NOT NULL,
  pr_monto_aprobado      decimal(15,2) NOT NULL,
  pr_destino             varchar(5)    NOT NULL,  --CATALOGO
  li_id                  integer       NULL,
  pr_periodo_reajuste    smallint      NULL,
  pr_reajuste_especial   char(1)       NULL,
  pr_tipo                varchar(5)    NOT NULL,  --CATALOGO
  pr_forma_pago	         varchar(5)    NULL,      --CATALOGO
  pr_cuenta              varchar(24)   NULL,
  pr_dias_anio           smallint      NOT NULL,
  pr_tipo_amortizacion   varchar(5)    NOT NULL,  --CATALOGO
  pr_tipo_reduccion      char(1)       NOT NULL,  --CATALOGO (S/N)
  pr_acepta_anticipo     char(1)       NOT NULL,  --CATALOGO (S/N)
  pr_precancelacion      char(1)       NOT NULL,  --CATALOGO (S/N)
  pr_tipo_plazo          varchar(5)    NOT NULL,  --CATALOGO (MENSUAL, TRIMESTRAL, SEMESTRAL, ANUAL)
  pr_plazo               smallint      NULL,
  pr_tipo_dividendo      varchar(5)    NOT NULL,  --CATALOGO
  pr_dist_gracia         char(1)       NOT NULL,  --CATALOGO (S/N)
  pr_gracia_cap          smallint      NULL,
  pr_gracia_int          smallint      NULL,
  pr_dia_fijo            smallint      NULL,
  pr_evita_feriado       char(1)       NOT NULL,  --CATALOGO (S/N)
  pr_mes_gracia          smallint      NULL,
  pr_reajustable         char(1)       NOT NULL,  --CATALOGO (S/N)
  pr_estado              char(1)       NOT NULL,  --CATALOGO
  pr_tasa_cap            numeric(8,4)  NULL,
  pr_dividendo_cap       smallint      NULL,
  pr_origen_fondos       varchar(5)    NULL,  --CATALOGO (PROPIOS, TERCEROS, ETC)
  pr_calificacion        char(1)       NULL,  --CATALOGO (A, B, C, D, E)
  pr_calificacion_ant    char(1)       NULL,  --CATALOGO (A, B, C, D, E)
  pr_base_calculo        varchar(5)    NULL,  --CATALOGO (COMERCIAL, REAL)
  pr_dia_habil           char(1)       NULL,  --CATALOGO (S/N)
  pr_reestructuracion    char(1)       NULL,  --CATALOGO (S/N)
  pr_paga_mora_cuota     char(1)       NULL,  --CATALOGO (S/N)
  pr_fecha_reest         date          NULL,
  CONSTRAINT "PK_ca_prestamo_pr_id" PRIMARY KEY (pr_id),
  ON UPDATE NO ACTION ON DELETE NO ACTION,
  UNIQUE (pr_codigo)
);

/****** Object:  Tabla cartera.ca_prestamo ******/
CREATE SEQUENCE cartera.ca_dividendo_di_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;

ALTER SEQUENCE cartera.ca_dividendo_di_id_seq
    OWNER TO postgres;

CREATE TABLE cartera.ca_dividendo
(
  pr_id                  bigint        NOT NULL,
  di_id                  smallint      NOT NULL,
  di_fecha_ini           date          NOT NULL,
  di_fecha_ven           date          NOT NULL,
  di_de_capital          boolean       NOT NULL,
  di_de_interes          boolean       NOT NULL,
  di_gracia              smallint      NOT NULL,
  di_gracia_disp         smallint      NOT NULL,
  di_dias_cuota          integer       NULL,
  di_estado              smallint      NOT NULL,
  CONSTRAINT "PK_ca_dividendo_di_id" PRIMARY KEY (di_id),
  ON UPDATE NO ACTION ON DELETE NO ACTION,
  UNIQUE (pr_id, di_id)
);

/****** Object:  Tabla cartera.ca_prestamo ******/
CREATE SEQUENCE cartera.ca_amortizacion_am_id_seq
    INCREMENT 1
    START 1
    MINVALUE 1
    CACHE 1;

ALTER SEQUENCE cartera.ca_amortizacion_am_id_seq
    OWNER TO postgres;

CREATE TABLE cartera.ca_amortizacion
(
  pr_id                  bigint        NOT NULL,
  di_id                  smallint      NOT NULL,
  am_concepto            varchar(5)    NOT NULL,
  am_periodo             smallint      NOT NULL,
  am_cuota               numeric(12,2) NOT NULL,
  am_gracia              numeric(12,2) NOT NULL,
  am_pagado              numeric(12,2) NOT NULL,
  am_acumulado           numeric(12,2) NOT NULL,
  am_exponencial         numeric(12,2) NOT NULL,
  am_secuencia           smallint      NOT NULL,
  am_estado              smallint      NOT NULL
);



Entidad ca_abono
Tarjeta ca_abono
Nombre	ca_abono
Descripción	Tabla donde se registra un pago ingresado.

Lista de Atributos de  ca_abono
Nombre	Descripción	Tipo Dato	Obl


ab_secuencial_ing	Secuencial de ingreso de abono	int	SI
ab_secuencial_rpa	Secuencial de registro de pago	int	SI
ab_secuencial_pag	Secuencial de aplicación del pago	int	SI
ab_operacion	Número de operación de CARTERA	int	SI
ab_fecha_ing	Fecha de ingreso del abono	datetime	SI
ab_fecha_pag	Fecha de aplicación del abono	datetime	SI
ab_cuota_completa	Si el pago es por la cuota completa o no	char(1)	SI
ab_aceptar_anticipos	Si se aceptan pagos adicionales	char(1)	SI
ab_tipo_reduccion	Si existe un pago extraordinario, cómo se modifica la tabla: N: No se modifica.C: Reducción de Cuota.T: Reducción de Tiempo	char(1)	SI
ab_tipo_cobro	Forma en que se cobran los intereses: A: Acumulado,  P: Proyectado,  E: Exponencial o Valor Presente	char(1)	SI
ab_dias_retencion_ini	Número de días de retención de la forma de pago	int	SI
ab_dias_retencion	Número de días de retención faltantes para liberar el pago.	int	SI
ab_estado	Estado del pago: ING: Ingresado, NA: No aplicado, A: Aplicado, RV: Reversado	char(3)	SI
ab_usuario	Login del usuario que efectúa el pago	varchar(14)	SI
ab_oficina	Oficina en la cual se generó el pago	smallint	SI
ab_terminal	Terminal desde el cual se genera el pago	varchar(64)	SI
ab_tipo	Clasificación de los pagos: PAG: Pago Normal, CAN: Cancelación, PRE:Pre_Cancelación	char(3)	SI
ab_tipo_aplicacion	Forma en que se aplica el abono  D: Por dividendos,  C: Por conceptos	char(1)	SI
ab_nro_recibo	Número de recibo correspondiente al pago	int	SI
ab_tasa_prepago	Tasa para prepago	float(8)	NO
ab_dividendo	Dividendo al cual se paga para op. de descuento de documentos	smallint	NO
ab_3xmil		money	NO
ab_jornada		char(1)	NO

Entidad ca_abono_det
Tarjeta ca_abono_det
Nombre	ca_abono_det
Descripción	Tabla donde se registra todos los datos de un pago.

Lista de Atributos de  ca_abono_det
Nombre	Descripción	Tipo Dato	Obl
abd_secuencial_ing	Secuencial de ingreso del abono	int	SI
abd_operacion	Número de operación de CARTERA	int	SI
abd_tipo	Tipo del detalle  PAG:Pago, 
SOB:Sobrante, CON:Condonación	char(3)	SI
abd_concepto	Rubro o forma de pago	char(10)	SI
abd_cuenta	Número de referencia del producto ej. Número de Cuenta Corriente	char(24)	SI
abd_beneficiario	Nombre de la persona dueña de la cuenta corriente, o de ahorro. Cualquier descripción	char(50)	SI
abd_moneda	Moneda del pago	tinyint	SI
abd_monto_mpg	Monto del pago en la moneda del pago	money	SI
abd_monto_mop	Monto del pago en la moneda del préstamo	money	SI
abd_monto_mn	Monto del pago en moneda nacional	money	SI
abd_cotizacion_mpg	Cotización de la moneda del pago	money	SI
abd_cotizacion_mop	Cotización de la moneda del préstamo	money	SI
abd_tcotizacion_mpg	Tipo de contización usada para la moneda del pago:
C: Compra, 
V:Venta,
N: Normal	char(1)	SI
abd_tcotizacion_mop	Tipo de contización usada para la moneda del préstamo 
C: Compra, 
V: Venta,
N: Normal	char(1)	SI

Entidad ca_abono_det_tmp
Tarjeta ca_abono_det_tmp
Nombre	ca_abono_det_tmp
Descripción	

Lista de Atributos de  ca_abono_det_tmp
Nombre	Descripción	Tipo Dato	Obl
abdt_user	Login del usuario 	varchar(14)	SI
abdt_sesn	Secuencial de conexión	int	SI
abdt_secuencial_ing	Secuencial de ingreso del abono	int	NO
abdt_operacion	Número de operación de CARTERA	int	NO
abdt_tipo	Tipo del detalle  
PAG: Pago, 
SOB: Sobrante, 
CON: Condonación	char(3)	SI
abdt_concepto	Rubro o forma de pago	char(10)	SI
abdt_cuenta	Número de referencia del producto 
ej. Número de Cuenta Corriente	char(24)	SI
abdt_beneficiario	Nombre de la persona dueña de la cuenta corriente, o de ahorro. Cualquier descripción	char(50)	NO
abdt_moneda	Moneda del pago	tinyint	SI
abdt_monto_mpg	Monto del pago en la moneda del pago	money	SI
abdt_monto_mop	Monto del pago en la moneda del préstamo	money	SI
abdt_monto_mn	Monto del pago en moneda nacional	money	SI
abdt_cotizacion_mpg	Cotización de la moneda del pago	money	SI
abdt_cotizacion_mop	Cotización de la moneda del préstamo.	money	SI
abdt_tcotizacion_mpg	Tipo de contización usada para la moneda del pago 
C: Compra, 
V: Venta ,
N: Normal	char(1)	SI
abdt_tcotizacion_mop	Tipo de cotización usada para la moneda del préstamo 
C:Compra, 
V:Venta,
N: Normal	char(1)	SI

Entidad ca_abono_prioridad
Tarjeta ca_abono_prioridad
Nombre	ca_abono_prioridad
Descripción	

Lista de Atributos de  ca_abono_prioridad
Nombre	Descripción	Tipo Dato	Obl
ap_secuencial_ing	Secuencial de ingreso del abono	int	SI
ap_operacion	Número de operación de CARTERA	int	SI
ap_concepto	Rubro	char(10)	SI
ap_prioridad	Tipo de Prioridad	int	SI



Entidad ca_concepto
Tarjeta ca_concepto
Nombre	ca_concepto
Descripción	Tabla que almacena los rubros.

Lista de Atributos de  ca_concepto
Nombre	Descripción	Tipo Dato	Obl
co_concepto	Siglas del rubro ej: 
CAP: Capital,  
INT: Interés, 
IMO: Interés de mora	char(10)	SI
co_descripcion	Nombre del rubro ej: 
Capital, Interés, Interés de Mora	varchar(64)	SI
co_codigo	Código identificador del rubro	tinyint	SI
co_categoria		char(10)	SI

