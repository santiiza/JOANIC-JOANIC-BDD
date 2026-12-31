-- Initial data for a fresh installation. The seguridad tables must exist and be empty.
BEGIN;

INSERT INTO seguridad.se_audiencia
    (au_codigo, au_nombre, au_descripcion, au_usuario_ing, au_fecha_ing, au_estado)
VALUES
    ('joanic-api',            'API general',           'Audiencia del gateway de la plataforma', 'admuser', current_timestamp, 'V'),
    ('jn-security-api',       'API de seguridad',      'Autenticación y sesión',                 'admuser', current_timestamp, 'V'),
    ('jn-administration-api', 'API de administración', 'Administración del sistema',             'admuser', current_timestamp, 'V'),
    ('jn-catalog-api',        'API de catálogos',      'Catálogos del sistema',                  'admuser', current_timestamp, 'V'),
    ('jn-menu-api',           'API de menús',          'Menús por rol, empresa y usuario',       'admuser', current_timestamp, 'V'),
    ('jn-inventory-api',      'API de inventarios',    'Control de inventarios',                 'admuser', current_timestamp, 'V'),
    ('jn-invoice-api',        'API de facturación',    'Facturación',                            'admuser', current_timestamp, 'V');

INSERT INTO seguridad.se_servicio (se_codigo, se_nombre, se_estado)
VALUES
    ('cjn-api-core-gateway',         'Microservicio de punto de entrada de la plataforma', 'V'),
    ('cjn-mws-core-auth',            'Microservicio de autenticación del sistema',         'V'),
    ('cjn-mws-company-management',   'Microservicio de administración del sistema',        'V'),
    ('cjn-mws-core-catalog',         'Microservicio de catálogos del sistema',             'V'),
    ('cjn-mws-core-menu-management', 'Microservicio de gestión de menús',                  'V'),
    ('cjn-mws-inventory',            'Microservicio de control de inventarios',            'V'),
    ('cjn-mws-invoice',              'Microservicio de facturación',                       'V');

-- Each service accepts exactly one audience
INSERT INTO seguridad.se_servicio_audiencia (se_id, au_id, sa_usuario_ing, sa_fecha_ing, sa_estado)
SELECT s.se_id, a.au_id, 'admuser', current_timestamp, 'V'
FROM (VALUES
    ('cjn-api-core-gateway',         'joanic-api'),
    ('cjn-mws-core-auth',            'jn-security-api'),
    ('cjn-mws-company-management',   'jn-administration-api'),
    ('cjn-mws-core-catalog',         'jn-catalog-api'),
    ('cjn-mws-core-menu-management', 'jn-menu-api'),
    ('cjn-mws-inventory',            'jn-inventory-api'),
    ('cjn-mws-invoice',              'jn-invoice-api')
) AS v(servicio, audiencia)
JOIN seguridad.se_servicio s ON s.se_codigo = v.servicio
JOIN seguridad.se_audiencia a ON a.au_codigo = v.audiencia;

-- Only the shell is a client: microfrontends run inside it and share its session
INSERT INTO seguridad.se_oauth_cliente (oc_codigo, oc_descripcion, oc_usuario_ing, oc_fecha_ing, oc_estado)
VALUES ('app-shell-joanic-angular', 'Aplicación frontend shell JOANIC', 'admuser', current_timestamp, 'V');

INSERT INTO seguridad.se_cliente_audiencia (oc_id, au_id, ca_usuario_ing, ca_fecha_ing, ca_estado)
SELECT c.oc_id, a.au_id, 'admuser', current_timestamp, 'V'
FROM seguridad.se_oauth_cliente c
CROSS JOIN seguridad.se_audiencia a
WHERE c.oc_codigo = 'app-shell-joanic-angular';

COMMIT;

-- Verification
SELECT s.se_codigo, a.au_codigo
FROM seguridad.se_servicio s
JOIN seguridad.se_servicio_audiencia sa ON sa.se_id = s.se_id AND sa.sa_estado = 'V'
JOIN seguridad.se_audiencia a ON a.au_id = sa.au_id
ORDER BY s.se_codigo;
