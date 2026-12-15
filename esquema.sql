PRAGMA foreign_keys = ON;
BEGIN;
CREATE TABLE dim_fecha (
  fecha TEXT PRIMARY KEY NOT NULL,
  anio INTEGER NOT NULL,
  mes INTEGER NOT NULL CHECK (mes BETWEEN 1 AND 12)
);
CREATE TABLE dim_libro (
  libro_id INTEGER PRIMARY KEY,
  titulo TEXT NOT NULL,
  area TEXT NOT NULL
);
CREATE TABLE dim_programa (
  programa_id INTEGER PRIMARY KEY,
  nombre TEXT NOT NULL
);
CREATE TABLE hecho_prestamo (
  prestamo_id INTEGER PRIMARY KEY,
  fecha_salida TEXT NOT NULL REFERENCES dim_fecha(fecha),
  fecha_devolucion TEXT REFERENCES dim_fecha(fecha),
  libro_id INTEGER NOT NULL REFERENCES dim_libro(libro_id),
  programa_id INTEGER NOT NULL REFERENCES dim_programa(programa_id),
  dias_autorizados INTEGER NOT NULL CHECK (dias_autorizados > 0),
  CHECK (fecha_devolucion IS NULL OR fecha_devolucion >= fecha_salida)
);
WITH RECURSIVE calendario(d) AS (
  VALUES ('2026-01-01') UNION ALL SELECT date(d,'+1 day') FROM calendario WHERE d < '2026-12-31'
)
INSERT INTO dim_fecha SELECT d, CAST(strftime('%Y',d) AS INTEGER), CAST(strftime('%m',d) AS INTEGER) FROM calendario;
INSERT INTO dim_libro VALUES
 (1,'Bases de datos relacionales','Computación'),(2,'Álgebra aplicada','Matemáticas'),
 (3,'Introducción a la robótica','Ingeniería'),(4,'Diseño de algoritmos','Computación');
INSERT INTO dim_programa VALUES (1,'Sistemas computacionales'),(2,'Inteligencia artificial'),(3,'Mecatrónica');
WITH RECURSIVE prestamos(n) AS (
  VALUES (1) UNION ALL SELECT n+1 FROM prestamos WHERE n < 240
)
INSERT INTO hecho_prestamo
SELECT n, date('2026-01-01', printf('+%d days',n-1)),
 CASE WHEN n % 11 <> 0 THEN date('2026-01-01',printf('+%d days', n-1 + 1 + n%14)) END,
 1 + n%4, 1 + n%3, 7 FROM prestamos;
COMMIT;
