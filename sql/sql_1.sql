
--Consulto Compras una sola vez recortando los 60 dias que vamos a necesitar
WITH compras_recientes AS (
    SELECT
        nro_tarjeta,
        rubro,
        fecha_compra,
        monto
    FROM Compra
    WHERE fecha_compra >= DATEADD(DAY, -60, GETDATE())
      AND fecha_compra <= GETDATE()
),
--Titulares de tarjeta cuyas compras en farmacia y supermercados en los ultimos 60 dias suman mas de $5000
personas_que_cumplen AS (
    SELECT
        Tarjeta.id_titular
    FROM compras_recientes
    INNER JOIN Tarjeta
        ON compras_recientes.nro_tarjeta = Tarjeta.nro_tarjeta
    WHERE compras_recientes.fecha_compra >= DATEADD(DAY, -60, GETDATE())
      AND compras_recientes.fecha_compra < DATEADD(DAY, -30, GETDATE())
      AND compras_recientes.rubro IN ('FARMACIA', 'SUPERMERCADOS')
    GROUP BY Tarjeta.id_titular
    HAVING SUM(compras_recientes.monto) >= 5000
),
--Tarjetas que hayan tenido consumo en los ultimos 30 dias
tarjetas_con_consumo AS (
    SELECT DISTINCT
        nro_tarjeta
    FROM compras_recientes
    WHERE fecha_compra >= DATEADD(DAY, -30, GETDATE())
)

--Selecciono solo los numeros de tarjetas de las personas que cumplen y, ademas, no tengan gastos en los ultimos 30 dias
SELECT
    Tarjeta.nro_tarjeta
FROM Tarjeta
INNER JOIN personas_que_cumplen
    ON Tarjeta.id_titular = personas_que_cumplen.id_titular
LEFT JOIN tarjetas_con_consumo
    ON Tarjeta.nro_tarjeta = tarjetas_con_consumo.nro_tarjeta
WHERE tarjetas_con_consumo.nro_tarjeta IS NULL;