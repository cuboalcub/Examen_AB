# Documentación Técnica – Consultas SQL Server

**Proyecto:** Gestión Académica
**Motor:** SQL Server (T‑SQL)
**Propósito:** Documentar funcionalmente cada consulta incluida en el script.

---

# 1️⃣ Corrección de Horarios Inconsistentes

## Objetivo

Detectar y corregir discrepancias entre el horario registrado en `Transaccion_Examenes` y el horario oficial definido en `Catalogo_Materias`.

## Consulta SELECT

Identifica los registros donde el horario almacenado en la transacción no coincide con el horario oficial de la materia.

### Lógica

* Se realiza un `INNER JOIN` por `id_materias`.
* Se compara `te.horario` contra `cm.horarios`.
* Se devuelven únicamente los registros inconsistentes.

## Consulta UPDATE

Actualiza los registros incorrectos reemplazando el horario de la transacción por el horario oficial de la materia.

---

# 2️⃣ Desactivación de Usuarios por Inactividad

## Objetivo

Identificar y desactivar usuarios cuya última conexión cumple la condición establecida con `DATEADD`.

## SELECT

Obtiene los usuarios cuya `ultima_conexion` cumple la condición de fecha especificada.

## UPDATE

Actualiza el campo `estatus` a `0` para los usuarios que cumplen la condición.

---

# 3️⃣ Restricción de Nota Mínima

## Objetivo

Agregar una nueva columna `nota_minima` a `catalogo_materias` con una restricción de validación.

## Acción

* Se agrega la columna `TINYINT`.
* Se define una restricción `CHECK` que permite valores entre 0 y 100.

Esto garantiza integridad de datos a nivel estructural.

---

# 4️⃣ Estudiantes que Aprobaron en 2025 y 2026

## Objetivo

Obtener estudiantes que:

1. Presentaron al menos un examen en enero 2025.
2. No reprobaron ningún examen en 2025.
3. No reprobaron ningún examen en 2026.

## Lógica

* Se agrupa por `id_estudiantes`.
* Se usan agregaciones condicionales con `SUM(CASE ...)`.
* Se valida:

  * Existencia de examen en enero 2025.
  * Ausencia de calificaciones menores a 60 en 2025.
  * Ausencia de calificaciones menores a 60 en 2026.

---

# 5️⃣ Calificaciones Mayores a 50 en Septiembre 2025

## Objetivo

Listar materias y calificaciones mayores a 50 registradas durante septiembre 2025.

## Lógica

* `INNER JOIN` entre materias y transacciones.
* Filtro por rango de fechas usando `BETWEEN`.
* Filtro por calificación > 50.

---

# 6️⃣ Validación de Seguridad de Contraseñas

## Objetivo

Detectar contraseñas inseguras según los siguientes criterios:

* Menos de 8 caracteres.
* Sin mayúsculas.
* Sin minúsculas.
* Sin números.

## SELECT

Identifica los usuarios cuya contraseña no cumple las reglas.

## UPDATE

Establece la contraseña como cadena vacía para los registros inseguros.

> Nota: Se utiliza `COLLATE Latin1_General_CS_AS` para forzar sensibilidad a mayúsculas/minúsculas.

---

# 7️⃣ Eliminación de Clave Foránea y Columna

## Objetivo

Eliminar la relación de clave foránea y posteriormente remover la columna `id_usuario`.

## Pasos

1. Consulta a `sys.foreign_keys` para identificar el nombre de la restricción.
2. Eliminación de la restricción con `ALTER TABLE DROP CONSTRAINT`.
3. Eliminación de la columna con `ALTER TABLE DROP COLUMN`.

---

# 8️⃣ Segundo Lugar en Exámenes Finalizados (2025)

## Objetivo

Obtener el segundo estudiante con mayor cantidad de exámenes finalizados durante 2025.

## Lógica

* Filtro por `estatus = 'Finalizado'`.
* Filtro por rango anual.
* Agrupación por nombre.
* Orden descendente por total.
* Uso de `OFFSET 1 FETCH NEXT 1` para obtener el segundo registro.

---

# 9️⃣ Promedio de Calificación por Materia

## Objetivo

Calcular el promedio de calificaciones por materia.

## Lógica

* Agrupación por `nombre_materia`.
* Uso de `AVG(calificacion)`.
* Orden descendente por promedio.

---

# 🔟 Estudiantes sin Exámenes Registrados

## Objetivo

Identificar estudiantes que no tienen registros en `transaccion_examenes`.

## Lógica

* `LEFT JOIN` desde estudiantes hacia transacciones.
* Filtrado donde `te.id_estudiantes IS NULL`.

Esto permite detectar estudiantes inactivos académicamente.

---

# 1️⃣1️⃣ Reporte Estadístico por Materia

## Objetivo

Generar un reporte consolidado por materia con:

* Total inscritos.
* Total aprobados.
* Total pendientes.
* Porcentaje de aprobación.

## Lógica

* `LEFT JOIN` para incluir materias sin registros.
* Uso de agregaciones condicionales con `SUM(CASE ...)`.
* Cálculo porcentual con protección contra división por cero.
* Ordenamiento por mayor porcentaje de aprobación.

---

# Conclusión Técnica

El conjunto de consultas cubre:

* Validación e integridad de datos.
* Correcciones masivas controladas.
* Reportes estadísticos.
* Seguridad básica de credenciales.
* Administración estructural de base de datos.

El script demuestra manejo de:

* JOINs
* Funciones agregadas
* Subcondiciones con CASE
* DDL (ALTER TABLE)
* DML (SELECT / UPDATE)
* Control de integridad con CHECK

---

**Fin del Documento**
