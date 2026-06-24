-- =====================================================================
-- Esquema PostgreSQL del proyecto "Base de Datos II" (Tesla Motors)
-- Equivalente al esquema original de MySQL, adaptado a PostgreSQL:
--   * AUTO_INCREMENT  -> GENERATED ALWAYS AS IDENTITY
--   * DATETIME        -> TIMESTAMP
--   * BLOB (imagenes) -> BYTEA
-- Los identificadores se crean en minusculas (sin comillas) para que
-- coincidan con las consultas del codigo Java, que no usan comillas.
--
-- Crear la base de datos (ejecutar una sola vez, conectado a 'postgres'):
--   CREATE DATABASE basededatosiiproyecto;
-- Luego conectarse a esa base de datos y ejecutar este archivo.
-- =====================================================================

-- Limpieza previa (respetando dependencias de claves foraneas)
DROP TABLE IF EXISTS reservaservtres CASCADE;
DROP TABLE IF EXISTS reservaservdos CASCADE;
DROP TABLE IF EXISTS reservaservuno CASCADE;
DROP TABLE IF EXISTS mantenimiento CASCADE;
DROP TABLE IF EXISTS autopartes CASCADE;
DROP TABLE IF EXISTS empleado CASCADE;
DROP TABLE IF EXISTS auto CASCADE;
DROP TABLE IF EXISTS administrador CASCADE;
DROP TABLE IF EXISTS cliente CASCADE;

-- ---------------------------------------------------------------------
-- Tabla 01: cliente
-- ---------------------------------------------------------------------
CREATE TABLE cliente (
    ID_Cliente              INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Nombre_Cliente          VARCHAR(150) NOT NULL,
    SegundoNombre_Cliente   VARCHAR(150),
    Apellido_Cliente        VARCHAR(150) NOT NULL,
    DNI_Cliente             CHAR(20) NOT NULL UNIQUE,
    Correo_Cliente          VARCHAR(150) NOT NULL,
    Telefono_Cliente        CHAR(20) NOT NULL,
    SegundoTelefono_Cliente CHAR(20),
    Foto_Cliente            BYTEA
);

-- ---------------------------------------------------------------------
-- Tabla 02: administrador
-- ---------------------------------------------------------------------
CREATE TABLE administrador (
    ID_Admin     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Nombre_Admin VARCHAR(150) NOT NULL,
    Correo_Admin VARCHAR(150),
    DNI_Admin    CHAR(20) NOT NULL UNIQUE,
    Foto_Admin   BYTEA
);

-- ---------------------------------------------------------------------
-- Tabla 03: auto
-- ---------------------------------------------------------------------
CREATE TABLE auto (
    ID_Auto     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Marca_Auto  VARCHAR(150) NOT NULL,
    Modelo_Auto VARCHAR(150) NOT NULL,
    Anio_Auto   CHAR(4) NOT NULL,
    Precio_Auto DECIMAL(12,2) NOT NULL CHECK (Precio_Auto > 0),
    Imagen_Auto BYTEA
);

-- ---------------------------------------------------------------------
-- Tabla 04: empleado
-- ---------------------------------------------------------------------
CREATE TABLE empleado (
    ID_Empleado                INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Nombre_Empleado            VARCHAR(150) NOT NULL,
    DNI_Empleado               VARCHAR(150) NOT NULL UNIQUE,
    Telefono_Empleado          VARCHAR(20) NOT NULL,
    FechaContratacion_Empleado DATE NOT NULL,
    Cargo_Empleado             VARCHAR(100)
);

-- ---------------------------------------------------------------------
-- Tabla 05: autopartes
-- ---------------------------------------------------------------------
CREATE TABLE autopartes (
    ID_Autoparte        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Nombre_Autoparte    VARCHAR(150) NOT NULL,
    Categoria_Autoparte VARCHAR(150) NOT NULL,
    Stock_Autoparte     INT NOT NULL CHECK (Stock_Autoparte >= 0),
    Precio_Autoparte    DECIMAL(10,2) NOT NULL CHECK (Precio_Autoparte > 0),
    Imagen_Autoparte    BYTEA
);

-- ---------------------------------------------------------------------
-- Tabla 06: mantenimiento
-- ---------------------------------------------------------------------
CREATE TABLE mantenimiento (
    ID_Mantenimiento          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ID_Auto                   INT NOT NULL,
    ID_Empleado               INT NOT NULL,
    Fecha_Mantenimiento       DATE NOT NULL,
    Descripcion_Mantenimiento VARCHAR(150),
    Costo_Mantenimiento       DECIMAL(10,2) NOT NULL CHECK (Costo_Mantenimiento >= 0),
    FOREIGN KEY (ID_Auto)     REFERENCES auto(ID_Auto),
    FOREIGN KEY (ID_Empleado) REFERENCES empleado(ID_Empleado)
);

-- ---------------------------------------------------------------------
-- Tabla 07: reservaservuno (venta de autos)
-- ---------------------------------------------------------------------
CREATE TABLE reservaservuno (
    ID_ReservaServUno     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ID_Auto               INT NOT NULL,
    DNI_Cliente           CHAR(20),
    Estado_ReservaServUno VARCHAR(50) NOT NULL DEFAULT 'EN ESPERA',
    Fecha_ReservaServUno  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Auto) REFERENCES auto(ID_Auto)
);

-- ---------------------------------------------------------------------
-- Tabla 08: reservaservdos (venta de autopartes)
-- ---------------------------------------------------------------------
CREATE TABLE reservaservdos (
    ID_ReservaServDos     INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    ID_Autoparte          INT NOT NULL,
    DNI_Cliente           CHAR(20) NOT NULL,
    Estado_ReservaServDos VARCHAR(50) NOT NULL DEFAULT 'SOLICITADO',
    Fecha_ReservaServDos  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Autoparte) REFERENCES autopartes(ID_Autoparte)
);

-- ---------------------------------------------------------------------
-- Tabla 09: reservaservtres (registro de mantenimiento del vehiculo)
-- ---------------------------------------------------------------------
CREATE TABLE reservaservtres (
    ID_ReservaServTres INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    TipoVehiculo       VARCHAR(20)  NOT NULL,   -- TESLA | OTRO
    ServicioSolicitado VARCHAR(100) NOT NULL,
    NumeroMotor        VARCHAR(100),            -- solo TESLA
    NumeroSerie        VARCHAR(100),            -- solo TESLA
    Kilometraje        INT,
    MarcaVehiculo      VARCHAR(100),            -- solo OTRO
    ModeloVehiculo     VARCHAR(100),            -- solo OTRO
    AnioVehiculo       INT,                     -- solo OTRO
    TipoMotor          VARCHAR(100),            -- solo OTRO
    Observacion        TEXT,
    FechaCita          DATE NOT NULL,
    Precio             DECIMAL(10,2) NOT NULL,
    DNI_Cliente        CHAR(20) NOT NULL,
    DNI_Empleado       CHAR(20)
);

-- =====================================================================
-- SECCION II: Datos de ejemplo
-- =====================================================================

-- Administradores
INSERT INTO administrador (Nombre_Admin, Correo_Admin, DNI_Admin) VALUES
('Fabrizio', 'fabrizio@tesla.com', '111'),
('Angelo',   'angelo@tesla.com',   '222'),
('Walter',   'walter@tesla.com',   '333');

-- Clientes
INSERT INTO cliente
(Nombre_Cliente, SegundoNombre_Cliente, Apellido_Cliente, DNI_Cliente, Correo_Cliente, Telefono_Cliente, SegundoTelefono_Cliente)
VALUES
('Ana','María','López','100000001','ana.lopez@gmail.com','999100001','999200001'),
('Bruno','Esteban','Gómez','100000002','bruno.gomez@gmail.com','999100002','999200002'),
('Carla','Fernanda','Martínez','100000003','carla.martinez@gmail.com','999100003','999200003'),
('Diego','Andrés','Pérez','100000004','diego.perez@gmail.com','999100004','999200004'),
('Elena','Isabel','Ramírez','100000005','elena.ramirez@gmail.com','999100005','999200005');

-- Autos
INSERT INTO auto (Marca_Auto, Modelo_Auto, Anio_Auto, Precio_Auto) VALUES
('Tesla','SEDAN','2025',10000.00),
('Tesla','SUV','2025',12000.00),
('Tesla','CAMIONETA','2025',13000.00);

-- Empleados
INSERT INTO empleado (Nombre_Empleado, DNI_Empleado, Telefono_Empleado, FechaContratacion_Empleado) VALUES
('Luis Torres','200000001','987654321','2015-03-12'),
('Ana García','200000002','986543210','2016-05-23'),
('Carlos Pérez','200000003','985432109','2014-11-17');

-- Autopartes
INSERT INTO autopartes (Nombre_Autoparte, Categoria_Autoparte, Stock_Autoparte, Precio_Autoparte) VALUES
('Bateria','ELECTRONICA',10,250.00),
('Neumatico','RUEDAS',40,120.50),
('Cargador','ELECTRONICA',15,500.00);
