## sql-1) Query
Obtener los número de tarjeta que no tengan consumos en el último mes pero que pertenecen a personas que hayan comprado al menos un total de $5000 en el mes anterior en los rubros (FARMACIA y SUPERMERCADOS) en conjunto. (Si es posible, tener en cuenta el punto EXTRA mencionado previamente).

### Supuestos y aclaraciones

* **Definición de períodos ("último mes" y "mes anterior"):** se tomaron ventanas móviles de 30 días en lugar de meses calendario: los últimos 30 días (`hoy - 30`) como "último mes", y los 30 días previos (`hoy - 60` a `hoy - 30`) como "mes anterior".
Se eligió este criterio para evitar sesgos según el día en que se ejecute la consulta: usar el mes en curso haría que a principio de mes casi cualquier tarjeta figure sin consumos (ventana de pocos días), mientras que usar meses cerrados ignoraría compras muy recientes del mes actual. Además, garantiza comparar siempre dos períodos de igual duración (sin variación entre meses de 28, 30 y 31 días).

### Consideraciones de optimización (punto EXTRA)

- **Recorte temprano de `Compra`:** se filtra la tabla de entrada a los últimos 60 días comparando `fecha_compra` directamente. De esta manera reduje a una las consultas a Compra.




### sql-2) Explicar el resultado de la siguiente query

```sql
SELECT P1.dni, COUNT(DISTINCT(P2.id))
FROM Persona P1
JOIN Persona P2 on P1.id_padre = P2.id
JOIN  Persona P3 on P2.id_padre = P3.id
WHERE  P3.sexo = 'MASCULINO'
GROUP BY  P1.dni
```

* ¿Qué se obtiene cómo resultado?

Por cada dni de una persona que tenga cargado un progenitor y un abuelo de sexo 'MASCULINO', devuelve la cantidad de progenitores distintos (P2.id) asociados a ese DNI que cumplen esa condición (quienes no tengan padre, abuelo o cuyo abuelo no sea masculino quedan afuera por los INNER JOIN). 
Nota: si cada persona tiene una sola fila y un DNI único, ese conteo dará siempre 1. Sólo sería mayor a 1 si hubiera DNIs repetidos entre distintas personas o más de un registro por individuo (por ejemplo, una fila por padre y otra por madre).

* ¿Quiénes son P1, P2 y P3?
P1 es la persona base (nieto o nieta), P2 es su progenitor (padre o madre) y P3 es su abuelo varón excluyente (el padre de P2).

* (EXTRA) Si supiera que la tabla `Persona` se carga completa todos los días del año, cada día teniendo una foto guardada con una valor distinto dentro de una variable llamada `partition_date`. Por ej: uno puede consultar todos los ids de la fecha 2021-05-27 o de la fecha que quiera. ¿Cambiaría algo la siguiente query si quisiera obtener el mismo resultado para la última fecha disponible?