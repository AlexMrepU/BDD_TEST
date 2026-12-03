-- ============================================================================================
-- PONTIFICIA UNIVERSIDAD CATÓLICA DEL ECUADOR - SEDE AMBATO
-- Carrera de Sistemas de Información - Bases de Datos I - Cuarto "A" (NRC 7536)
-- Evaluación práctica: normalización e integridad de datos en PostgreSQL
-- VERSIÓN C: Alquiler de vehículos RutaAndina
-- Docente: Ing. Alex Mora. Mg.
-- ============================================================================================
-- CONTEXTO
--   La empresa RutaAndina alquila vehículos en tres agencias de la Sierra centro y registra
--   todos sus alquileres en una sola tabla.
--
-- TABLA 1: alquiler_registro  (tabla principal desnormalizada)
-- Reglas del negocio:
--   - Cada cliente se identifica por su cédula y tiene un solo nombre y correo.
--   - Cada vehículo se identifica por su placa y tiene una sola marca, modelo, año,
--     categoría y agencia a la que pertenece.
--   - Cada categoría se identifica por su código y tiene un solo nombre y una sola tarifa
--     diaria.
--   - Cada agencia se identifica por su código y tiene un solo nombre y ciudad.
--   - Un vehículo no puede salir dos veces en la misma fecha de retiro; cada alquiler
--     registra cliente, fecha de retiro, fecha de devolución, kilometraje de salida y
--     kilometraje de llegada.
--
-- TABLA 2: alquiler_agencia_perfil  (pista: 4FN)
--   Registra, por cada agencia, sus teléfonos y los servicios adicionales que ofrece.
--   Los teléfonos de una agencia NO dependen de sus servicios adicionales: son dos listas
--   independientes. Por eso cada teléfono aparece repetido con cada servicio.
--
-- TABLA 3: alquiler_convenio  (pista: 5FN)
--   Registra con qué aseguradora trabaja cada agencia para cada categoría de vehículo.
--   Regla del negocio: si una agencia trabaja con una aseguradora, esa agencia ofrece una
--   categoría y esa aseguradora cubre esa categoría, entonces la agencia asegura esa
--   categoría con esa aseguradora. Esta tabla de tres columnas puede reconstruirse a partir
--   de tres tablas de dos columnas.
--
-- NO modifique este archivo. Ejecútelo completo en una base de datos nueva y escriba
-- su solución en un archivo aparte.
-- ============================================================================================

DROP TABLE IF EXISTS alquiler_registro;
CREATE TABLE alquiler_registro (
    cedula_cliente VARCHAR(10),
    nombres_cliente VARCHAR(80),
    correo_cliente VARCHAR(80),
    placa VARCHAR(8),
    marca VARCHAR(30),
    modelo VARCHAR(30),
    anio_vehiculo INTEGER,
    codigo_categoria VARCHAR(3),
    nombre_categoria VARCHAR(40),
    tarifa_diaria NUMERIC(6,2),
    codigo_agencia VARCHAR(3),
    nombre_agencia VARCHAR(60),
    ciudad_agencia VARCHAR(40),
    fecha_retiro DATE,
    fecha_devolucion DATE,
    km_salida INTEGER,
    km_llegada INTEGER
);

INSERT INTO alquiler_registro (cedula_cliente, nombres_cliente, correo_cliente, placa, marca, modelo, anio_vehiculo, codigo_categoria, nombre_categoria, tarifa_diaria, codigo_agencia, nombre_agencia, ciudad_agencia, fecha_retiro, fecha_devolucion, km_salida, km_llegada) VALUES
    ('1810050037', 'Silvia Paola Zurita', 'silvia.zurita@yahoo.com', 'TBC-5678', 'Kia', 'Picanto', 2022, 'ECO', 'Economico', 35.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-08', '2026-07-12', 25961, 26397),
    ('1810050037', 'Silvia Paola Zurita', 'silvia.zurita@yahoo.com', 'TBC-5678', 'Kia', 'Picanto', 2022, 'ECO', 'Economico', 35.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-13', '2026-07-16', 26413, 27175),
    ('1810350213', 'Monica Alexandra Barona', 'monica.barona@yahoo.com', 'TBC-5678', 'Kia', 'Picanto', 2022, 'ECO', 'Economico', 35.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-22', '2026-07-28', 27198, 27485),
    ('1810250157', 'Diana Carolina Jordan', 'diana.jordan@yahoo.com', 'TBC-5678', 'Kia', 'Picanto', 2022, 'ECO', 'Economico', 35.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-08-03', '2026-08-08', 27514, 28306),
    ('1810300184', 'Ramiro Ernesto Paredes', 'ramiro.paredes@yahoo.com', 'HBE-1357', 'Hyundai', 'Tucson', 2022, 'SUV', 'SUV familiar', 65.0, 'AG3', 'RutaAndina Riobamba', 'Riobamba', '2026-07-15', '2026-07-18', 30284, 30972),
    ('1810250157', 'Diana Carolina Jordan', 'diana.jordan@yahoo.com', 'HBE-1357', 'Hyundai', 'Tucson', 2022, 'SUV', 'SUV familiar', 65.0, 'AG3', 'RutaAndina Riobamba', 'Riobamba', '2026-07-19', '2026-07-20', 30996, 31535),
    ('1810200129', 'Wilson Geovanny Quispe', 'wilson.quispe@yahoo.com', 'HBE-1357', 'Hyundai', 'Tucson', 2022, 'SUV', 'SUV familiar', 65.0, 'AG3', 'RutaAndina Riobamba', 'Riobamba', '2026-07-28', '2026-07-31', 31543, 32095),
    ('1810200129', 'Wilson Geovanny Quispe', 'wilson.quispe@yahoo.com', 'HBE-1357', 'Hyundai', 'Tucson', 2022, 'SUV', 'SUV familiar', 65.0, 'AG3', 'RutaAndina Riobamba', 'Riobamba', '2026-08-02', '2026-08-07', 32125, 32365),
    ('1810150092', 'Natalia Belen Espin', 'natalia.espin@yahoo.com', 'TCF-9753', 'Toyota', 'Hilux', 2021, 'CAM', 'Camioneta doble cabina', 75.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-11', '2026-07-12', 33172, 33618),
    ('1810250157', 'Diana Carolina Jordan', 'diana.jordan@yahoo.com', 'TCF-9753', 'Toyota', 'Hilux', 2021, 'CAM', 'Camioneta doble cabina', 75.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-16', '2026-07-18', 33646, 34459),
    ('1810300184', 'Ramiro Ernesto Paredes', 'ramiro.paredes@yahoo.com', 'TCF-9753', 'Toyota', 'Hilux', 2021, 'CAM', 'Camioneta doble cabina', 75.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-23', '2026-07-27', 34479, 35236),
    ('1810200129', 'Wilson Geovanny Quispe', 'wilson.quispe@yahoo.com', 'HCG-8642', 'Mazda', 'BT-50', 2023, 'CAM', 'Camioneta doble cabina', 75.0, 'AG3', 'RutaAndina Riobamba', 'Riobamba', '2026-07-10', '2026-07-11', 46389, 47276),
    ('1810300184', 'Ramiro Ernesto Paredes', 'ramiro.paredes@yahoo.com', 'HCG-8642', 'Mazda', 'BT-50', 2023, 'CAM', 'Camioneta doble cabina', 75.0, 'AG3', 'RutaAndina Riobamba', 'Riobamba', '2026-07-19', '2026-07-24', 47287, 47891),
    ('1810350213', 'Monica Alexandra Barona', 'monica.barona@yahoo.com', 'HCG-8642', 'Mazda', 'BT-50', 2023, 'CAM', 'Camioneta doble cabina', 75.0, 'AG3', 'RutaAndina Riobamba', 'Riobamba', '2026-07-31', '2026-08-01', 47916, 48813),
    ('1810250157', 'Diana Carolina Jordan', 'diana.jordan@yahoo.com', 'TDJ-3344', 'Suzuki', 'Swift', 2023, 'ECO', 'Economico', 35.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-10', '2026-07-13', 49909, 50566),
    ('1810000008', 'Hector Ramiro Gavilanes', 'hector.gavilanes@yahoo.com', 'TDJ-3344', 'Suzuki', 'Swift', 2023, 'ECO', 'Economico', 35.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-21', '2026-07-25', 50587, 51095),
    ('1810100063', 'Oscar Mauricio Pilco', 'oscar.pilco@yahoo.com', 'TDJ-3344', 'Suzuki', 'Swift', 2023, 'ECO', 'Economico', 35.0, 'AG2', 'RutaAndina Latacunga', 'Latacunga', '2026-07-31', '2026-08-05', 51119, 51532),
    ('1810350213', 'Monica Alexandra Barona', 'monica.barona@yahoo.com', 'PBA-1234', 'Chevrolet', 'Aveo', 2021, 'ECO', 'Economico', 35.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-07-17', '2026-07-20', 52377, 53186),
    ('1810200129', 'Wilson Geovanny Quispe', 'wilson.quispe@yahoo.com', 'PBA-1234', 'Chevrolet', 'Aveo', 2021, 'ECO', 'Economico', 35.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-07-27', '2026-07-31', 53206, 53515),
    ('1810250157', 'Diana Carolina Jordan', 'diana.jordan@yahoo.com', 'PBA-1234', 'Chevrolet', 'Aveo', 2021, 'ECO', 'Economico', 35.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-08-02', '2026-08-08', 53536, 53905),
    ('1810100063', 'Oscar Mauricio Pilco', 'oscar.pilco@yahoo.com', 'PBA-1234', 'Chevrolet', 'Aveo', 2021, 'ECO', 'Economico', 35.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-08-14', '2026-08-18', 53905, 54469),
    ('1810350213', 'Monica Alexandra Barona', 'monica.barona@yahoo.com', 'PCD-2468', 'Toyota', 'RAV4', 2023, 'SUV', 'SUV familiar', 65.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-07-12', '2026-07-18', 56434, 57176),
    ('1810050037', 'Silvia Paola Zurita', 'silvia.zurita@yahoo.com', 'PCD-2468', 'Toyota', 'RAV4', 2023, 'SUV', 'SUV familiar', 65.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-07-20', '2026-07-22', 57203, 57418),
    ('1810350213', 'Monica Alexandra Barona', 'monica.barona@yahoo.com', 'PCD-2468', 'Toyota', 'RAV4', 2023, 'SUV', 'SUV familiar', 65.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-07-30', '2026-07-31', 57421, 58248),
    ('1810050037', 'Silvia Paola Zurita', 'silvia.zurita@yahoo.com', 'PDH-1122', 'Chevrolet', 'D-Max', 2024, 'CAM', 'Camioneta doble cabina', 75.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-07-17', '2026-07-19', 57720, 58365),
    ('1810000008', 'Hector Ramiro Gavilanes', 'hector.gavilanes@yahoo.com', 'PCD-2468', 'Toyota', 'RAV4', 2023, 'SUV', 'SUV familiar', 65.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-08-01', '2026-08-03', 58250, 58862),
    ('1810250157', 'Diana Carolina Jordan', 'diana.jordan@yahoo.com', 'PDH-1122', 'Chevrolet', 'D-Max', 2024, 'CAM', 'Camioneta doble cabina', 75.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-07-27', '2026-07-30', 58373, 58990),
    ('1810250157', 'Diana Carolina Jordan', 'diana.jordan@yahoo.com', 'PDH-1122', 'Chevrolet', 'D-Max', 2024, 'CAM', 'Camioneta doble cabina', 75.0, 'AG1', 'RutaAndina Ambato', 'Ambato', '2026-08-05', '2026-08-07', 58992, 59220);

DROP TABLE IF EXISTS alquiler_agencia_perfil;
CREATE TABLE alquiler_agencia_perfil (
    codigo_agencia VARCHAR(3),
    telefono VARCHAR(10),
    servicio_adicional VARCHAR(40)
);

INSERT INTO alquiler_agencia_perfil (codigo_agencia, telefono, servicio_adicional) VALUES
    ('AG1', '032421100', 'GPS'),
    ('AG1', '032421100', 'Silla para bebe'),
    ('AG1', '032421100', 'Conductor adicional'),
    ('AG1', '0991122334', 'GPS'),
    ('AG1', '0991122334', 'Silla para bebe'),
    ('AG1', '0991122334', 'Conductor adicional'),
    ('AG2', '032810200', 'GPS'),
    ('AG2', '032810200', 'Entrega a domicilio'),
    ('AG3', '032960300', 'Silla para bebe'),
    ('AG3', '032960300', 'Conductor adicional'),
    ('AG3', '0987766554', 'Silla para bebe'),
    ('AG3', '0987766554', 'Conductor adicional');

DROP TABLE IF EXISTS alquiler_convenio;
CREATE TABLE alquiler_convenio (
    codigo_agencia VARCHAR(3),
    aseguradora VARCHAR(40),
    codigo_categoria VARCHAR(3)
);

INSERT INTO alquiler_convenio (codigo_agencia, aseguradora, codigo_categoria) VALUES
    ('AG1', 'Aseguradora Andina', 'ECO'),
    ('AG1', 'Aseguradora Andina', 'SUV'),
    ('AG1', 'Seguros del Pacifico', 'CAM'),
    ('AG1', 'Seguros del Pacifico', 'ECO'),
    ('AG1', 'Seguros del Pacifico', 'SUV'),
    ('AG2', 'Aseguradora Andina', 'ECO'),
    ('AG2', 'Proteccion Total', 'CAM'),
    ('AG2', 'Proteccion Total', 'ECO'),
    ('AG3', 'Proteccion Total', 'CAM'),
    ('AG3', 'Seguros del Pacifico', 'CAM'),
    ('AG3', 'Seguros del Pacifico', 'SUV');
