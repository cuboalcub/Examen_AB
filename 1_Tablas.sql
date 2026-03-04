/* =========================================================
   CREACIÓN DE TABLAS
   ========================================================= */

CREATE TABLE catalogo_materias (
    id_materias     INT PRIMARY KEY,
    nombre_materia  NVARCHAR(100) NOT NULL,
    horarios        NVARCHAR(50)  NOT NULL,
    modalidad       NVARCHAR(50)  NOT NULL
);


CREATE TABLE catalogo_usuarios (
    id_usuarios      INT PRIMARY KEY,
    estatus          BIT NOT NULL,  -- 1 = Activo | 0 = Inactivo
    usuario          NVARCHAR(50)  NOT NULL UNIQUE,
    contraseña       NVARCHAR(255) NOT NULL,
    email            NVARCHAR(100) NOT NULL UNIQUE,
    creacion         DATETIME      NOT NULL DEFAULT GETDATE(),
    ultima_conexion  DATE          NOT NULL
);


CREATE TABLE catalogo_estudiantes (
    id_estudiantes     INT PRIMARY KEY,
    id_usuarios        INT NOT NULL,
    nombres            NVARCHAR(100) NOT NULL,
    apellidos          NVARCHAR(100) NOT NULL,
    fecha_nacimiento   DATE NOT NULL,
    direccion          NVARCHAR(200) NOT NULL,
    sexo               CHAR(1) NOT NULL CHECK (sexo IN ('M','F')),
    curp               NVARCHAR(18) NOT NULL UNIQUE,
    telefono           NVARCHAR(15) NOT NULL,
    email              NVARCHAR(100) NOT NULL UNIQUE,

    CONSTRAINT fk_estudiantes_usuarios
        FOREIGN KEY (id_usuarios)
        REFERENCES catalogo_usuarios(id_usuarios)
);


CREATE TABLE transaccion_examenes (
    id_examenes     INT PRIMARY KEY,
    id_usuario      INT NOT NULL,
    id_estudiantes  INT NOT NULL,
    id_materias     INT NOT NULL,
    fecha           DATE NOT NULL,
    horario         NVARCHAR(50) NOT NULL,
    modalidad       NVARCHAR(50) NOT NULL,
    estatus         NVARCHAR(20) NOT NULL
        CHECK (estatus IN ('Finalizado','Pendiente','Perdido')),
    calificacion    INT NULL
        CHECK (calificacion BETWEEN 0 AND 100),

    CONSTRAINT fk_examenes_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES catalogo_usuarios(id_usuarios),

    CONSTRAINT fk_examenes_estudiantes
        FOREIGN KEY (id_estudiantes)
        REFERENCES catalogo_estudiantes(id_estudiantes),

    CONSTRAINT fk_examenes_materias
        FOREIGN KEY (id_materias)
        REFERENCES catalogo_materias(id_materias)
);

GO