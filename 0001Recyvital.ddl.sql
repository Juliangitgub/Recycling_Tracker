-- =========================
-- ROLES Y USUARIOS
-- =========================

CREATE TABLE role (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE app_user (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_role (
    user_id INT REFERENCES app_user(id) ON DELETE CASCADE,
    role_id INT REFERENCES role(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, role_id)
);

-- =========================
-- PACIENTES
-- =========================

CREATE TABLE paciente (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    telefono VARCHAR(50),
    direccion TEXT,
    estado BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================
-- VEHICULOS
-- =========================

CREATE TABLE vehiculo (
    id SERIAL PRIMARY KEY,
    placa VARCHAR(20) UNIQUE NOT NULL,
    marca VARCHAR(80),
    modelo VARCHAR(80),
    color VARCHAR(50),
    kilometraje INT DEFAULT 0,
    activo BOOLEAN DEFAULT TRUE
);

-- =========================
-- RECOLECTOR
-- =========================

CREATE TABLE recolector (
    id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES app_user(id),
    vehiculo_id INT REFERENCES vehiculo(id),
    activo BOOLEAN DEFAULT TRUE
);

-- =========================
-- CONFIGURACION GENERAL
-- =========================

CREATE TABLE configuracion (
    id SERIAL PRIMARY KEY,
    precio_gasolina_por_km NUMERIC(10,2) NOT NULL,
    renta_mensual NUMERIC(12,2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Solo un registro activo normalmente

-- =========================
-- RECOLECCION (CORE)
-- =========================

CREATE TABLE recoleccion (
    id SERIAL PRIMARY KEY,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    peso_kg NUMERIC(10,2) NOT NULL,
    precio_por_kg NUMERIC(10,2) NOT NULL,
    total_pagado NUMERIC(12,2) NOT NULL,

    km_recorridos NUMERIC(10,2) DEFAULT 0,

    metodo_pago VARCHAR(30),
    observaciones TEXT,

    paciente_id INT REFERENCES paciente(id),
    recolector_id INT REFERENCES recolector(id),
    vehiculo_id INT REFERENCES vehiculo(id),
    user_id INT REFERENCES app_user(id)
);

-- =========================
-- VENTAS
-- =========================

CREATE TABLE venta (
    id SERIAL PRIMARY KEY,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    comprador VARCHAR(150),

    peso_total NUMERIC(10,2) NOT NULL,
    precio_por_kg NUMERIC(10,2) NOT NULL,
    total_recibido NUMERIC(12,2) NOT NULL,

    observaciones TEXT,
    user_id INT REFERENCES app_user(id)
);

-- =========================
-- GASTOS
-- =========================

CREATE TABLE gasto (
    id SERIAL PRIMARY KEY,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    tipo VARCHAR(50) NOT NULL, -- RENTA, ALIMENTACION, OTROS
    valor NUMERIC(12,2) NOT NULL,
    descripcion TEXT,

    user_id INT REFERENCES app_user(id)
);

-- =========================
-- DATOS INICIALES
-- =========================

INSERT INTO role(nombre) VALUES
('ADMIN'),
('RECOLECTOR');

-- Crear usuario admin inicial
INSERT INTO app_user (nombre, email, password_hash, activo)
VALUES (
    'System Admin',
    'admin@local.dev',
    '$2b$10$eB6WnLZ5zTgXr5Q8uJkVCOz0V7QxXJ0vL0K0mR8ZpQ9F0p6YzN9lS',--contraseña en hash
    true
);

-- Asignar rol ADMIN al usuario creado
INSERT INTO user_role (user_id, role_id)
SELECT u.id, r.id
FROM app_user u, role r
WHERE u.email = 'admin@local.dev'
  AND r.nombre = 'ADMIN';

