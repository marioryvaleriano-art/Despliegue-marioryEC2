-- =====================================================
-- SCRIPT DE INICIALIZACIÓN SQL SERVER - BODEGA PEIRANO
-- Base de datos: BodegaPeiranoDBF
-- Tablas Transaccionales (Rediseño de Promociones)
-- =====================================================

IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'BodegaPeiranoDBF')
BEGIN
    CREATE DATABASE BodegaPeiranoDBF;
END
GO

USE BodegaPeiranoDBF;
GO

-- =====================================================
-- TABLA: INVENTARIO (TRANSACCIONAL)
-- =====================================================
IF OBJECT_ID('dbo.inventario', 'U') IS NOT NULL
    DROP TABLE dbo.inventario;

CREATE TABLE inventario (
    id_inventario INT IDENTITY(1,1) NOT NULL,
    id_producto INT NOT NULL, -- Referencia lógica a MongoDB
    id_almacen INT NOT NULL,  -- Referencia lógica a MongoDB
    stock_actual DECIMAL(10,2) NOT NULL,
    stock_minimo DECIMAL(10,2) NOT NULL,
    ultima_actualizacion DATETIME NOT NULL DEFAULT GETDATE(),
    estado VARCHAR(10) NOT NULL DEFAULT 'activo',
    CONSTRAINT inventario_pk PRIMARY KEY (id_inventario),
    CONSTRAINT inventario_stock_check CHECK (stock_actual >= 0 AND stock_minimo >= 0)
);
GO

-- =====================================================
-- TABLA: VENTA (TRANSACCIÓN PRINCIPAL)
-- =====================================================
IF OBJECT_ID('dbo.venta', 'U') IS NOT NULL
    DROP TABLE dbo.venta;

CREATE TABLE venta (
    id_venta INT IDENTITY(1,1) NOT NULL,
    fecha_venta DATETIME2 NOT NULL DEFAULT GETDATE(),
    tipo_documento VARCHAR(20) NOT NULL,
    numero_documento VARCHAR(20) NOT NULL,
    estado CHAR(1) NOT NULL DEFAULT 'C', -- C=Completada, A=Anulada
    total DECIMAL(10,2) NOT NULL,
    referencia_transaccion VARCHAR(100) NULL,
    id_cliente VARCHAR(100) NOT NULL, -- Referencia lógica a MongoDB (soporta ObjectId)
    id_almacen INT NOT NULL, -- Referencia lógica a MongoDB
    id_metodo_pago INT NOT NULL, -- Referencia lógica a MongoDB
    CONSTRAINT venta_pk PRIMARY KEY (id_venta),
    CONSTRAINT venta_total_positivo CHECK (total > 0),
    CONSTRAINT venta_estado_check CHECK (estado IN ('C','A')),
    CONSTRAINT venta_tipo_doc_check CHECK (tipo_documento IN ('Boleta', 'Factura', 'Ticket')),
    CONSTRAINT venta_documento_unico UNIQUE (tipo_documento, numero_documento)
);
GO

-- =====================================================
-- TABLA: DETALLE_VENTA
-- =====================================================
IF OBJECT_ID('dbo.detalle_venta', 'U') IS NOT NULL
    DROP TABLE dbo.detalle_venta;

CREATE TABLE detalle_venta (
    id_detalle_venta INT IDENTITY(1,1) NOT NULL,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL, -- Referencia lógica a MongoDB
    cantidad DECIMAL(10,2) NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    descuento DECIMAL(10,2) NULL DEFAULT 0,
    subtotal DECIMAL(10,2) NOT NULL,
    CONSTRAINT detalle_venta_pk PRIMARY KEY (id_detalle_venta),
    CONSTRAINT detalle_cantidad_positiva CHECK (cantidad > 0),
    CONSTRAINT detalle_subtotal_check CHECK (subtotal = (cantidad * precio_unitario) - descuento)
);
GO

-- =====================================================
-- TABLA: PROMOCION (CABECERA REDISEÑADA)
-- =====================================================
IF OBJECT_ID('dbo.promocion', 'U') IS NOT NULL
    DROP TABLE dbo.promocion;

CREATE TABLE promocion (
    id_promocion INT IDENTITY(1,1) NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255) NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    tipo_promocion CHAR(1) NOT NULL, -- 'P' = Porcentaje por Producto, 'K' = Pack/Combo
    descuento_porcentaje DECIMAL(5,2) NULL, -- Ej: 10.00 (para un 10%)
    monto_fijo_pack DECIMAL(10,2) NULL,    -- Si el pack tiene un precio final cerrado
    estado BIT NOT NULL DEFAULT 1,
    CONSTRAINT promocion_pk PRIMARY KEY (id_promocion),
    CONSTRAINT promocion_fechas_check CHECK (fecha_fin > fecha_inicio),
    CONSTRAINT promocion_tipo_check CHECK (tipo_promocion IN ('P', 'K')),
    -- Validación lógica: Si es 'P' debe tener porcentaje, si es 'K' puede tener monto fijo
    CONSTRAINT promocion_valores_check CHECK (
        (tipo_promocion = 'P' AND descuento_porcentaje IS NOT NULL AND monto_fijo_pack IS NULL) OR
        (tipo_promocion = 'K' AND monto_fijo_pack IS NOT NULL)
    )
);
GO

-- =====================================================
-- TABLA: PROMOCION_PRODUCTO (RELACIÓN CON CANTIDAD)
-- =====================================================
IF OBJECT_ID('dbo.promocion_producto', 'U') IS NOT NULL
    DROP TABLE dbo.promocion_producto;

CREATE TABLE promocion_producto (
    id_promocion_producto INT IDENTITY(1,1) NOT NULL,
    id_promocion INT NOT NULL,
    id_producto INT NOT NULL, -- Referencia lógica a MongoDB
    cantidad_requerida INT NOT NULL DEFAULT 1, -- NUEVO: Para armar packs (ej. 2 Gaseosas)
    aplica_descuento_adicional BIT NOT NULL DEFAULT 0,
    CONSTRAINT promocion_producto_pk PRIMARY KEY (id_promocion_producto),
    CONSTRAINT promocion_producto_unico UNIQUE (id_promocion, id_producto),
    CONSTRAINT promocion_producto_cantidad_check CHECK (cantidad_requerida > 0)
);
GO

-- =====================================================
-- INSERCIÓN DE DATOS TRANSACCIONALES (LIMPIOS, SIN DUPLICADOS)
-- =====================================================

-- 1. INVENTARIO (Limpiar primero, luego insertar)
DELETE FROM inventario;
DBCC CHECKIDENT('inventario', RESEED, 0);
INSERT INTO inventario (id_producto, id_almacen, stock_actual, stock_minimo) VALUES
(1, 1, 50.00, 10.00), -- Pisco Quebranta
(2, 1, 40.00, 10.00), -- Pisco Italia
(7, 1, 100.00, 20.00), -- Vino EUMA Tinto
(10, 1, 30.00, 5.00), -- Sangría Tinta
(12, 1, 60.00, 15.00); -- Jarabe Goma
GO

-- 2. VENTAS (Limpiar primero, luego insertar)
DELETE FROM venta;
DBCC CHECKIDENT('venta', RESEED, 0);
INSERT INTO venta (tipo_documento, numero_documento, estado, total, referencia_transaccion, id_cliente, id_almacen, id_metodo_pago) VALUES
('Boleta', 'B001-0001', 'C', 60.00, 'YAPE-123', '1', 1, 2),
('Factura', 'F001-0001', 'C', 120.00, 'TRF-456', '5', 4, 5);
GO

-- 3. DETALLE_VENTA (Limpiar primero, luego insertar)
DELETE FROM detalle_venta;
DBCC CHECKIDENT('detalle_venta', RESEED, 0);
INSERT INTO detalle_venta (id_venta, id_producto, cantidad, precio_unitario, descuento, subtotal) VALUES
(1, 1, 2.00, 30.00, 0.00, 60.00), -- 2 Piscos Quebranta
(2, 6, 1.00, 120.00, 0.00, 120.00); -- 1 Pisco Acholado Galón
GO

-- =====================================================
-- 4. PROMOCIONES (Limpiar primero, luego insertar)
-- =====================================================

DELETE FROM promocion_producto;
DELETE FROM promocion;
DBCC CHECKIDENT('promocion', RESEED, 0);

-- Caso 1: Promoción por Porcentaje ('P')
-- Ej: "Semana del Pisco: 15% de descuento en Piscos Peirano"
INSERT INTO promocion (nombre, descripcion, fecha_inicio, fecha_fin, tipo_promocion, descuento_porcentaje, monto_fijo_pack, estado)
VALUES ('Semana del Pisco', '15% desc en Piscos seleccionados', '2026-07-01', '2026-07-31', 'P', 15.00, NULL, 1);

-- Caso 2: Promoción por Pack/Combo ('K')
-- Ej: "Pack Fiestas Patrias: Pisco + 2 Sangrías + 1 Jarabe por S/ 50.00"
INSERT INTO promocion (nombre, descripcion, fecha_inicio, fecha_fin, tipo_promocion, descuento_porcentaje, monto_fijo_pack, estado)
VALUES ('Pack Fiestas Patrias', 'Pisco + 2 Sangrías + Jarabe', '2026-07-15', '2026-07-30', 'K', NULL, 50.00, 1);
GO

-- 5. PROMOCION_PRODUCTO (Vinculando lógica - sin duplicados)
DELETE FROM promocion_producto;
DBCC CHECKIDENT('promocion_producto', RESEED, 0);

-- Detalle de la Promo 1 (Porcentaje 'P'): Aplica a Piscos individuales
INSERT INTO promocion_producto (id_promocion, id_producto, cantidad_requerida, aplica_descuento_adicional) VALUES
(1, 1, 1, 0), -- Pisco Quebranta
(1, 2, 1, 0), -- Pisco Italia
(1, 3, 1, 0); -- Pisco Acholado

-- Detalle de la Promo 2 (Pack 'K'): Requiere múltiples productos y cantidades
INSERT INTO promocion_producto (id_promocion, id_producto, cantidad_requerida, aplica_descuento_adicional) VALUES
(2, 1, 1, 0), -- 1 Pisco Quebranta (ID 1)
(2, 10, 2, 0), -- 2 Sangrías Tintas (ID 10)
(2, 12, 1, 0); -- 1 Jarabe de Goma (ID 12)
GO

-- Verificar conteo
SELECT 'PROMOCION' AS Tabla, COUNT(*) AS Total FROM promocion
UNION ALL SELECT 'PROMOCION_PRODUCTO', COUNT(*) FROM promocion_producto;
GO

PRINT '✅ Base de datos BodegaPeiranoDBF inicializada correctamente con esquema rediseñado de promociones.';
GO
