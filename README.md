# Gestión de tienda de ropa en SQL Server

Base de datos relacional en T-SQL para gestionar un catálogo de ropa, inventario por sucursal y movimientos de compra y venta. El script incluye el esquema, los registros iniciales y ejemplos de consultas operativas.

## Cómo funciona

| Componente | Implementación |
| --- | --- |
| Catálogo | `Producto` relaciona cada artículo con su marca, categoría y temporada e incluye talla, color y precio. |
| Inventario por sucursal | `Inventario` vincula cada producto con una sucursal y registra sus existencias. |
| Compras y ventas | Las cabeceras se separan de `DetalleCompra` y `DetalleVenta`, donde se guardan cantidades, precios unitarios y subtotales. |
| Triggers | Al insertar un detalle, el inventario sube en las compras y baja en las ventas. Otros triggers recalculan los totales al insertar, actualizar o eliminar detalles. |
| Consultas y reportes | Las vistas relacionan transacciones con clientes, proveedores, sucursales y productos. Los procedimientos almacenados permiten consultar inventario y generar reportes de ventas por rango de fechas. |

## Cómo ejecutarlo

1. [Descargue](https://raw.githubusercontent.com/AlejandroBaula98/Proyecto-gestion-tienda-ropa-sql/main/EntregaFinal.rar) y extraiga `TiendaDeRopa.sql`.
2. Abra el script en SQL Server Management Studio y conéctese a una instancia de prueba con permiso para crear bases de datos.
3. Ejecute el script completo. Usa separadores de lote `GO` y crea la base `DB_TIENDA_ROPA`. Para repetirlo, use una instancia donde ese nombre esté disponible.

## Consultas de prueba

```sql
USE DB_TIENDA_ROPA;
GO

SELECT TOP (10) *
FROM dbo.vw_Ventas_Sucursales;

EXEC dbo.sp_ConsultarInventarioSucursal @IdSucursal = 1;
```

La primera consulta muestra ventas asociadas con una sucursal. La segunda devuelve el inventario de la sucursal indicada, ordenado por existencias.
