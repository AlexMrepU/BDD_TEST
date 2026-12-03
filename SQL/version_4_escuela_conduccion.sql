-- ============================================================================================
-- PONTIFICIA UNIVERSIDAD CATÓLICA DEL ECUADOR - SEDE AMBATO
-- Carrera de Sistemas de Información - Bases de Datos I - Cuarto "A" (NRC 7536)
-- Evaluación práctica: normalización e integridad de datos en PostgreSQL
-- VERSIÓN E: Escuela de conducción ConducePillaro
-- Docente: Ing. Alex Mora. Mg.
-- ============================================================================================
-- CONTEXTO
--   La escuela de conducción profesional ConducePillaro registra en una sola tabla las
--   inscripciones de sus alumnos en los módulos de formación para licencias tipo C, D y E.
--
-- TABLA 1: conduccion_registro  (tabla principal desnormalizada)
-- Reglas del negocio:
--   - Cada alumno se identifica por su cédula y tiene un solo nombre, correo y fecha de
--     nacimiento.
--   - Cada módulo se identifica por su código y tiene un solo nombre, tipo de licencia (C,
--     D o E), número de horas, costo, fecha de inicio y fecha de fin.
--   - Cada módulo lo dicta un solo instructor y se dicta en una sola aula.
--   - Cada instructor se identifica por su cédula y tiene un solo nombre y correo.
--   - Cada aula se identifica por su código y tiene un solo nombre y capacidad.
--   - Un alumno se inscribe una sola vez en un mismo módulo; la inscripción registra fecha,
--     valor pagado y nota final (0 a 20).
--
-- TABLA 2: conduccion_instructor_perfil  (pista: 4FN)
--   Registra, por cada instructor, sus certificaciones y los turnos en que puede trabajar.
--   Las certificaciones de un instructor NO dependen de sus turnos: son dos listas
--   independientes. Por eso cada certificación aparece repetida con cada turno.
--
-- TABLA 3: conduccion_practica  (pista: 5FN)
--   Registra qué instructor puede dar prácticas de qué tipo de licencia en qué vehículo
--   (placa).
--   Regla del negocio: si un instructor está habilitado para un tipo de licencia, ese
--   instructor maneja un vehículo y ese vehículo sirve para ese tipo de licencia, entonces
--   el instructor da prácticas de esa licencia en ese vehículo. Esta tabla de tres columnas
--   puede reconstruirse a partir de tres tablas de dos columnas.
--
-- NO modifique este archivo. Ejecútelo completo en una base de datos nueva y escriba
-- su solución en un archivo aparte.
-- ============================================================================================

DROP TABLE IF EXISTS conduccion_registro;
CREATE TABLE conduccion_registro (
    cedula_alumno VARCHAR(10),
    nombres_alumno VARCHAR(80),
    correo_alumno VARCHAR(80),
    fecha_nac_alumno DATE,
    codigo_modulo VARCHAR(10),
    nombre_modulo VARCHAR(60),
    tipo_licencia VARCHAR(1),
    horas_modulo INTEGER,
    costo_modulo NUMERIC(8,2),
    fecha_inicio_modulo DATE,
    fecha_fin_modulo DATE,
    cedula_instructor VARCHAR(10),
    nombres_instructor VARCHAR(80),
    correo_instructor VARCHAR(80),
    codigo_aula VARCHAR(3),
    nombre_aula VARCHAR(60),
    capacidad_aula INTEGER,
    fecha_inscripcion DATE,
    valor_pagado NUMERIC(8,2),
    nota_final NUMERIC(4,2)
);

INSERT INTO conduccion_registro (cedula_alumno, nombres_alumno, correo_alumno, fecha_nac_alumno, codigo_modulo, nombre_modulo, tipo_licencia, horas_modulo, costo_modulo, fecha_inicio_modulo, fecha_fin_modulo, cedula_instructor, nombres_instructor, correo_instructor, codigo_aula, nombre_aula, capacidad_aula, fecha_inscripcion, valor_pagado, nota_final) VALUES
    ('1810000008', 'Byron Fabricio Caiza', 'byron.caiza@gmail.com', '1985-01-04', 'LEG-C-01', 'Legislacion de transito', 'C', 40, 120.0, '2026-09-07', '2026-10-16', '1842789016', 'Ximena Elizabeth Rosero', 'ximena.rosero@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-08-27', 120.0, 16.28),
    ('1810000008', 'Byron Fabricio Caiza', 'byron.caiza@gmail.com', '1985-01-04', 'PRI-D-01', 'Primeros auxilios en via', 'D', 20, 90.0, '2026-09-21', '2026-10-09', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-09-05', 90.0, 17.42),
    ('1810000008', 'Byron Fabricio Caiza', 'byron.caiza@gmail.com', '1985-01-04', 'CAR-E-01', 'Manejo de carga pesada', 'E', 50, 210.0, '2026-10-12', '2026-12-04', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-10-01', 210.0, 19.68),
    ('1810000008', 'Byron Fabricio Caiza', 'byron.caiza@gmail.com', '1985-01-04', 'SEG-E-01', 'Seguridad vial para tractocamiones', 'E', 40, 160.0, '2026-09-07', '2026-10-30', '1822345672', 'Nelly Patricia Guevara', 'nelly.guevara@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-08-24', 160.0, 15.87),
    ('1810030013', 'Marcia Elena Pilamunga', 'marcia.pilamunga@gmail.com', '1988-02-07', 'MEC-C-01', 'Mecanica automotriz basica', 'C', 60, 150.0, '2026-09-14', '2026-11-13', '1822345672', 'Nelly Patricia Guevara', 'nelly.guevara@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-08-31', 135.0, 19.23),
    ('1810030013', 'Marcia Elena Pilamunga', 'marcia.pilamunga@gmail.com', '1988-02-07', 'SIM-D-01', 'Conduccion en simulador de bus', 'D', 30, 180.0, '2026-10-05', '2026-11-06', '1812123451', 'Fausto Rodrigo Ortega', 'fausto.ortega@conducepillaro.ec', 'AU3', 'Laboratorio de Simuladores', 12, '2026-10-02', 180.0, 16.06),
    ('1810030013', 'Marcia Elena Pilamunga', 'marcia.pilamunga@gmail.com', '1988-02-07', 'PRI-D-01', 'Primeros auxilios en via', 'D', 20, 90.0, '2026-09-21', '2026-10-09', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-09-12', 90.0, 15.9),
    ('1810060028', 'Henry Javier Sisa', 'henry.sisa@gmail.com', '1991-03-10', 'LEG-C-01', 'Legislacion de transito', 'C', 40, 120.0, '2026-09-07', '2026-10-16', '1842789016', 'Ximena Elizabeth Rosero', 'ximena.rosero@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-08-19', 120.0, 19.51),
    ('1810060028', 'Henry Javier Sisa', 'henry.sisa@gmail.com', '1991-03-10', 'MEC-C-01', 'Mecanica automotriz basica', 'C', 60, 150.0, '2026-09-14', '2026-11-13', '1822345672', 'Nelly Patricia Guevara', 'nelly.guevara@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-08-30', 150.0, 17.75),
    ('1810060028', 'Henry Javier Sisa', 'henry.sisa@gmail.com', '1991-03-10', 'SIM-D-01', 'Conduccion en simulador de bus', 'D', 30, 180.0, '2026-10-05', '2026-11-06', '1812123451', 'Fausto Rodrigo Ortega', 'fausto.ortega@conducepillaro.ec', 'AU3', 'Laboratorio de Simuladores', 12, '2026-09-26', 162.0, 19.45),
    ('1810060028', 'Henry Javier Sisa', 'henry.sisa@gmail.com', '1991-03-10', 'PRI-D-01', 'Primeros auxilios en via', 'D', 20, 90.0, '2026-09-21', '2026-10-09', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-09-11', 90.0, 17.14),
    ('1810060028', 'Henry Javier Sisa', 'henry.sisa@gmail.com', '1991-03-10', 'SEG-E-01', 'Seguridad vial para tractocamiones', 'E', 40, 160.0, '2026-09-07', '2026-10-30', '1822345672', 'Nelly Patricia Guevara', 'nelly.guevara@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-08-24', 160.0, 17.37),
    ('1810090033', 'Lizbeth Carolina Analuisa', 'lizbeth.analuisa@gmail.com', '1994-04-13', 'LEG-C-01', 'Legislacion de transito', 'C', 40, 120.0, '2026-09-07', '2026-10-16', '1842789016', 'Ximena Elizabeth Rosero', 'ximena.rosero@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-08-20', 120.0, 18.08),
    ('1810090033', 'Lizbeth Carolina Analuisa', 'lizbeth.analuisa@gmail.com', '1994-04-13', 'MEC-C-01', 'Mecanica automotriz basica', 'C', 60, 150.0, '2026-09-14', '2026-11-13', '1822345672', 'Nelly Patricia Guevara', 'nelly.guevara@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-09-10', 135.0, 14.57),
    ('1810090033', 'Lizbeth Carolina Analuisa', 'lizbeth.analuisa@gmail.com', '1994-04-13', 'SIM-D-01', 'Conduccion en simulador de bus', 'D', 30, 180.0, '2026-10-05', '2026-11-06', '1812123451', 'Fausto Rodrigo Ortega', 'fausto.ortega@conducepillaro.ec', 'AU3', 'Laboratorio de Simuladores', 12, '2026-09-16', 180.0, 15.05),
    ('1810090033', 'Lizbeth Carolina Analuisa', 'lizbeth.analuisa@gmail.com', '1994-04-13', 'CAR-E-01', 'Manejo de carga pesada', 'E', 50, 210.0, '2026-10-12', '2026-12-04', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-10-03', 189.0, 17.88),
    ('1810120046', 'Dario Sebastian Chicaiza', 'dario.chicaiza@gmail.com', '1997-05-16', 'LEG-C-01', 'Legislacion de transito', 'C', 40, 120.0, '2026-09-07', '2026-10-16', '1842789016', 'Ximena Elizabeth Rosero', 'ximena.rosero@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-09-01', 120.0, 15.14),
    ('1810120046', 'Dario Sebastian Chicaiza', 'dario.chicaiza@gmail.com', '1997-05-16', 'SIM-D-01', 'Conduccion en simulador de bus', 'D', 30, 180.0, '2026-10-05', '2026-11-06', '1812123451', 'Fausto Rodrigo Ortega', 'fausto.ortega@conducepillaro.ec', 'AU3', 'Laboratorio de Simuladores', 12, '2026-09-26', 162.0, 14.16),
    ('1810120046', 'Dario Sebastian Chicaiza', 'dario.chicaiza@gmail.com', '1997-05-16', 'CAR-E-01', 'Manejo de carga pesada', 'E', 50, 210.0, '2026-10-12', '2026-12-04', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-10-02', 210.0, 18.68),
    ('1810150050', 'Pamela Estefania Llerena', 'pamela.llerena@gmail.com', '2000-06-19', 'LEG-C-01', 'Legislacion de transito', 'C', 40, 120.0, '2026-09-07', '2026-10-16', '1842789016', 'Ximena Elizabeth Rosero', 'ximena.rosero@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-08-20', 108.0, 19.49),
    ('1810150050', 'Pamela Estefania Llerena', 'pamela.llerena@gmail.com', '2000-06-19', 'SIM-D-01', 'Conduccion en simulador de bus', 'D', 30, 180.0, '2026-10-05', '2026-11-06', '1812123451', 'Fausto Rodrigo Ortega', 'fausto.ortega@conducepillaro.ec', 'AU3', 'Laboratorio de Simuladores', 12, '2026-09-26', 180.0, 14.15),
    ('1810180065', 'Segundo Manuel Tisalema', 'segundo.tisalema@gmail.com', '2003-07-22', 'MEC-C-01', 'Mecanica automotriz basica', 'C', 60, 150.0, '2026-09-14', '2026-11-13', '1822345672', 'Nelly Patricia Guevara', 'nelly.guevara@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-08-28', 150.0, 14.54),
    ('1810180065', 'Segundo Manuel Tisalema', 'segundo.tisalema@gmail.com', '2003-07-22', 'SIM-D-01', 'Conduccion en simulador de bus', 'D', 30, 180.0, '2026-10-05', '2026-11-06', '1812123451', 'Fausto Rodrigo Ortega', 'fausto.ortega@conducepillaro.ec', 'AU3', 'Laboratorio de Simuladores', 12, '2026-09-21', 180.0, 17.18),
    ('1810180065', 'Segundo Manuel Tisalema', 'segundo.tisalema@gmail.com', '2003-07-22', 'PRI-D-01', 'Primeros auxilios en via', 'D', 20, 90.0, '2026-09-21', '2026-10-09', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-09-08', 90.0, 14.33),
    ('1810180065', 'Segundo Manuel Tisalema', 'segundo.tisalema@gmail.com', '2003-07-22', 'CAR-E-01', 'Manejo de carga pesada', 'E', 50, 210.0, '2026-10-12', '2026-12-04', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-10-05', 210.0, 14.85),
    ('1810210078', 'Joselyn Andrea Masaquiza', 'joselyn.masaquiza@gmail.com', '2006-08-25', 'MEC-C-01', 'Mecanica automotriz basica', 'C', 60, 150.0, '2026-09-14', '2026-11-13', '1822345672', 'Nelly Patricia Guevara', 'nelly.guevara@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-09-09', 135.0, 18.21),
    ('1810210078', 'Joselyn Andrea Masaquiza', 'joselyn.masaquiza@gmail.com', '2006-08-25', 'PRI-D-01', 'Primeros auxilios en via', 'D', 20, 90.0, '2026-09-21', '2026-10-09', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU1', 'Aula Teorica Norte', 35, '2026-09-10', 81.0, 18.87),
    ('1810210078', 'Joselyn Andrea Masaquiza', 'joselyn.masaquiza@gmail.com', '2006-08-25', 'CAR-E-01', 'Manejo de carga pesada', 'E', 50, 210.0, '2026-10-12', '2026-12-04', '0532567898', 'Edwin Marcelo Tapia', 'edwin.tapia@conducepillaro.ec', 'AU2', 'Aula Teorica Sur', 25, '2026-09-28', 210.0, 18.98);

DROP TABLE IF EXISTS conduccion_instructor_perfil;
CREATE TABLE conduccion_instructor_perfil (
    cedula_instructor VARCHAR(10),
    certificacion VARCHAR(60),
    turno VARCHAR(10)
);

INSERT INTO conduccion_instructor_perfil (cedula_instructor, certificacion, turno) VALUES
    ('1812123451', 'Instructor ANT tipo D', 'Manana'),
    ('1812123451', 'Instructor ANT tipo D', 'Tarde'),
    ('1812123451', 'Primeros auxilios Cruz Roja', 'Manana'),
    ('1812123451', 'Primeros auxilios Cruz Roja', 'Tarde'),
    ('1822345672', 'Instructor ANT tipo E', 'Manana'),
    ('1822345672', 'Instructor ANT tipo E', 'Tarde'),
    ('1822345672', 'Instructor ANT tipo E', 'Noche'),
    ('0532567898', 'Instructor ANT tipo E', 'Tarde'),
    ('0532567898', 'Instructor ANT tipo E', 'Noche'),
    ('0532567898', 'Mecanica diesel SECAP', 'Tarde'),
    ('0532567898', 'Mecanica diesel SECAP', 'Noche'),
    ('1842789016', 'Instructor ANT tipo C', 'Manana'),
    ('1842789016', 'Instructor ANT tipo C', 'Noche'),
    ('1842789016', 'Psicologia vial', 'Manana'),
    ('1842789016', 'Psicologia vial', 'Noche');

DROP TABLE IF EXISTS conduccion_practica;
CREATE TABLE conduccion_practica (
    cedula_instructor VARCHAR(10),
    tipo_licencia VARCHAR(1),
    placa_vehiculo VARCHAR(8)
);

INSERT INTO conduccion_practica (cedula_instructor, tipo_licencia, placa_vehiculo) VALUES
    ('0532567898', 'D', 'TBB-2002'),
    ('0532567898', 'E', 'TCC-3003'),
    ('1812123451', 'C', 'TAA-1001'),
    ('1812123451', 'C', 'TBB-2002'),
    ('1812123451', 'D', 'TAA-1001'),
    ('1812123451', 'D', 'TBB-2002'),
    ('1822345672', 'C', 'TAA-1001'),
    ('1822345672', 'C', 'TCC-3003'),
    ('1822345672', 'E', 'TAA-1001'),
    ('1822345672', 'E', 'TCC-3003'),
    ('1842789016', 'C', 'TBB-2002'),
    ('1842789016', 'C', 'TCC-3003');
