

---ENTREGA CLASE 4
--1) Resumen ejecutivo mensual (Total facturado, cantidad de pedidos y ticket promedio, agrupados por mes)

SELECT month(fecha_venta) as mes,SUM(cantidad *precio_unitario) as total_facturado,
COUNT(cantidad) as cantidad_pedidos,sum(cantidad) as unidades_vendidas,
avg(cantidad*precio_unitario) as ticket_promedio
from ventas
group by month(fecha_venta)
order by mes asc


-- 2) Ranking de productos (por total facturado, mostrando las unidades vendidas y el total generado

SELECT TOP 5 ID_PRODUCTO,SUM(cantidad*precio_unitario) as total_facturado,sum(cantidad) as unidades_vendidas
from ventas
group by id_producto
order by total_facturado desc

--3) Clientes recurrentes (que hayan realizado más de un pedido, mostrando la cantidad de pedidos y el total gastado)

select id_cliente, count(id_cliente) as total_pedidos, 
sum(cantidad*precio_unitario) as total_gastado
from ventas
group by id_cliente
having count(id_cliente)>1

--4) Productos por encima/por debajo del promedio (total facturado por id_producto, verificar si ese producto 
--quedó 'Por encima' o 'Por debajo' del promedio de facturación por producto) Ordenar, resumir y agrupar resultados


;WITH facturacion AS (
    SELECT id_producto,
           SUM(precio_unitario * cantidad) AS total_facturado,
           AVG(precio_unitario * cantidad) AS ticket_promedio
    FROM ventas
    GROUP BY id_producto
)

SELECT id_producto,
       total_facturado,
       ticket_promedio,
       (SELECT AVG(total_facturado) FROM facturacion) AS promedio_general,
       CASE
           WHEN total_facturado >
               (SELECT AVG(total_facturado) FROM facturacion)
           THEN 'Por encima'
           ELSE 'Por debajo'
       END AS sub_categoria
FROM facturacion
ORDER BY total_facturado DESC

-- 5) Bloque de cierre Al final del archivo agregá un bloque de comentarios 
--    con 3 hallazgos concretos que encontraste al revisar los resultados

-- El 44,8 % de las unidades vendidas se concentra en el producto 2 pero representa unicamente casi el 6 % del total facturado.
-- Todos los clientes realizaron al menos dos pedidos pero los clientes 1 y 5 representan mas del 70 % del total facturado.
-- Hubo una baja en la facturacion en el  mes 5  respecto al mes 4 del 62 %  a pesar del incremento en unidades vendidas






