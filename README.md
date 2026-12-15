# Préstamos de biblioteca escolar

Trabajo individual de Daniel Alejandro Patiño Farías.

Almacén dimensional en SQLite para estudiar el uso de una biblioteca escolar por fecha, libro y programa académico. Los 240 préstamos son ficticios. Cada fila de hecho_prestamo representa el préstamo de un libro. Conserva el plazo autorizado y las fechas de salida y devolución. Una devolución vacía indica que el préstamo sigue abierto.

El esquema en estrella tiene tres dimensiones: dim_libro, dim_programa y dim_fecha. La dimensión de fecha cubre los 365 días de 2026 y se utiliza tanto para la salida como para la devolución.

## Abrir el almacén

Descarga biblioteca.sqlite y ábrelo en DB Browser for SQLite. En la pestaña de datos puedes elegir cualquiera de las cuatro tablas. El archivo ya contiene los datos.

## Reconstruir desde cero

Con SQLite instalado, ejecuta este comando en la carpeta del proyecto utilizando un nombre de archivo nuevo.

```sh
sqlite3 copia.sqlite ".read esquema.sql"
```
