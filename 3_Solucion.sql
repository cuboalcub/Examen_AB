/* =========================================================
   1.
   ========================================================= */

SELECT 
    te.id_examenes,
    te.id_materias,
    te.horario AS horario_transaccion,
    cm.horarios AS horario_correcto
FROM Transaccion_Examenes AS te
INNER JOIN Catalogo_Materias AS cm
    ON te.id_materias = cm.id_materias
WHERE te.horario <> cm.horarios;


UPDATE te
SET te.horario = cm.horarios
FROM transaccion_examenes AS te
INNER JOIN catalogo_materias AS cm
    ON te.id_materias = cm.id_materias
WHERE te.horario <> cm.horarios;


/* =========================================================
   2.
   ========================================================= */

SELECT *
FROM catalogo_usuarios AS cu
WHERE ultima_conexion >= DATEADD(YEAR, +1, GETDATE());


UPDATE catalogo_usuarios
SET estatus = 0
WHERE ultima_conexion >= DATEADD(YEAR, +1, GETDATE());


/* =========================================================
   3.
   ========================================================= */

ALTER TABLE catalogo_materias
ADD nota_minima TINYINT
    CHECK (nota_minima BETWEEN 0 AND 100);


/* =========================================================
   4.
   ========================================================= */

SELECT e.id_estudiantes
FROM Transaccion_Examenes AS e
GROUP BY e.id_estudiantes
HAVING
    SUM(
        CASE 
            WHEN YEAR(e.fecha) = 2025
             AND MONTH(e.fecha) = 1
            THEN 1 
            ELSE 0 
        END
    ) > 0
AND
    SUM(
        CASE 
            WHEN YEAR(e.fecha) = 2025
             AND e.calificacion < 60
            THEN 1 
            ELSE 0 
        END
    ) = 0
AND
    SUM(
        CASE 
            WHEN YEAR(e.fecha) = 2026
             AND e.calificacion < 60
            THEN 1 
            ELSE 0 
        END
    ) = 0;


/* =========================================================
   5.
   ========================================================= */

SELECT 
    cm.nombre_materia,
    te.calificacion
FROM catalogo_materias AS cm
INNER JOIN transaccion_examenes AS te
    ON te.id_materias = cm.id_materias
WHERE te.calificacion > 50
  AND te.fecha BETWEEN '2025-09-01' AND '2025-09-30';


/* =========================================================
   6.
   ========================================================= */

SELECT *
FROM catalogo_usuarios
WHERE LEN(contraseña) < 8
   OR contraseña COLLATE Latin1_General_CS_AS NOT LIKE '%[A-Z]%'
   OR contraseña COLLATE Latin1_General_CS_AS NOT LIKE '%[a-z]%'
   OR contraseña NOT LIKE '%[0-9]%';


UPDATE catalogo_usuarios
SET contraseña = ''
WHERE LEN(contraseña) < 8
   OR contraseña COLLATE Latin1_General_CS_AS NOT LIKE '%[A-Z]%'
   OR contraseña COLLATE Latin1_General_CS_AS NOT LIKE '%[a-z]%'
   OR contraseña NOT LIKE '%[0-9]%';


/* =========================================================
   7.
   ========================================================= */



SELECT name
FROM sys.foreign_keys
WHERE parent_object_id = OBJECT_ID('transaccion_examenes');


ALTER TABLE transaccion_examenes
DROP CONSTRAINT fk_examenes_usuario;


ALTER TABLE transaccion_examenes
DROP COLUMN id_usuario;


/* =========================================================
   8.
   ========================================================= */

SELECT 
    ce.nombres,
    COUNT(*) AS total
FROM transaccion_examenes AS te
LEFT JOIN catalogo_estudiantes AS ce
    ON te.id_estudiantes = ce.id_estudiantes
WHERE te.estatus = 'Finalizado'
  AND te.fecha BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY ce.nombres
ORDER BY total DESC
OFFSET 1 ROWS
FETCH NEXT 1 ROWS ONLY;


/* =========================================================
   9.
   ========================================================= */

SELECT 
    AVG(te.calificacion) AS cali,
    cm.nombre_materia
FROM transaccion_examenes AS te
INNER JOIN catalogo_materias AS cm
    ON cm.id_materias = te.id_materias
GROUP BY cm.nombre_materia
ORDER BY cali DESC;


/* =========================================================
   10.
   ========================================================= */

SELECT ce.nombres
FROM catalogo_estudiantes AS ce
LEFT JOIN transaccion_examenes AS te
    ON ce.id_estudiantes = te.id_estudiantes
WHERE te.id_estudiantes IS NULL;


/* =========================================================
   11.
   ========================================================= */

SELECT 
    cm.nombre_materia AS materia,

    -- Total inscritos
    COUNT(te.id_estudiantes) AS total_inscritos,

    -- Total aprobados
    SUM(
        CASE 
            WHEN te.calificacion >= 60 THEN 1
            ELSE 0
        END
    ) AS total_aprobados,

    -- Total pendientes
    SUM(
        CASE 
            WHEN te.estatus = 'Pendiente' THEN 1
            ELSE 0
        END
    ) AS total_pendientes,

    -- Porcentaje de aprobación
    CASE 
        WHEN COUNT(DISTINCT te.id_estudiantes) = 0 THEN 0
        ELSE ROUND(
            (
                SUM(
                    CASE 
                        WHEN te.calificacion >= 60 THEN 1 
                        ELSE 0 
                    END
                ) * 100.0
            ) / COUNT(te.id_estudiantes),
            2
        )
    END AS porcentaje_aprobacion

FROM catalogo_materias AS cm
LEFT JOIN transaccion_examenes AS te
    ON cm.id_materias = te.id_materias
GROUP BY cm.nombre_materia
ORDER BY porcentaje_aprobacion DESC;