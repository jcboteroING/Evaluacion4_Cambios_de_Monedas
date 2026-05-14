-- =========================================================
-- EXAMEN PROGRAMACIÓN DECLARATIVA - POSTGRESQL
-- BASE DE DATOS: MONEDAS
-- ESTUDIANTE: JUAN CAMILO BOTERO OSPINA. CURSO: TÉCN. PROGR
--
-- OBJETIVO:
-- 1. Agregar monedas si no existen
-- 2. Alimentar cambios diarios de los últimos 2 meses
-- 3. Validar cambios:
--      • si existe -> actualizar
--      • si no existe -> insertar
-- =========================================================


-- =========================================================
-- 0. SINCRONIZAR SECUENCIAS SERIAL
-- =========================================================

SELECT setval(
    pg_get_serial_sequence('moneda', 'id'),
    COALESCE((SELECT MAX(id) FROM moneda), 1),
    true
);

SELECT setval(
    pg_get_serial_sequence('cambiomoneda', 'id'),
    COALESCE((SELECT MAX(id) FROM cambiomoneda), 1),
    true
);

SELECT setval(
    pg_get_serial_sequence('pais', 'id'),
    COALESCE((SELECT MAX(id) FROM pais), 1),
    true
);


-- =========================================================
-- 1. ASEGURAR RESTRICCIONES ÚNICAS
-- NECESARIAS PARA ON CONFLICT
-- =========================================================

ALTER TABLE Moneda
    DROP CONSTRAINT IF EXISTS uqMoneda;

ALTER TABLE Moneda
    ADD CONSTRAINT uqMoneda UNIQUE (Moneda);


ALTER TABLE Pais
    DROP CONSTRAINT IF EXISTS uqPais;

ALTER TABLE Pais
    ADD CONSTRAINT uqPais UNIQUE (Pais);


ALTER TABLE CambioMoneda
    DROP CONSTRAINT IF EXISTS uqCambioMoneda;

ALTER TABLE CambioMoneda
    ADD CONSTRAINT uqCambioMoneda UNIQUE (IdMoneda, Fecha);


-- =========================================================
-- 2. INSERTAR / ACTUALIZAR MONEDAS
-- =========================================================

INSERT INTO Moneda
(
    Moneda,
    Sigla,
    Simbolo,
    Emisor
)
VALUES
    ('Yen Japonés', 'JPY', '¥', 'Banco de Japón'),
    ('Libra Esterlina', 'GBP', '£', 'Banco de Inglaterra'),
    ('Euro', 'EUR', '€', 'Banco Central Europeo'),
    ('Peso Colombiano', 'COP', '$', 'Banco de la República')

ON CONFLICT ON CONSTRAINT uqMoneda

DO UPDATE SET
    Sigla = EXCLUDED.Sigla,
    Simbolo = EXCLUDED.Simbolo,
    Emisor = EXCLUDED.Emisor;


-- =========================================================
-- 3. INSERTAR / ACTUALIZAR PAÍSES
-- =========================================================

INSERT INTO Pais
(
    Pais,
    CodigoAlfa2,
    CodigoAlfa3,
    IdMoneda
)

SELECT
    datos.pais,
    datos.codigoalfa2,
    datos.codigoalfa3,
    M.Id

FROM
(
    VALUES
        ('Japón', 'JP', 'JPN', 'JPY'),
        ('Reino Unido', 'GB', 'GBR', 'GBP'),
        ('Alemania', 'DE', 'DEU', 'EUR'),
        ('Colombia', 'CO', 'COL', 'COP')

) AS datos(pais, codigoalfa2, codigoalfa3, sigla)

INNER JOIN Moneda M
    ON M.Sigla = datos.sigla

ON CONFLICT ON CONSTRAINT uqPais

DO UPDATE SET
    CodigoAlfa2 = EXCLUDED.CodigoAlfa2,
    CodigoAlfa3 = EXCLUDED.CodigoAlfa3,
    IdMoneda = EXCLUDED.IdMoneda;


-- =========================================================
-- 4. INSERTAR / ACTUALIZAR CAMBIOS MONETARIOS
-- =========================================================

INSERT INTO CambioMoneda
(
    IdMoneda,
    Fecha,
    Cambio
)

SELECT
    M.Id,
    datos.fecha::DATE,
    datos.cambio

FROM
(
    VALUES

    -- =====================================================
    -- YEN JAPONÉS
    -- =====================================================

    ('JPY','2026-04-25',150.70),
    ('JPY','2026-04-26',151.02),
    ('JPY','2026-04-27',150.85),
    ('JPY','2026-04-28',151.15),
    ('JPY','2026-04-29',150.58),
    ('JPY','2026-04-30',150.92),

    -- =====================================================
    -- LIBRA ESTERLINA
    -- =====================================================

    ('GBP','2026-04-25',0.7824),
    ('GBP','2026-04-26',0.7837),
    ('GBP','2026-04-27',0.7859),
    ('GBP','2026-04-28',0.7842),
    ('GBP','2026-04-29',0.7865),
    ('GBP','2026-04-30',0.7851),

    -- =====================================================
    -- EURO
    -- =====================================================

    ('EUR','2026-04-25',0.9184),
    ('EUR','2026-04-26',0.9207),
    ('EUR','2026-04-27',0.9242),
    ('EUR','2026-04-28',0.9213),
    ('EUR','2026-04-29',0.9255),
    ('EUR','2026-04-30',0.9228),

    -- =====================================================
    -- PESO COLOMBIANO
    -- =====================================================

    ('COP','2026-04-25',3969.84),
    ('COP','2026-04-26',3954.15),
    ('COP','2026-04-27',3943.59),
    ('COP','2026-04-28',3932.72),
    ('COP','2026-04-29',3945.85),
    ('COP','2026-04-30',3953.08)

) AS datos(sigla, fecha, cambio)

INNER JOIN Moneda M
    ON M.Sigla = datos.sigla

ON CONFLICT ON CONSTRAINT uqCambioMoneda

DO UPDATE SET
    Cambio = EXCLUDED.Cambio;


-- =========================================================
-- 5. CONSULTAR MONEDAS
-- =========================================================

SELECT
    Id,
    Moneda,
    Sigla,
    Simbolo,
    Emisor
FROM Moneda
ORDER BY Moneda;


-- =========================================================
-- 6. CONSULTAR PAÍSES Y MONEDAS
-- =========================================================

SELECT
    P.Id,
    P.Pais,
    P.CodigoAlfa2,
    P.CodigoAlfa3,
    M.Moneda,
    M.Sigla,
    M.Simbolo

FROM Pais P

INNER JOIN Moneda M
    ON P.IdMoneda = M.Id

ORDER BY P.Pais;


-- =========================================================
-- 7. CONSULTAR CAMBIOS MONETARIOS - MARZO Y ABRIL DE 2026
-- MOSTRAR 4 DECIMALES PARA LIBRA ESTERLINA Y EURO
-- =========================================================

SELECT
    M.Moneda,
    M.Sigla,
    C.Fecha,

    CASE
        WHEN M.Sigla IN ('GBP', 'EUR')
            THEN ROUND(C.Cambio::NUMERIC, 4)

        ELSE ROUND(C.Cambio::NUMERIC, 2)
    END AS Cambio

FROM CambioMoneda C

INNER JOIN Moneda M
    ON C.IdMoneda = M.Id

ORDER BY
    M.Moneda,
    C.Fecha;


-- =========================================================
-- 8. CONSULTAR ÚLTIMO CAMBIO DE CADA MONEDA
-- =========================================================

SELECT
    M.Moneda,
    M.Sigla,
    C.Fecha,

    CASE
        WHEN M.Sigla IN ('GBP', 'EUR')
            THEN ROUND(C.Cambio::NUMERIC, 4)

        ELSE ROUND(C.Cambio::NUMERIC, 2)
    END AS Cambio

FROM CambioMoneda C

INNER JOIN Moneda M
    ON C.IdMoneda = M.Id

WHERE (C.IdMoneda, C.Fecha) IN
(
    SELECT
        IdMoneda,
        MAX(Fecha)

    FROM CambioMoneda

    GROUP BY IdMoneda
)

ORDER BY M.Moneda;


-- =========================================================
-- 9. PROMEDIO DE CAMBIO POR MONEDA
-- =========================================================

SELECT
    M.Moneda,
    M.Sigla,

    CASE
        WHEN M.Sigla IN ('GBP', 'EUR')
            THEN ROUND(AVG(C.Cambio)::NUMERIC, 4)

        ELSE ROUND(AVG(C.Cambio)::NUMERIC, 2)
    END AS PromedioCambio

FROM CambioMoneda C

INNER JOIN Moneda M
    ON C.IdMoneda = M.Id

GROUP BY
    M.Moneda,
    M.Sigla

ORDER BY M.Moneda;