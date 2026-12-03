-- ============================================================================================
-- PONTIFICIA UNIVERSIDAD CATÓLICA DEL ECUADOR - SEDE AMBATO
-- Carrera de Sistemas de Información - Bases de Datos I - Cuarto "A" (NRC 7536)
-- Evaluación práctica: normalización e integridad de datos en PostgreSQL
-- VERSIÓN B: Gimnasio Energía Total
-- Docente: Ing. Alex Mora. Mg.
-- ============================================================================================
-- CONTEXTO
--   El gimnasio Energía Total guarda en una sola tabla las inscripciones de sus socios a
--   las clases grupales que se dictan en sus sedes.
--
-- TABLA 1: gimnasio_registro  (tabla principal desnormalizada)
-- Reglas del negocio:
--   - Cada socio se identifica por su cédula y tiene un solo nombre, correo y fecha de
--     nacimiento.
--   - Cada clase se identifica por su código y tiene un solo nombre, disciplina, día de la
--     semana, hora de inicio, hora de fin y cupo máximo.
--   - Cada clase la dirige un solo entrenador y se dicta en una sola sede.
--   - Cada entrenador se identifica por su cédula y tiene un solo nombre y correo.
--   - Cada sede se identifica por su código y tiene un solo nombre y ciudad.
--   - Un socio se inscribe una sola vez en una misma clase; la inscripción registra fecha,
--     valor mensual y estado (ACTIVA, SUSPENDIDA o FINALIZADA).
--
-- TABLA 2: gimnasio_entrenador_perfil  (pista: 4FN)
--   Registra, por cada entrenador, sus certificaciones y los turnos en que puede trabajar.
--   Las certificaciones de un entrenador NO dependen de sus turnos: son dos listas
--   independientes. Por eso cada certificación aparece repetida con cada turno.
--
-- TABLA 3: gimnasio_oferta  (pista: 5FN)
--   Registra qué entrenador puede dirigir qué disciplina en qué sede.
--   Regla del negocio: si un entrenador domina una disciplina, ese entrenador trabaja en
--   una sede y esa disciplina se ofrece en esa sede, entonces el entrenador puede dirigir
--   esa disciplina en esa sede. Esta tabla de tres columnas puede reconstruirse a partir de
--   tres tablas de dos columnas.
--
-- NO modifique este archivo. Ejecútelo completo en una base de datos nueva y escriba
-- su solución en un archivo aparte.
-- ============================================================================================

DROP TABLE IF EXISTS gimnasio_registro;
CREATE TABLE gimnasio_registro (
    cedula_socio VARCHAR(10),
    nombres_socio VARCHAR(80),
    correo_socio VARCHAR(80),
    fecha_nac_socio DATE,
    codigo_clase VARCHAR(10),
    nombre_clase VARCHAR(60),
    disciplina VARCHAR(20),
    dia_semana VARCHAR(12),
    hora_inicio TIME,
    hora_fin TIME,
    cupo_maximo INTEGER,
    cedula_entrenador VARCHAR(10),
    nombres_entrenador VARCHAR(80),
    correo_entrenador VARCHAR(80),
    codigo_sede VARCHAR(5),
    nombre_sede VARCHAR(60),
    ciudad_sede VARCHAR(40),
    fecha_inscripcion DATE,
    valor_mensual NUMERIC(6,2),
    estado_inscripcion VARCHAR(12)
);

INSERT INTO gimnasio_registro (cedula_socio, nombres_socio, correo_socio, fecha_nac_socio, codigo_clase, nombre_clase, disciplina, dia_semana, hora_inicio, hora_fin, cupo_maximo, cedula_entrenador, nombres_entrenador, correo_entrenador, codigo_sede, nombre_sede, ciudad_sede, fecha_inscripcion, valor_mensual, estado_inscripcion) VALUES
    ('1810000008', 'Maria Jose Villalba', 'maria.villalba@hotmail.com', '1988-02-05', 'SPI-LU-01', 'Spinning matutino', 'Spinning', 'Lunes', '06:00:00', '07:00:00', 20, '1811345675', 'Diego Sebastian Mena', 'diego.mena@energiatotal.ec', 'G1', 'Energia Total Huachi', 'Ambato', '2026-08-23', 30.0, 'ACTIVA'),
    ('1810000008', 'Maria Jose Villalba', 'maria.villalba@hotmail.com', '1988-02-05', 'CRF-MA-01', 'Crossfit inicial', 'Crossfit', 'Martes', '18:00:00', '19:30:00', 15, '1811345675', 'Diego Sebastian Mena', 'diego.mena@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-10-20', 25.0, 'SUSPENDIDA'),
    ('1810000008', 'Maria Jose Villalba', 'maria.villalba@hotmail.com', '1988-02-05', 'YOG-MI-01', 'Yoga restaurativo', 'Yoga', 'Miercoles', '07:00:00', '08:00:00', 18, '1841901232', 'Gabriela Lucia Pinto', 'gabriela.pinto@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-08-05', 25.0, 'FINALIZADA'),
    ('1810000008', 'Maria Jose Villalba', 'maria.villalba@hotmail.com', '1988-02-05', 'SPI-JU-01', 'Spinning nocturno', 'Spinning', 'Jueves', '19:00:00', '20:00:00', 22, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-08-18', 35.0, 'ACTIVA'),
    ('1810000008', 'Maria Jose Villalba', 'maria.villalba@hotmail.com', '1988-02-05', 'FUN-VI-01', 'Funcional en circuito', 'Funcional', 'Viernes', '17:00:00', '18:00:00', 16, '1831789019', 'Marco Vinicio Jacome', 'marco.jacome@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-10-23', 35.0, 'ACTIVA'),
    ('1810000008', 'Maria Jose Villalba', 'maria.villalba@hotmail.com', '1988-02-05', 'YOG-SA-01', 'Yoga flow', 'Yoga', 'Sabado', '09:00:00', '10:30:00', 20, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G1', 'Energia Total Huachi', 'Ambato', '2026-08-07', 25.0, 'SUSPENDIDA'),
    ('1810060077', 'Cristian David Yanez', 'cristian.yanez@hotmail.com', '1991-03-07', 'SPI-JU-01', 'Spinning nocturno', 'Spinning', 'Jueves', '19:00:00', '20:00:00', 22, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-08-16', 25.0, 'FINALIZADA'),
    ('1810060077', 'Cristian David Yanez', 'cristian.yanez@hotmail.com', '1991-03-07', 'YOG-SA-01', 'Yoga flow', 'Yoga', 'Sabado', '09:00:00', '10:30:00', 20, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G1', 'Energia Total Huachi', 'Ambato', '2026-09-28', 25.0, 'ACTIVA'),
    ('1810120145', 'Fernanda Isabel Moya', 'fernanda.moya@hotmail.com', '1994-04-09', 'SPI-LU-01', 'Spinning matutino', 'Spinning', 'Lunes', '06:00:00', '07:00:00', 20, '1811345675', 'Diego Sebastian Mena', 'diego.mena@energiatotal.ec', 'G1', 'Energia Total Huachi', 'Ambato', '2026-10-03', 35.0, 'FINALIZADA'),
    ('1810120145', 'Fernanda Isabel Moya', 'fernanda.moya@hotmail.com', '1994-04-09', 'CRF-MA-01', 'Crossfit inicial', 'Crossfit', 'Martes', '18:00:00', '19:30:00', 15, '1811345675', 'Diego Sebastian Mena', 'diego.mena@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-08-18', 35.0, 'ACTIVA'),
    ('1810120145', 'Fernanda Isabel Moya', 'fernanda.moya@hotmail.com', '1994-04-09', 'YOG-MI-01', 'Yoga restaurativo', 'Yoga', 'Miercoles', '07:00:00', '08:00:00', 18, '1841901232', 'Gabriela Lucia Pinto', 'gabriela.pinto@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-10-27', 35.0, 'SUSPENDIDA'),
    ('1810120145', 'Fernanda Isabel Moya', 'fernanda.moya@hotmail.com', '1994-04-09', 'SPI-JU-01', 'Spinning nocturno', 'Spinning', 'Jueves', '19:00:00', '20:00:00', 22, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-09-30', 35.0, 'ACTIVA'),
    ('1810120145', 'Fernanda Isabel Moya', 'fernanda.moya@hotmail.com', '1994-04-09', 'FUN-VI-01', 'Funcional en circuito', 'Funcional', 'Viernes', '17:00:00', '18:00:00', 16, '1831789019', 'Marco Vinicio Jacome', 'marco.jacome@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-10-22', 35.0, 'ACTIVA'),
    ('1810180214', 'Jonathan Paul Sailema', 'jonathan.sailema@hotmail.com', '1997-05-11', 'YOG-MI-01', 'Yoga restaurativo', 'Yoga', 'Miercoles', '07:00:00', '08:00:00', 18, '1841901232', 'Gabriela Lucia Pinto', 'gabriela.pinto@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-08-15', 35.0, 'ACTIVA'),
    ('1810180214', 'Jonathan Paul Sailema', 'jonathan.sailema@hotmail.com', '1997-05-11', 'SPI-JU-01', 'Spinning nocturno', 'Spinning', 'Jueves', '19:00:00', '20:00:00', 22, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-08-16', 25.0, 'ACTIVA'),
    ('1810240281', 'Lorena Alejandra Ruiz', 'lorena.ruiz@hotmail.com', '2000-06-13', 'YOG-MI-01', 'Yoga restaurativo', 'Yoga', 'Miercoles', '07:00:00', '08:00:00', 18, '1841901232', 'Gabriela Lucia Pinto', 'gabriela.pinto@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-10-04', 30.0, 'ACTIVA'),
    ('1810240281', 'Lorena Alejandra Ruiz', 'lorena.ruiz@hotmail.com', '2000-06-13', 'FUN-VI-01', 'Funcional en circuito', 'Funcional', 'Viernes', '17:00:00', '18:00:00', 16, '1831789019', 'Marco Vinicio Jacome', 'marco.jacome@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-09-13', 25.0, 'ACTIVA'),
    ('1810240281', 'Lorena Alejandra Ruiz', 'lorena.ruiz@hotmail.com', '2000-06-13', 'YOG-SA-01', 'Yoga flow', 'Yoga', 'Sabado', '09:00:00', '10:30:00', 20, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G1', 'Energia Total Huachi', 'Ambato', '2026-10-20', 35.0, 'FINALIZADA'),
    ('1810300358', 'Esteban Josue Chango', 'esteban.chango@hotmail.com', '2003-07-15', 'SPI-LU-01', 'Spinning matutino', 'Spinning', 'Lunes', '06:00:00', '07:00:00', 20, '1811345675', 'Diego Sebastian Mena', 'diego.mena@energiatotal.ec', 'G1', 'Energia Total Huachi', 'Ambato', '2026-09-25', 35.0, 'ACTIVA'),
    ('1810300358', 'Esteban Josue Chango', 'esteban.chango@hotmail.com', '2003-07-15', 'YOG-MI-01', 'Yoga restaurativo', 'Yoga', 'Miercoles', '07:00:00', '08:00:00', 18, '1841901232', 'Gabriela Lucia Pinto', 'gabriela.pinto@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-08-23', 25.0, 'ACTIVA'),
    ('1810300358', 'Esteban Josue Chango', 'esteban.chango@hotmail.com', '2003-07-15', 'SPI-JU-01', 'Spinning nocturno', 'Spinning', 'Jueves', '19:00:00', '20:00:00', 22, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-08-25', 30.0, 'ACTIVA'),
    ('1810300358', 'Esteban Josue Chango', 'esteban.chango@hotmail.com', '2003-07-15', 'FUN-VI-01', 'Funcional en circuito', 'Funcional', 'Viernes', '17:00:00', '18:00:00', 16, '1831789019', 'Marco Vinicio Jacome', 'marco.jacome@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-08-28', 35.0, 'ACTIVA'),
    ('1810360428', 'Tatiana Mishel Lopez', 'tatiana.lopez@hotmail.com', '2006-08-17', 'SPI-LU-01', 'Spinning matutino', 'Spinning', 'Lunes', '06:00:00', '07:00:00', 20, '1811345675', 'Diego Sebastian Mena', 'diego.mena@energiatotal.ec', 'G1', 'Energia Total Huachi', 'Ambato', '2026-10-02', 25.0, 'ACTIVA'),
    ('1810360428', 'Tatiana Mishel Lopez', 'tatiana.lopez@hotmail.com', '2006-08-17', 'CRF-MA-01', 'Crossfit inicial', 'Crossfit', 'Martes', '18:00:00', '19:30:00', 15, '1811345675', 'Diego Sebastian Mena', 'diego.mena@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-08-03', 30.0, 'ACTIVA'),
    ('1810360428', 'Tatiana Mishel Lopez', 'tatiana.lopez@hotmail.com', '2006-08-17', 'YOG-MI-01', 'Yoga restaurativo', 'Yoga', 'Miercoles', '07:00:00', '08:00:00', 18, '1841901232', 'Gabriela Lucia Pinto', 'gabriela.pinto@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-10-14', 30.0, 'FINALIZADA'),
    ('1810360428', 'Tatiana Mishel Lopez', 'tatiana.lopez@hotmail.com', '2006-08-17', 'SPI-JU-01', 'Spinning nocturno', 'Spinning', 'Jueves', '19:00:00', '20:00:00', 22, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G3', 'Energia Total Salcedo', 'Salcedo', '2026-08-27', 30.0, 'ACTIVA'),
    ('1810360428', 'Tatiana Mishel Lopez', 'tatiana.lopez@hotmail.com', '2006-08-17', 'YOG-SA-01', 'Yoga flow', 'Yoga', 'Sabado', '09:00:00', '10:30:00', 20, '0521567891', 'Andrea Carolina Ortiz', 'andrea.ortiz@energiatotal.ec', 'G1', 'Energia Total Huachi', 'Ambato', '2026-08-16', 35.0, 'FINALIZADA'),
    ('1810420495', 'Ricardo Ismael Vaca', 'ricardo.vaca@hotmail.com', '2009-09-19', 'CRF-MA-01', 'Crossfit inicial', 'Crossfit', 'Martes', '18:00:00', '19:30:00', 15, '1811345675', 'Diego Sebastian Mena', 'diego.mena@energiatotal.ec', 'G2', 'Energia Total Izamba', 'Ambato', '2026-08-24', 25.0, 'ACTIVA');

DROP TABLE IF EXISTS gimnasio_entrenador_perfil;
CREATE TABLE gimnasio_entrenador_perfil (
    cedula_entrenador VARCHAR(10),
    certificacion VARCHAR(60),
    turno VARCHAR(10)
);

INSERT INTO gimnasio_entrenador_perfil (cedula_entrenador, certificacion, turno) VALUES
    ('1811345675', 'Instructor Spinning Nivel 2', 'Manana'),
    ('1811345675', 'Instructor Spinning Nivel 2', 'Noche'),
    ('1811345675', 'CrossFit Level 1', 'Manana'),
    ('1811345675', 'CrossFit Level 1', 'Noche'),
    ('0521567891', 'Yoga Alliance RYT-200', 'Manana'),
    ('0521567891', 'Yoga Alliance RYT-200', 'Tarde'),
    ('0521567891', 'Yoga Alliance RYT-200', 'Noche'),
    ('1831789019', 'CrossFit Level 2', 'Tarde'),
    ('1831789019', 'CrossFit Level 2', 'Noche'),
    ('1831789019', 'Entrenador Funcional NSCA', 'Tarde'),
    ('1831789019', 'Entrenador Funcional NSCA', 'Noche'),
    ('1841901232', 'Yoga Alliance RYT-500', 'Manana'),
    ('1841901232', 'Yoga Alliance RYT-500', 'Tarde'),
    ('1841901232', 'Primeros auxilios Cruz Roja', 'Manana'),
    ('1841901232', 'Primeros auxilios Cruz Roja', 'Tarde');

DROP TABLE IF EXISTS gimnasio_oferta;
CREATE TABLE gimnasio_oferta (
    cedula_entrenador VARCHAR(10),
    disciplina VARCHAR(20),
    codigo_sede VARCHAR(5)
);

INSERT INTO gimnasio_oferta (cedula_entrenador, disciplina, codigo_sede) VALUES
    ('0521567891', 'Spinning', 'G1'),
    ('0521567891', 'Spinning', 'G3'),
    ('0521567891', 'Yoga', 'G1'),
    ('0521567891', 'Yoga', 'G3'),
    ('1811345675', 'Crossfit', 'G1'),
    ('1811345675', 'Crossfit', 'G2'),
    ('1811345675', 'Spinning', 'G1'),
    ('1811345675', 'Spinning', 'G2'),
    ('1831789019', 'Crossfit', 'G2'),
    ('1831789019', 'Funcional', 'G3'),
    ('1841901232', 'Yoga', 'G2'),
    ('1841901232', 'Yoga', 'G3');
