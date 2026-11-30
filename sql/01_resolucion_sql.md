## sql-1) Query
Obtener los número de tarjeta que no tengan consumos en el último mes pero que pertenecen a personas que hayan comprado al menos un total de $5000 en el mes anterior en los rubros (FARMACIA y SUPERMERCADOS) en conjunto. (Si es posible, tener en cuenta el punto EXTRA mencionado previamente).

### Supuestos y aclaraciones

* **Definición de períodos ("último mes" y "mes anterior"):** se tomaron ventanas móviles de 30 días en lugar de meses calendario: los últimos 30 días (`hoy - 30`) como "último mes", y los 30 días previos (`hoy - 60` a `hoy - 30`) como "mes anterior".
Se eligió este criterio para evitar sesgos según el día en que se ejecute la consulta: usar el mes en curso haría que a principio de mes casi cualquier tarjeta figure sin consumos (ventana de pocos días), mientras que usar meses cerrados ignoraría compras muy recientes del mes actual. Además, garantiza comparar siempre dos períodos de igual duración (sin variación entre meses de 28, 30 y 31 días).

### Consideraciones de optimización (punto EXTRA)

- **Recorte temprano de `Compra`:** se filtra la tabla de entrada a los últimos 60 días comparando `fecha_compra` directamente. De esta manera reduje a una las consultas a Compra.