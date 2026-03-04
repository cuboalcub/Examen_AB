
/* =========================================================
   INSERTS
   ========================================================= */

-- =========================
-- catalogo_materias
-- =========================
INSERT INTO catalogo_materias
(id_materias, nombre_materia, horarios, modalidad)
VALUES
(1, 'Fisica',       'Mañana', 'Presencial'),
(2, 'Quimica',      'Todos',  'Presencial'),
(3, 'Matematicas',  'Tarde',  'Remota'),
(4, 'Historia',     'Noche',  'Presencial');


-- =========================
-- catalogo_usuarios
-- =========================
INSERT INTO catalogo_usuarios
(id_usuarios, estatus, usuario, contraseña, email, ultima_conexion)
VALUES
(1, 1, 'user01', 'HolaMundo123', 'user01@email.com', '2025-01-10'),
(2, 1, 'user02', 'Password123',  'user02@email.com', '2025-02-15'),
(3, 1, 'user03', 'SecurePass1',  'user03@email.com', '2025-03-20'),
(4, 1, 'user04', 'ClaveSegura9', 'user04@email.com', '2025-04-25');


-- =========================
-- catalogo_estudiantes
-- =========================
INSERT INTO catalogo_estudiantes
(id_estudiantes, id_usuarios, nombres, apellidos, fecha_nacimiento,
 direccion, sexo, curp, telefono, email)
VALUES
(1, 1, 'Ana',    'Lopez',   '1995-01-01', 'Av. Norte 123',  'F', 'CURP000000000001', '5551111111', 'ana@email.com'),
(2, 2, 'Carlos', 'Perez',   '1994-02-02', 'Av. Sur 456',    'M', 'CURP000000000002', '5552222222', 'carlos@email.com'),
(3, 3, 'Luis',   'Ramirez', '1993-03-03', 'Av. Este 789',   'M', 'CURP000000000003', '5553333333', 'luis@email.com'),
(4, 4, 'Maria',  'Gomez',   '1996-04-04', 'Av. Oeste 321',  'F', 'CURP000000000004', '5554444444', 'maria@email.com');


-- =========================
-- transaccion_examenes
-- =========================
INSERT INTO transaccion_examenes
(id_examenes, id_usuario, id_estudiantes, id_materias,
 fecha, horario, modalidad, estatus, calificacion)
VALUES
(1, 1, 1, 1, '2025-01-15', 'Mañana', 'Presencial', 'Finalizado', 90),
(2, 2, 2, 2, '2025-02-20', 'Todos',  'Presencial', 'Finalizado', 75),
(3, 3, 3, 3, '2025-03-10', 'Tarde',  'Remota',     'Pendiente',  NULL),
(4, 4, 4, 4, '2025-04-05', 'Noche',  'Presencial', 'Finalizado', 88);


GO
