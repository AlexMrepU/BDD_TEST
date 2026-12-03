-- ============================================================================================
-- PONTIFICIA UNIVERSIDAD CATÓLICA DEL ECUADOR - SEDE AMBATO
-- Carrera de Sistemas de Información - Bases de Datos I - Cuarto "A" (NRC 7536)
-- Evaluación práctica: normalización e integridad de datos en PostgreSQL
-- VERSIÓN D: Organizadora de eventos CelebraSierra
-- Docente: Ing. Alex Mora. Mg.
-- ============================================================================================
-- CONTEXTO
--   La organizadora CelebraSierra registra en una sola tabla los eventos que contratan sus
--   clientes y cada servicio incluido en ellos.
--
-- TABLA 1: eventos_registro  (tabla principal desnormalizada)
-- Reglas del negocio:
--   - Cada evento se identifica por su código y tiene un solo tipo, fecha, hora de inicio,
--     hora de fin, número de invitados, cliente y salón.
--   - Cada cliente se identifica por su cédula y tiene un solo nombre y correo.
--   - Cada salón se identifica por su código y tiene un solo nombre, capacidad y ciudad.
--   - Cada servicio se identifica por su código y tiene un solo nombre y precio
--     referencial.
--   - Un servicio aparece una sola vez dentro de un mismo evento; para cada servicio del
--     evento se registra cantidad y precio acordado.
--
-- TABLA 2: eventos_salon_perfil  (pista: 4FN)
--   Registra, por cada salón, su equipamiento y los días en que está disponible.
--   El equipamiento de un salón NO depende de los días disponibles: son dos listas
--   independientes. Por eso cada equipamiento aparece repetido con cada día.
--
-- TABLA 3: eventos_oferta  (pista: 5FN)
--   Registra qué servicio puede ofrecerse en qué salón para qué tipo de evento.
--   Regla del negocio: si un salón acepta un tipo de evento, ese salón permite un servicio
--   y ese servicio aplica a ese tipo de evento, entonces el servicio se ofrece en ese salón
--   para ese tipo de evento. Esta tabla de tres columnas puede reconstruirse a partir de
--   tres tablas de dos columnas.
--
-- NO modifique este archivo. Ejecútelo completo en una base de datos nueva y escriba
-- su solución en un archivo aparte.
-- ============================================================================================

DROP TABLE IF EXISTS eventos_registro;
CREATE TABLE eventos_registro (
    codigo_evento VARCHAR(6),
    tipo_evento VARCHAR(20),
    fecha_evento DATE,
    hora_inicio TIME,
    hora_fin TIME,
    num_invitados INTEGER,
    cedula_cliente VARCHAR(10),
    nombres_cliente VARCHAR(80),
    correo_cliente VARCHAR(80),
    codigo_salon VARCHAR(3),
    nombre_salon VARCHAR(60),
    capacidad_salon INTEGER,
    ciudad_salon VARCHAR(40),
    codigo_servicio VARCHAR(4),
    nombre_servicio VARCHAR(60),
    precio_referencial NUMERIC(8,2),
    cantidad INTEGER,
    precio_acordado NUMERIC(10,2)
);

INSERT INTO eventos_registro (codigo_evento, tipo_evento, fecha_evento, hora_inicio, hora_fin, num_invitados, cedula_cliente, nombres_cliente, correo_cliente, codigo_salon, nombre_salon, capacidad_salon, ciudad_salon, codigo_servicio, nombre_servicio, precio_referencial, cantidad, precio_acordado) VALUES
    ('EV-001', 'Boda', '2026-10-03', '14:00:00', '23:00:00', 180, '1810000008', 'Gustavo Adolfo Nunez', 'gustavo.nunez@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV01', 'Catering por persona', 18.5, 180, 3163.5),
    ('EV-001', 'Boda', '2026-10-03', '14:00:00', '23:00:00', 180, '1810000008', 'Gustavo Adolfo Nunez', 'gustavo.nunez@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV02', 'Musica DJ', 350.0, 1, 315.0),
    ('EV-001', 'Boda', '2026-10-03', '14:00:00', '23:00:00', 180, '1810000008', 'Gustavo Adolfo Nunez', 'gustavo.nunez@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV04', 'Fotografia y video', 600.0, 1, 540.0),
    ('EV-002', 'Graduacion', '2026-10-10', '19:00:00', '23:30:00', 120, '1810040012', 'Veronica Elizabeth Haro', 'veronica.haro@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV01', 'Catering por persona', 18.5, 120, 1998.0),
    ('EV-002', 'Graduacion', '2026-10-10', '19:00:00', '23:30:00', 120, '1810040012', 'Veronica Elizabeth Haro', 'veronica.haro@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV02', 'Musica DJ', 350.0, 1, 350.0),
    ('EV-002', 'Graduacion', '2026-10-10', '19:00:00', '23:30:00', 120, '1810040012', 'Veronica Elizabeth Haro', 'veronica.haro@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV04', 'Fotografia y video', 600.0, 1, 600.0),
    ('EV-003', 'Cumpleanos', '2026-10-17', '12:00:00', '17:00:00', 60, '1810120038', 'Rosa Amelia Tite', 'rosa.tite@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV01', 'Catering por persona', 18.5, 60, 1054.5),
    ('EV-003', 'Cumpleanos', '2026-10-17', '12:00:00', '17:00:00', 60, '1810120038', 'Rosa Amelia Tite', 'rosa.tite@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV02', 'Musica DJ', 350.0, 1, 350.0),
    ('EV-003', 'Cumpleanos', '2026-10-17', '12:00:00', '17:00:00', 60, '1810120038', 'Rosa Amelia Tite', 'rosa.tite@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV05', 'Animacion infantil', 180.0, 1, 171.0),
    ('EV-004', 'Corporativo', '2026-10-24', '09:00:00', '15:00:00', 200, '1810080026', 'Jaime Rodrigo Salazar', 'jaime.salazar@gmail.com', 'SL3', 'Hacienda La Cienega', 300, 'Latacunga', 'SV01', 'Catering por persona', 18.5, 200, 3700.0),
    ('EV-004', 'Corporativo', '2026-10-24', '09:00:00', '15:00:00', 200, '1810080026', 'Jaime Rodrigo Salazar', 'jaime.salazar@gmail.com', 'SL3', 'Hacienda La Cienega', 300, 'Latacunga', 'SV04', 'Fotografia y video', 600.0, 1, 600.0),
    ('EV-005', 'Boda', '2026-11-07', '13:00:00', '22:00:00', 140, '1810160042', 'Fabian Alonso Medina', 'fabian.medina@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV01', 'Catering por persona', 18.5, 140, 2590.0),
    ('EV-005', 'Boda', '2026-11-07', '13:00:00', '22:00:00', 140, '1810160042', 'Fabian Alonso Medina', 'fabian.medina@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV02', 'Musica DJ', 350.0, 1, 315.0),
    ('EV-005', 'Boda', '2026-11-07', '13:00:00', '22:00:00', 140, '1810160042', 'Fabian Alonso Medina', 'fabian.medina@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV03', 'Decoracion floral', 420.0, 1, 420.0),
    ('EV-006', 'Corporativo', '2026-11-14', '08:30:00', '13:00:00', 90, '1810080026', 'Jaime Rodrigo Salazar', 'jaime.salazar@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV01', 'Catering por persona', 18.5, 90, 1665.0),
    ('EV-006', 'Corporativo', '2026-11-14', '08:30:00', '13:00:00', 90, '1810080026', 'Jaime Rodrigo Salazar', 'jaime.salazar@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV04', 'Fotografia y video', 600.0, 1, 600.0),
    ('EV-007', 'Boda', '2026-11-21', '15:00:00', '23:59:00', 260, '1810200053', 'Karla Dayana Carrasco', 'karla.carrasco@gmail.com', 'SL3', 'Hacienda La Cienega', 300, 'Latacunga', 'SV01', 'Catering por persona', 18.5, 260, 4329.0),
    ('EV-007', 'Boda', '2026-11-21', '15:00:00', '23:59:00', 260, '1810200053', 'Karla Dayana Carrasco', 'karla.carrasco@gmail.com', 'SL3', 'Hacienda La Cienega', 300, 'Latacunga', 'SV03', 'Decoracion floral', 420.0, 1, 378.0),
    ('EV-007', 'Boda', '2026-11-21', '15:00:00', '23:59:00', 260, '1810200053', 'Karla Dayana Carrasco', 'karla.carrasco@gmail.com', 'SL3', 'Hacienda La Cienega', 300, 'Latacunga', 'SV04', 'Fotografia y video', 600.0, 1, 570.0),
    ('EV-008', 'Cumpleanos', '2026-11-28', '15:00:00', '19:00:00', 45, '1810040012', 'Veronica Elizabeth Haro', 'veronica.haro@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV01', 'Catering por persona', 18.5, 45, 749.25),
    ('EV-008', 'Cumpleanos', '2026-11-28', '15:00:00', '19:00:00', 45, '1810040012', 'Veronica Elizabeth Haro', 'veronica.haro@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV02', 'Musica DJ', 350.0, 1, 315.0),
    ('EV-008', 'Cumpleanos', '2026-11-28', '15:00:00', '19:00:00', 45, '1810040012', 'Veronica Elizabeth Haro', 'veronica.haro@gmail.com', 'SL2', 'Quinta El Rosal', 150, 'Pillaro', 'SV05', 'Animacion infantil', 180.0, 1, 171.0),
    ('EV-009', 'Graduacion', '2026-12-04', '18:30:00', '23:00:00', 150, '1810200053', 'Karla Dayana Carrasco', 'karla.carrasco@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV01', 'Catering por persona', 18.5, 150, 2497.5),
    ('EV-009', 'Graduacion', '2026-12-04', '18:30:00', '23:00:00', 150, '1810200053', 'Karla Dayana Carrasco', 'karla.carrasco@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV02', 'Musica DJ', 350.0, 1, 332.5),
    ('EV-009', 'Graduacion', '2026-12-04', '18:30:00', '23:00:00', 150, '1810200053', 'Karla Dayana Carrasco', 'karla.carrasco@gmail.com', 'SL1', 'Salon Los Andes', 250, 'Ambato', 'SV04', 'Fotografia y video', 600.0, 1, 540.0);

DROP TABLE IF EXISTS eventos_salon_perfil;
CREATE TABLE eventos_salon_perfil (
    codigo_salon VARCHAR(3),
    equipamiento VARCHAR(40),
    dia_disponible VARCHAR(12)
);

INSERT INTO eventos_salon_perfil (codigo_salon, equipamiento, dia_disponible) VALUES
    ('SL1', 'Pista de baile', 'Viernes'),
    ('SL1', 'Pista de baile', 'Sabado'),
    ('SL1', 'Proyector', 'Viernes'),
    ('SL1', 'Proyector', 'Sabado'),
    ('SL2', 'Jardin', 'Sabado'),
    ('SL2', 'Jardin', 'Domingo'),
    ('SL2', 'Jardin', 'Viernes'),
    ('SL2', 'Pista de baile', 'Sabado'),
    ('SL2', 'Pista de baile', 'Domingo'),
    ('SL2', 'Pista de baile', 'Viernes'),
    ('SL3', 'Escenario', 'Viernes'),
    ('SL3', 'Escenario', 'Sabado'),
    ('SL3', 'Escenario', 'Domingo');

DROP TABLE IF EXISTS eventos_oferta;
CREATE TABLE eventos_oferta (
    codigo_salon VARCHAR(3),
    tipo_evento VARCHAR(20),
    codigo_servicio VARCHAR(4)
);

INSERT INTO eventos_oferta (codigo_salon, tipo_evento, codigo_servicio) VALUES
    ('SL1', 'Boda', 'SV01'),
    ('SL1', 'Boda', 'SV02'),
    ('SL1', 'Boda', 'SV04'),
    ('SL1', 'Corporativo', 'SV01'),
    ('SL1', 'Corporativo', 'SV04'),
    ('SL1', 'Graduacion', 'SV01'),
    ('SL1', 'Graduacion', 'SV02'),
    ('SL1', 'Graduacion', 'SV04'),
    ('SL2', 'Boda', 'SV01'),
    ('SL2', 'Boda', 'SV02'),
    ('SL2', 'Boda', 'SV03'),
    ('SL2', 'Cumpleanos', 'SV01'),
    ('SL2', 'Cumpleanos', 'SV02'),
    ('SL2', 'Cumpleanos', 'SV05'),
    ('SL3', 'Boda', 'SV01'),
    ('SL3', 'Boda', 'SV03'),
    ('SL3', 'Boda', 'SV04'),
    ('SL3', 'Corporativo', 'SV01'),
    ('SL3', 'Corporativo', 'SV04');
