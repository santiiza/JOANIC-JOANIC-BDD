SELECT a.au_codigo
  FROM seguridad.se_cliente_audiencia ca
 INNER JOIN seguridad.se_oauth_cliente oc ON oc.oc_id = ca.oc_id
 INNER JOIN seguridad.se_audiencia a ON a.au_id = ca.au_id
 WHERE oc.oc_codigo = 'app-shell-joanic-angular'
   AND oc.oc_estado = 'V'
   AND a.au_estado = 'V';

SELECT a.au_codigo
  FROM seguridad.se_servicio_audiencia sa
 INNER JOIN seguridad.se_servicio s ON s.se_id = sa.se_id
 INNER JOIN seguridad.se_audiencia a ON a.au_id = sa.au_id
 WHERE s.se_codigo = 'cjn-mws-core-auth'
   AND s.se_estado = 'V'
   AND a.au_estado = 'V';

SELECT s.se_codigo AS servicio,
       a.au_codigo AS audiencia,
       s.se_estado AS estado_servicio,
       a.au_estado AS estado_audiencia
  FROM seguridad.se_servicio_audiencia sa
 INNER JOIN seguridad.se_servicio s ON s.se_id = sa.se_id
 INNER JOIN seguridad.se_audiencia a ON a.au_id = sa.au_id
 ORDER BY s.se_codigo, a.au_codigo;

SELECT c.oc_codigo,
       a.au_codigo AS audience,
       c.oc_estado AS client_enabled,
       a.au_estado AS audience_enabled
  FROM seguridad.se_cliente_audiencia ca
 INNER JOIN seguridad.se_oauth_cliente c ON c.oc_id = ca.oc_id
 INNER JOIN seguridad.se_audiencia a ON a.au_id = ca.au_id
 ORDER BY c.oc_id, a.au_codigo;
