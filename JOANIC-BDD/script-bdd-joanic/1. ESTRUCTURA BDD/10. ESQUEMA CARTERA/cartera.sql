CREATE SCHEMA cartera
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











ca_dividendo

Nombre	Descripción	Tipo Dato	Obl
di_operacion	Número de operación.	int	SI
di_dividendo	Número de dividendo.	smallint	SI
di_fecha_ini	Fecha de inicio del dividendo	datetime	SI
di_fecha_ven	Fecha de vencimiento del dividendo	datetime	SI
di_de_capital	Se paga capital en este dividendo S: Si,  N: No	char(1)	SI
di_de_interes	Se paga interés en este dividendo S: Si,  N: No	char(1)	SI
di_gracia	Días totales concedidos de gracia para la mora	smallint	SI
di_gracia_disp	Días restantes (a la fecha de proceso) antes de cobrar mora	smallint	SI
di_estado	Estado del dividendo  0:NO VIGENTE, 1:VIGENTE, 2:VENCIDO, 3:CANCELADO	tinyint	SI



Entidad ca_operacion
Tarjeta ca_operacion
Nombre	ca_operacion
Descripción	Tabla que registra la información de la operación realizada.

Lista de Atributos de  ca_operacion

op_operacion	Secuencial único. Este campo es utilizado para identificar a la préstamo en todas las tablas de cartera	int	SI
op_banco	Número de identificación que le da el banco al préstamo	char(24)	SI
op_anterior	Número de operación anterior en caso de renovación	char(24)	NO
op_migrada	Número de operación del sistema anterior	char(24)	NO
op_tramite	Número identificador del trámite hecho en crédito (este número estará en nulo si el préstamo fuese ingresado directamente desde cartera)	int	NO
op_cliente	Código del deudor principal (COBIS MIS)	int	NO
op_nombre	Descripción o nombre del deudor principal	varchar(64)	NO
op_sector	Sector de mercado	char(10)	SI
op_toperacion	Tipo de operación	char(10)	SI
op_oficina	Código de la oficina	smallint	SI
op_moneda	Código de la moneda	tinyint	SI
op_comentario	Comentario de la opereación	varchar(255)	NO
op_oficial	Código del oficial	smallint	SI
op_fecha_ini	Fecha de inicio.	datetime	SI
op_fecha_fin	Fecha de finalización.	datetime	SI
op_fecha_ult_proceso	Fecha del último proceso batch.	datetime	SI
op_fecha_liq	Fecha de liquidación.	datetime	NO
op_fecha_reajuste	Fecha de reajuste.	datetime	NO
op_monto	Monto de la operación.	money	SI
op_monto_aprobado	Monto aprobado.	money	SI
op_destino	Déstino del crédito.	char(10)	SI
op_lin_credito	Número de la línea de crédito asociada a esta operación.	char(24)	NO
op_ciudad	Código de la ciudad.	int	SI
op_estado	Estado de la operación.	tinyint	SI
op_periodo_reajuste	Período de reajuste.	smallint	NO
op_reajuste_especial	Indica si la operación tiene un reajuste especial.	char(1)	NO
op_tipo	Tipo de cartera.	char(1)	SI
op_forma_pago	Forma de pago	char(10)	NO
op_cuenta	Código de la cuenta.	char(24)	NO
op_dias_anio	Número de dias del anio	smallint	SI
op_tipo_amortizacion	Tipo de amortización	varchar(10)	SI
op_cuota_completa	Indica si los pagos son de cuota completa.	char(1)	SI
op_tipo_cobro	Tipo de cobro	char(1)	SI
op_tipo_reduccion	Tipo de reducción	char(1)	SI
op_aceptar_anticipos	Indica si puede o no aceptar anticipos.	char(1)	SI
op_precancelacion	Inddica si puede o no aceptar precancelaciones.	char(1)	SI
op_tipo_aplicacion	Tipo de aplicación	char(1)	SI
op_tplazo	Tipo de plazo.	char(10)	NO
op_plazo	Plazo del crédito	smallint	NO
op_tdividendo	Tipo de dividendo.	char(10)	NO
op_periodo_cap	Período de Capital.	smallint	NO
op_periodo_int	Período de Interés.	smallint	NO
op_dist_gracia		char(1)	NO
op_gracia_cap		smallint	NO
op_gracia_int		smallint	NO
op_dia_fijo		tinyint	NO
op_cuota	Valor de la cuota	money	NO
op_evitar_feriados	Indica si evita o no feriados para efecto de cálculo.	char(1)	NO
op_num_renovacion	Número de renovación	tinyint	NO
op_renovacion	Indica si la operación puede ser renovada.	char(1)	NO
op_mes_gracia		tinyint	SI
op_reajustable	Indica si la operación puede ser reajustada.	char(1)	SI
op_dias_clausula		int	SI
op_divcap_original		smallint	NO
op_clausula_aplicada		char(1)	NO
op_traslado_ingresos		char(1)	NO
op_periodo_crecimiento		smallint	NO
op_tasa_crecimiento		float(8)	NO
op_direccion		tinyint	NO
op_opcion_cap		char(1)	NO
op_tasa_cap		float(8)	NO
op_dividendo_cap		smallint	NO
op_clase		char(10)	SI
op_origen_fondos		char(10)	NO
op_calificacion		char(1)	NO
op_estado_cobranza		char(10)	NO
op_número_reest		int	SI
op_edad		int	NO
op_tipo_crecimiento		char(1)	NO
op_base_calculo		char(1)	NO
op_prd_cobis		tinyint	NO
op_ref_exterior		char(24)	NO
op_sujeta_nego		char(1)	NO
op_dia_habil		char(1)	NO
op_recalcular_plazo		char(1)	NO
op_usar_tequivalente		char(1)	NO
op_fondos_propios		char(1)	SI
op_nro_red		varchar(24)	NO
op_tipo_redondeo		tinyint	NO
op_sal_pro_pon		money	NO
op_tipo_empresa		char(10)	NO
op_validacion		char(10)	NO
op_fecha_pri_cuot		datetime	NO
op_gar_admisible		char(1)	NO
op_causacion		char(1)	NO
op_convierte_tasa		char(1)	NO
op_grupo_fact		int	NO
op_tramite_ficticio		int	NO
op_tipo_linea		char(10)	NO
op_subtipo_linea		char(10)	NO
op_bvirtual		char(1)	NO
op_extracto		char(1)	NO
op_num_deuda_ext		char(24)	NO
op_fecha_embarque		datetime	NO
op_fecha_dex		datetime	NO
op_reestructuracion		char(1)	NO
op_tipo_cambio		char(1)	NO
op_naturaleza		char(1)	NO
op_pago_caja		char(1)	NO
op_nace_vencida		char(1)	NO
op_num_comex		char(24)	NO
op_paga_mora_cuota		char(1)	NO
op_timbre_financiado		char(1)	NO
op_monto_timbre		money	NO
op_margen_redescuento		float(8)	NO
op_gradiente		float(8)	NO
op_tipo_extracto		char(10)	NO
op_calificacion_ant		char(1)	NO
op_fecha_reest		datetime	NO


Entidad ca_amortizacion



Lista de Atributos de  ca_amortizacion
Nombre	Descripción	Tipo Dato	Obl
am_operacion	Número de operación de CARTERA	int	SI
am_dividendo	Número de dividendo	smallint	SI
am_concepto	Rubro	char(10)	SI
am_estado	Estado en el que se encuentra el rubro.	tinyint	SI
am_periodo	Periodo contable en que se generó el valor del rubro 
0: Actual,  
1: Anterior	tinyint	SI
am_cuota	Valor de la cuota total del rubro en este dividendo	money	SI
am_gracia	Monto de gracia	money	SI
am_pagado	Monto pagado del rubro	money	SI
am_acumulado	Valor acumulado del rubro	money	SI
am_exponencial	Almacena el ahorro por pago en valor presente	money	SI
am_secuencia	Secuencial generado por cada cambio de estado o de período contable de un rubro dentro del mismo dividendo. Genera orden en la aplicación del pago	tinyint	SI
am_liquida_mn		money	NO
am_correccion_mn		money	NO
am_correccion_sus_mn		money	NO
am_correc_pag_sus_mn		money	NO
