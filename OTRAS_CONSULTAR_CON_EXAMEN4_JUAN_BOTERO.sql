/* OTRAS CONSULTAS BÁSICAS PARA DESARROLLAR Y PARA PRACTICAR CON EL EXAMEN 4 CAMBIO DE MONEDAS */

/* NOMBRE DE LA MONEDA Y VALOR DEL CAMBIO */
SELECT moneda, cambio
	FROM cambiomoneda C
	JOIN moneda M ON M.id = C.idmoneda
	WHERE C.fecha = '2026-04-02'

/* MOSTRAR MÁS INFORMACIÓN DE UNA MONEDA */
SELECT 
    M.moneda,
    M.sigla,
    M.simbolo,
    M.emisor,
    C.fecha,
    C.cambio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
WHERE C.fecha = '2026-04-02'
ORDER BY C.cambio ASC;

/* ORDENAR RESULTADOS */
SELECT 
    M.moneda,
    C.cambio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
WHERE C.fecha = '2026-04-02'
ORDER BY C.cambio DESC;

/* FILTRAR RESULTADOS POR UNA MONEDA ESPECÍFICA: JPY, GBP, EUR, COP */
SELECT 
    M.moneda,
    C.fecha,
    C.cambio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
WHERE M.sigla = 'GBP';

/* CONSULTAR RANGO DE FECHAS */
SELECT 
    M.moneda,
    C.fecha,
    C.cambio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
WHERE C.fecha BETWEEN '2026-04-01' AND '2026-04-10';

/* AGREGAR INFORMACIÓN DE PAÍS */
SELECT 
    P.pais,
    M.moneda,
    M.sigla,
    C.fecha,
    C.cambio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
JOIN pais P
    ON P.idmoneda = M.id
WHERE C.fecha = '2026-04-02';

/* CONTAR REGISTROS */
SELECT COUNT(*) AS TotalRegistros
FROM CambioMoneda;

/* OBTENER PROMEDIO DE CAMBIO */
SELECT 
    M.moneda,
    AVG(C.cambio) AS Promedio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
GROUP BY M.moneda;

/* CAMBIOS DE MONEDA: MÁXIMO Y MÍNIMO */
SELECT 
    M.moneda,
    MAX(C.cambio) AS Maximo,
    MIN(C.cambio) AS Minimo
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
GROUP BY M.moneda;

/* MOSTRAR MONEDAS CON CAMBIO ALTO */
SELECT 
    M.moneda,
    C.cambio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
WHERE C.cambio > 100;

/* MOSTRAR MONEDAS CON CAMBIO BAJO */
SELECT 
    M.moneda,
    C.cambio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
WHERE C.cambio < 100;

/* CONSULTA MAS COMPLETA O DETALLADA */
SELECT 
    P.pais,
    M.moneda,
    M.sigla,
    M.simbolo,
    C.fecha,
    C.cambio
FROM cambiomoneda C
JOIN moneda M 
    ON M.id = C.idmoneda
JOIN pais P 
    ON P.idmoneda = M.id
WHERE C.fecha BETWEEN '2026-04-01' AND '2026-04-10'
ORDER BY P.pais;