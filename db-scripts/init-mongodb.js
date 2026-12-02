// =====================================================
// SCRIPT DE INICIALIZACIÓN MONGODB - BODEGA PEIRANO
// =====================================================

const db = db.getSiblingDB('BodegaPeiranoDB');

db.ubigeo.deleteMany({}); db.categoria.deleteMany({}); db.producto.deleteMany({});
db.cliente.deleteMany({}); db.almacen.deleteMany({}); db.metodo_pago.deleteMany({});

const ahora = new Date();

// UBIGEO
db.ubigeo.insertMany([
    { _id: "150101", distrito: "Lima", provincia: "Lima", departamento: "Lima" },
    { _id: "150102", distrito: "Asia", provincia: "Cañete", departamento: "Lima" },
    { _id: "150103", distrito: "Chilca", provincia: "Cañete", departamento: "Lima" },
    { _id: "150401", distrito: "Trujillo", provincia: "Trujillo", departamento: "La Libertad" }
]);

// CATEGORIA
db.categoria.insertMany([
    { _id: 1, nombre: "Pisco", descripcion: "Destilados de uva", codigo_categoria: "PIS", estado: true, fecha_creacion: ahora },
    { _id: 2, nombre: "Vino", descripcion: "Vinos tintos, blancos y semisecos", codigo_categoria: "VIN", estado: true, fecha_creacion: ahora },
    { _id: 3, nombre: "Sangría", descripcion: "Bebidas a base de vino y frutas", codigo_categoria: "SAN", estado: true, fecha_creacion: ahora },
    { _id: 4, nombre: "Jarabes", descripcion: "Jarabes para coctelería", codigo_categoria: "JAR", estado: true, fecha_creacion: ahora }
]);

// PRODUCTO (10 registros)
db.producto.insertMany([
    { _id: 1, nombre: "PISCO QUEBRANTA 750ml", descripcion: "Pisco puro", codigo_barras_sku: "P-001", unidad_medida: "750ml", precio_unitario: 30.00, id_categoria: 1, estado: true, fecha_creacion: ahora },
    { _id: 2, nombre: "PISCO ITALIA 750ml", descripcion: "Pisco puro", codigo_barras_sku: "P-002", unidad_medida: "750ml", precio_unitario: 32.00, id_categoria: 1, estado: true, fecha_creacion: ahora },
    { _id: 3, nombre: "PISCO ACHOLADO 750ml", descripcion: "Pisco acholado", codigo_barras_sku: "P-003", unidad_medida: "750ml", precio_unitario: 28.00, id_categoria: 1, estado: true, fecha_creacion: ahora },
    { _id: 4, nombre: "PISCO QUEBRANTA GALON", descripcion: "Galón", codigo_barras_sku: "P-004", unidad_medida: "Galon", precio_unitario: 120.00, id_categoria: 1, estado: true, fecha_creacion: ahora },
    { _id: 5, nombre: "PISCO ITALIA GALON", descripcion: "Galón", codigo_barras_sku: "P-005", unidad_medida: "Galon", precio_unitario: 125.00, id_categoria: 1, estado: true, fecha_creacion: ahora },
    { _id: 6, nombre: "VINO EUMA TINTO SECO", descripcion: "Vino", codigo_barras_sku: "V-001", unidad_medida: "750ml", precio_unitario: 22.00, id_categoria: 2, estado: true, fecha_creacion: ahora },
    { _id: 7, nombre: "VINO EUMA TINTO SEMISECO", descripcion: "Vino", codigo_barras_sku: "V-002", unidad_medida: "750ml", precio_unitario: 22.00, id_categoria: 2, estado: true, fecha_creacion: ahora },
    { _id: 8, nombre: "VINO EUMA BLANCO", descripcion: "Vino", codigo_barras_sku: "V-003", unidad_medida: "750ml", precio_unitario: 20.00, id_categoria: 2, estado: true, fecha_creacion: ahora },
    { _id: 9, nombre: "SANGRIA TINTA 1L", descripcion: "Sangría", codigo_barras_sku: "S-001", unidad_medida: "1L", precio_unitario: 12.00, id_categoria: 3, estado: true, fecha_creacion: ahora },
    { _id: 10, nombre: "JARABE GOMA 750ml", descripcion: "Jarabe", codigo_barras_sku: "J-001", unidad_medida: "750ml", precio_unitario: 7.50, id_categoria: 4, estado: true, fecha_creacion: ahora }
]);

// CLIENTE (10 registros)
db.cliente.insertMany([
    { _id: 1, tipo_documento: 'DNI', numero_documento: '72145678', nombre: 'Sebastian', apellido: 'Alvarez', correo: 'seba@mail.com', telefono: '987654321', ubigeo_id: '150101', estado: true, fecha_creacion: ahora },
    { _id: 2, tipo_documento: 'DNI', numero_documento: '45678912', nombre: 'Angel', apellido: 'Perez', correo: 'angel@mail.com', telefono: '999888777', ubigeo_id: '150102', estado: true, fecha_creacion: ahora },
    { _id: 3, tipo_documento: 'CE', numero_documento: '00123456', nombre: 'Valeriano', apellido: 'Gomez', correo: 'vale@mail.com', telefono: '912345678', ubigeo_id: '150103', estado: true, fecha_creacion: ahora },
    { _id: 4, tipo_documento: 'DNI', numero_documento: '12345678', nombre: 'Maria', apellido: 'Sosa', correo: 'maria@mail.com', telefono: '955444333', ubigeo_id: '150101', estado: false, fecha_creacion: ahora },
    { _id: 5, tipo_documento: 'RUC', numero_documento: '20123456789', nombre: 'Distribuidora Asia', apellido: 'SAC', correo: 'ventas@asia.pe', telefono: '944333222', ubigeo_id: '150102', estado: true, fecha_creacion: ahora },
    { _id: 6, tipo_documento: 'RUC', numero_documento: '20987654321', nombre: 'Restaurante El Sol', apellido: 'EIRL', correo: 'admin@elsol.pe', telefono: '911222333', ubigeo_id: '150401', estado: true, fecha_creacion: ahora },
    { _id: 7, tipo_documento: 'DNI', numero_documento: '87654321', nombre: 'Carlos', apellido: 'Peirano', correo: 'carlos@mail.com', telefono: '900111222', ubigeo_id: '150103', estado: false, fecha_creacion: ahora },
    { _id: 8, tipo_documento: 'CE', numero_documento: '00987654', nombre: 'Lucia', apellido: 'Rossi', correo: 'lucia@mail.com', telefono: '933444555', ubigeo_id: '150101', estado: true, fecha_creacion: ahora },
    { _id: 9, tipo_documento: 'DNI', numero_documento: '44556677', nombre: 'Mariory', apellido: 'Valeriano', correo: 'mariory@mail.com', telefono: '966777888', ubigeo_id: '150102', estado: true, fecha_creacion: ahora },
    { _id: 10, tipo_documento: 'RUC', numero_documento: '20554433221', nombre: 'Bodega Valle Grande', apellido: 'SAC', correo: 'contacto@vallegrande.pe', telefono: '922333444', ubigeo_id: '150103', estado: true, fecha_creacion: ahora }
]);

// ALMACEN (10 registros, 10 campos)
db.almacen.insertMany([
    { _id: 1, nombre: "Bodega Principal - Asia", ubicacion: "Av. Principal 123", telefono: "987654321", responsable: "Sebastian Alvarez", codigo_almacen: "ALM-001", tipo_producto: "Pisco", cantidad_botellas: 500, estado: "Activo", ubigeo_id: "150102", fecha_creacion: ahora },
    { _id: 2, nombre: "Bodega de Valle Grande", ubicacion: "Valle Grande", telefono: "963258741", responsable: "Mariory Valeriano de la Cruz", codigo_almacen: "BOD-011", tipo_producto: "Vinos", cantidad_botellas: 14, estado: "Activo", ubigeo_id: "150102", fecha_creacion: ahora },
    { _id: 3, nombre: "Bodega Costa Azul", ubicacion: "Panamericana Sur", telefono: "987654322", responsable: "Angel Perez", codigo_almacen: "ALM-002", tipo_producto: "Vinos", cantidad_botellas: 420, estado: "Activo", ubigeo_id: "150103", fecha_creacion: ahora },
    { _id: 4, nombre: "Bodega Norteña", ubicacion: "Industrial Mz A", telefono: "987654323", responsable: "Valeriano Gomez", codigo_almacen: "ALM-003", tipo_producto: "Licores", cantidad_botellas: 360, estado: "Activo", ubigeo_id: "150401", fecha_creacion: ahora },
    { _id: 5, nombre: "Almacén Central Lima", ubicacion: "San Isidro 321", telefono: "987654324", responsable: "Maria Sosa", codigo_almacen: "ALM-004", tipo_producto: "Cervezas", cantidad_botellas: 610, estado: "Activo", ubigeo_id: "150101", fecha_creacion: ahora },
    { _id: 6, nombre: "Bodega Barranco", ubicacion: "Ayacucho 202", telefono: "987654336", responsable: "Pedro Luna", codigo_almacen: "BOD-111", tipo_producto: "Pisco", cantidad_botellas: 310, estado: "Inactivo", ubigeo_id: "150102", fecha_creacion: ahora },
    { _id: 7, nombre: "Bodega Magdalena", ubicacion: "Av Brasil 707", telefono: "987654341", responsable: "Carla Torres", codigo_almacen: "BOD-116", tipo_producto: "Vinos", cantidad_botellas: 420, estado: "Inactivo", ubigeo_id: "150103", fecha_creacion: ahora },
    { _id: 8, nombre: "Bodega Rimac", ubicacion: "Av Abancay 808", telefono: "987654342", responsable: "Victor Salas", codigo_almacen: "BOD-117", tipo_producto: "Licores", cantidad_botellas: 360, estado: "Inactivo", ubigeo_id: "150401", fecha_creacion: ahora },
    { _id: 9, nombre: "Bodega Chorrillos", ubicacion: "Av Huaylas 909", telefono: "987654343", responsable: "Patricia Rios", codigo_almacen: "BOD-118", tipo_producto: "Cervezas", cantidad_botellas: 540, estado: "Inactivo", ubigeo_id: "150101", fecha_creacion: ahora },
    { _id: 10, nombre: "Bodega San Miguel", ubicacion: "Av La Marina 111", telefono: "987654344", responsable: "Andres Vega", codigo_almacen: "BOD-119", tipo_producto: "Pisco", cantidad_botellas: 290, estado: "Inactivo", ubigeo_id: "150102", fecha_creacion: ahora }
]);

// METODO_PAGO
db.metodo_pago.insertMany([
    { _id: 1, nombre: 'Efectivo', es_electronico: false, estado: true },
    { _id: 2, nombre: 'Yape', es_electronico: true, estado: true },
    { _id: 3, nombre: 'Plin', es_electronico: true, estado: true },
    { _id: 4, nombre: 'Tarjeta Visa', es_electronico: true, estado: true },
    { _id: 5, nombre: 'Transferencia BCP', es_electronico: true, estado: true }
]);

print("✅ MongoDB: Datos maestros ampliados de Bodega Peirano inicializados con éxito.");
