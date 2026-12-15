

WITH ventas AS (
    SELECT
        p.id_cliente,
        p.id_pedido,
        p.fecha_pedido,
        SUM(dp.cantidad * dp.precio) AS gasto_pedido
    FROM pedidos p
    INNER JOIN detalle_pedidos dp
        ON p.id_pedido = dp.id_pedido
    WHERE p.estado = 'Completado'
    GROUP BY
        p.id_cliente,
        p.id_pedido,
        p.fecha_pedido
),

metricas_cliente AS (
    SELECT
        c.id_cliente,
        c.nombre,

        CASE
            WHEN MAX(v.fecha_pedido) IS NULL THEN NULL
            ELSE DATE_DIFF(
                'day',
                MAX(v.fecha_pedido),
                DATE '2026-12-15'
            )
        END AS recency,

        COUNT(DISTINCT v.id_pedido) AS frequency,

        COALESCE(SUM(v.gasto_pedido), 0) AS monetary,

        MAX(v.fecha_pedido) AS ultima_compra

    FROM clientes c
    LEFT JOIN ventas v
        ON c.id_cliente = v.id_cliente
    GROUP BY
        c.id_cliente,
        c.nombre
),

ventas_mensuales AS (
    SELECT
        id_cliente,
        DATE_TRUNC('month', fecha_pedido) AS mes,
        SUM(gasto_pedido) AS gasto_mensual
    FROM ventas
    GROUP BY
        id_cliente,
        DATE_TRUNC('month', fecha_pedido)
),

tendencias AS (
    SELECT
        id_cliente,
        mes,
        gasto_mensual,

        LAG(gasto_mensual) OVER (
            PARTITION BY id_cliente
            ORDER BY mes
        ) AS gasto_mes_anterior,

        AVG(gasto_mensual) OVER (
            PARTITION BY id_cliente
        ) AS promedio_historico,

        RANK() OVER (
            PARTITION BY id_cliente
            ORDER BY mes DESC
        ) AS ranking_mes

    FROM ventas_mensuales
),

ultima_tendencia AS (
    SELECT
        id_cliente,
        gasto_mensual,
        gasto_mes_anterior,
        promedio_historico,
        COALESCE(
            gasto_mensual - promedio_historico,
            0
        ) AS trend
    FROM tendencias
    WHERE ranking_mes = 1
)

SELECT
    mc.id_cliente,
    mc.nombre,
    mc.recency,
    mc.frequency,
    mc.monetary,
    COALESCE(ut.trend, 0) AS trend,
    mc.ultima_compra

FROM metricas_cliente mc
LEFT JOIN ultima_tendencia ut
    ON mc.id_cliente = ut.id_cliente

ORDER BY mc.id_cliente;

