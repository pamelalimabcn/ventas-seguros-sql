# Análisis de ventas de seguros con SQL

Proyecto de análisis comercial en MySQL 8 con datos ficticios: desde las oportunidades de venta hasta los resultados por producto, agente y canal.

## Modelo de datos

| Tabla | Contenido | Registros |
|---|---|---|
| agentes | Agentes y zona | 5 |
| productos | Seguros y prima anual | 6 |
| clientes | Ciudad, edad y canal | 40 |
| oportunidades | Contactos y estado | 120 |

## Principales resultados

- 46 de 120 oportunidades ganadas (38,3 %), con 14.295 € en primas anuales.
- Salud es el producto con más ventas (7.680 €).
- Laura es la agente que más vende (5.180 €).
- Web es el canal con mayor conversión (40,4 %).
- Mascotas no se ha ofrecido nunca: una oportunidad por explorar.
- 5 clientes todavía no tienen ninguna oportunidad.

## Técnicas SQL

JOIN y LEFT JOIN, GROUP BY, HAVING, subconsultas, CASE y funciones de agregación y fecha.

## Cómo ejecutarlo

Abrir `ventas_seguros.sql` en MySQL Workbench y ejecutar el script completo. Atención: borra y vuelve a crear la base `ventas_seguros`.
