-- ============================================================================================
-- PONTIFICIA UNIVERSIDAD CATÓLICA DEL ECUADOR - SEDE AMBATO
-- Carrera de Sistemas de Información - Bases de Datos I - Cuarto "A" (NRC 7536)
-- Evaluación práctica: normalización e integridad de datos en PostgreSQL
-- VERSIÓN A: Academia de idiomas LinguaAndes
-- Docente: Ing. Alex Mora. Mg.
-- ============================================================================================
-- CONTEXTO
--   La academia de idiomas LinguaAndes registra en una sola hoja de cálculo, que luego se
--   convirtió en tabla, las matrículas de sus estudiantes en los cursos que ofrece en sus
--   sedes.
--
-- TABLA 1: academia_registro  (tabla principal desnormalizada)
-- Reglas del negocio:
--   - Cada estudiante se identifica por su cédula y tiene un solo nombre, correo y fecha de
--     nacimiento.
--   - Cada curso se identifica por su código y tiene un solo nombre, idioma, nivel (A1, A2,
--     B1, B2, C1), número de horas, costo, fecha de inicio y fecha de fin.
--   - Cada curso lo dicta un solo docente y se dicta en una sola sede.
--   - Cada docente se identifica por su cédula y tiene un solo nombre y correo.
--   - Cada sede se identifica por su código y tiene un solo nombre y ciudad.
--   - Un estudiante se matricula una sola vez en un mismo curso; la matrícula registra
--     fecha, valor pagado y nota final (0 a 10).
--
-- TABLA 2: academia_docente_perfil  (pista: 4FN)
--   Registra, por cada docente, sus certificaciones internacionales y los días en que está
--   disponible.
--   Las certificaciones de un docente NO dependen de los días en que está disponible: son
--   dos listas independientes. Por eso cada certificación aparece repetida con cada día.
--
-- TABLA 3: academia_oferta  (pista: 5FN)
--   Registra qué docente puede dictar qué idioma en qué sede.
--   Regla del negocio: si un docente enseña un idioma, ese docente trabaja en una sede y
--   ese idioma se ofrece en esa sede, entonces el docente puede dictar ese idioma en esa
--   sede. Esta tabla de tres columnas puede reconstruirse a partir de tres tablas de dos
--   columnas.
--
-- NO modifique este archivo. Ejecútelo completo en una base de datos nueva y escriba
-- su solución en un archivo aparte.
-- ============================================================================================

DROP TABLE IF EXISTS academia_registro;
CREATE TABLE academia_registro (
    cedula_estudiante VARCHAR(10),
    nombres_estudiante VARCHAR(80),
    correo_estudiante VARCHAR(80),
    fecha_nac_estudiante DATE,
    codigo_curso VARCHAR(10),
    nombre_curso VARCHAR(60),
    idioma VARCHAR(20),
    nivel VARCHAR(2),
    horas_curso INTEGER,
    costo_curso NUMERIC(8,2),
    fecha_inicio_curso DATE,
    fecha_fin_curso DATE,
    cedula_docente VARCHAR(10),
    nombres_docente VARCHAR(80),
    correo_docente VARCHAR(80),
    codigo_sede VARCHAR(5),
    nombre_sede VARCHAR(60),
    ciudad_sede VARCHAR(40),
    fecha_matricula DATE,
    valor_pagado NUMERIC(8,2),
    nota_final NUMERIC(4,2)
);

INSERT INTO academia_registro (cedula_estudiante, nombres_estudiante, correo_estudiante, fecha_nac_estudiante, codigo_curso, nombre_curso, idioma, nivel, horas_curso, costo_curso, fecha_inicio_curso, fecha_fin_curso, cedula_docente, nombres_docente, correo_docente, codigo_sede, nombre_sede, ciudad_sede, fecha_matricula, valor_pagado, nota_final) VALUES
    ('1850000009', 'Daniela Sofia Altamirano', 'daniela.altamirano@gmail.com', '1990-01-03', 'ING-B1-01', 'Ingles intermedio B1', 'Ingles', 'B1', 80, 220.0, '2026-09-14', '2026-12-18', '1840123986', 'Patricio Javier Lema', 'patricio.lema@linguaandes.ec', 'S02', 'LinguaAndes Ficoa', 'Ambato', '2026-08-25', 220.0, 8.02),
    ('1850000009', 'Daniela Sofia Altamirano', 'daniela.altamirano@gmail.com', '1990-01-03', 'FRA-A2-01', 'Frances elemental A2', 'Frances', 'A2', 60, 175.0, '2026-10-05', '2026-12-18', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-09-26', 175.0, 7.93),
    ('1850000009', 'Daniela Sofia Altamirano', 'daniela.altamirano@gmail.com', '1990-01-03', 'ALE-A1-01', 'Aleman basico A1', 'Aleman', 'A1', 40, 160.0, '2026-09-21', '2026-11-13', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S03', 'LinguaAndes Pillaro', 'Pillaro', '2026-09-06', 160.0, 7.84),
    ('1850000009', 'Daniela Sofia Altamirano', 'daniela.altamirano@gmail.com', '1990-01-03', 'ING-B2-01', 'Ingles avanzado B2', 'Ingles', 'B2', 100, 260.0, '2026-09-07', '2026-12-11', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-29', 260.0, 7.42),
    ('1850079193', 'Kevin Mateo Guaman', 'kevin.guaman@gmail.com', '1992-02-06', 'ING-A2-01', 'Ingles conversacional A2', 'Ingles', 'A2', 60, 180.0, '2026-09-07', '2026-11-27', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-26', 180.0, 7.22),
    ('1850079193', 'Kevin Mateo Guaman', 'kevin.guaman@gmail.com', '1992-02-06', 'FRA-A1-01', 'Frances basico A1', 'Frances', 'A1', 40, 150.0, '2026-09-07', '2026-10-30', '0530678127', 'Carla Estefania Naranjo', 'carla.naranjo@linguaandes.ec', 'S02', 'LinguaAndes Ficoa', 'Ambato', '2026-08-23', 150.0, 6.64),
    ('1850079193', 'Kevin Mateo Guaman', 'kevin.guaman@gmail.com', '1992-02-06', 'FRA-A2-01', 'Frances elemental A2', 'Frances', 'A2', 60, 175.0, '2026-10-05', '2026-12-18', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-09-28', 175.0, 8.0),
    ('1850079193', 'Kevin Mateo Guaman', 'kevin.guaman@gmail.com', '1992-02-06', 'ALE-A1-01', 'Aleman basico A1', 'Aleman', 'A1', 40, 160.0, '2026-09-21', '2026-11-13', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S03', 'LinguaAndes Pillaro', 'Pillaro', '2026-09-18', 144.0, 9.32),
    ('1850079193', 'Kevin Mateo Guaman', 'kevin.guaman@gmail.com', '1992-02-06', 'ING-B2-01', 'Ingles avanzado B2', 'Ingles', 'B2', 100, 260.0, '2026-09-07', '2026-12-11', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-23', 260.0, 6.75),
    ('1850158385', 'Valeria Belen Cando', 'valeria.cando@gmail.com', '1994-03-09', 'ING-A2-01', 'Ingles conversacional A2', 'Ingles', 'A2', 60, 180.0, '2026-09-07', '2026-11-27', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-29', 180.0, 6.55),
    ('1850158385', 'Valeria Belen Cando', 'valeria.cando@gmail.com', '1994-03-09', 'ING-B1-01', 'Ingles intermedio B1', 'Ingles', 'B1', 80, 220.0, '2026-09-14', '2026-12-18', '1840123986', 'Patricio Javier Lema', 'patricio.lema@linguaandes.ec', 'S02', 'LinguaAndes Ficoa', 'Ambato', '2026-08-31', 198.0, 8.62),
    ('1850158385', 'Valeria Belen Cando', 'valeria.cando@gmail.com', '1994-03-09', 'ALE-A1-01', 'Aleman basico A1', 'Aleman', 'A1', 40, 160.0, '2026-09-21', '2026-11-13', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S03', 'LinguaAndes Pillaro', 'Pillaro', '2026-09-14', 136.0, 9.33),
    ('1850237577', 'Luis Fernando Chiluisa', 'luis.chiluisa@gmail.com', '1996-04-12', 'ING-A2-01', 'Ingles conversacional A2', 'Ingles', 'A2', 60, 180.0, '2026-09-07', '2026-11-27', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-31', 153.0, 7.12),
    ('1850237577', 'Luis Fernando Chiluisa', 'luis.chiluisa@gmail.com', '1996-04-12', 'ING-B1-01', 'Ingles intermedio B1', 'Ingles', 'B1', 80, 220.0, '2026-09-14', '2026-12-18', '1840123986', 'Patricio Javier Lema', 'patricio.lema@linguaandes.ec', 'S02', 'LinguaAndes Ficoa', 'Ambato', '2026-09-07', 198.0, 9.59),
    ('1850237577', 'Luis Fernando Chiluisa', 'luis.chiluisa@gmail.com', '1996-04-12', 'ALE-A1-01', 'Aleman basico A1', 'Aleman', 'A1', 40, 160.0, '2026-09-21', '2026-11-13', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S03', 'LinguaAndes Pillaro', 'Pillaro', '2026-09-11', 160.0, 7.04),
    ('1850237577', 'Luis Fernando Chiluisa', 'luis.chiluisa@gmail.com', '1996-04-12', 'ING-B2-01', 'Ingles avanzado B2', 'Ingles', 'B2', 100, 260.0, '2026-09-07', '2026-12-11', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-18', 260.0, 8.84),
    ('1850316769', 'Paula Andrea Sanchez', 'paula.sanchez@gmail.com', '1998-05-15', 'ING-A2-01', 'Ingles conversacional A2', 'Ingles', 'A2', 60, 180.0, '2026-09-07', '2026-11-27', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-23', 153.0, 8.55),
    ('1850316769', 'Paula Andrea Sanchez', 'paula.sanchez@gmail.com', '1998-05-15', 'FRA-A1-01', 'Frances basico A1', 'Frances', 'A1', 40, 150.0, '2026-09-07', '2026-10-30', '0530678127', 'Carla Estefania Naranjo', 'carla.naranjo@linguaandes.ec', 'S02', 'LinguaAndes Ficoa', 'Ambato', '2026-08-22', 150.0, 6.85),
    ('1850316769', 'Paula Andrea Sanchez', 'paula.sanchez@gmail.com', '1998-05-15', 'FRA-A2-01', 'Frances elemental A2', 'Frances', 'A2', 60, 175.0, '2026-10-05', '2026-12-18', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-10-01', 157.5, 7.31),
    ('1850395953', 'Bryan Alexis Toapanta', 'bryan.toapanta@gmail.com', '2000-06-18', 'ING-A2-01', 'Ingles conversacional A2', 'Ingles', 'A2', 60, 180.0, '2026-09-07', '2026-11-27', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-23', 162.0, 7.93),
    ('1850395953', 'Bryan Alexis Toapanta', 'bryan.toapanta@gmail.com', '2000-06-18', 'FRA-A2-01', 'Frances elemental A2', 'Frances', 'A2', 60, 175.0, '2026-10-05', '2026-12-18', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-09-17', 157.5, 8.27),
    ('1850475144', 'Camila Nicole Pazmino', 'camila.pazmino@gmail.com', '2002-07-21', 'ING-A2-01', 'Ingles conversacional A2', 'Ingles', 'A2', 60, 180.0, '2026-09-07', '2026-11-27', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-09-02', 180.0, 7.28),
    ('1850475144', 'Camila Nicole Pazmino', 'camila.pazmino@gmail.com', '2002-07-21', 'FRA-A2-01', 'Frances elemental A2', 'Frances', 'A2', 60, 175.0, '2026-10-05', '2026-12-18', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-09-15', 175.0, 7.45),
    ('1850554336', 'Santiago Ivan Freire', 'santiago.freire@gmail.com', '2004-08-24', 'ING-B1-01', 'Ingles intermedio B1', 'Ingles', 'B1', 80, 220.0, '2026-09-14', '2026-12-18', '1840123986', 'Patricio Javier Lema', 'patricio.lema@linguaandes.ec', 'S02', 'LinguaAndes Ficoa', 'Ambato', '2026-09-05', 220.0, 6.74),
    ('1850554336', 'Santiago Ivan Freire', 'santiago.freire@gmail.com', '2004-08-24', 'FRA-A1-01', 'Frances basico A1', 'Frances', 'A1', 40, 150.0, '2026-09-07', '2026-10-30', '0530678127', 'Carla Estefania Naranjo', 'carla.naranjo@linguaandes.ec', 'S02', 'LinguaAndes Ficoa', 'Ambato', '2026-08-22', 127.5, 7.35),
    ('1850554336', 'Santiago Ivan Freire', 'santiago.freire@gmail.com', '2004-08-24', 'FRA-A2-01', 'Frances elemental A2', 'Frances', 'A2', 60, 175.0, '2026-10-05', '2026-12-18', '1810234565', 'Mariela Fernanda Torres', 'mariela.torres@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-10-01', 175.0, 7.46),
    ('1850554336', 'Santiago Ivan Freire', 'santiago.freire@gmail.com', '2004-08-24', 'ALE-A1-01', 'Aleman basico A1', 'Aleman', 'A1', 40, 160.0, '2026-09-21', '2026-11-13', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S03', 'LinguaAndes Pillaro', 'Pillaro', '2026-09-02', 160.0, 6.81),
    ('1850554336', 'Santiago Ivan Freire', 'santiago.freire@gmail.com', '2004-08-24', 'ING-B2-01', 'Ingles avanzado B2', 'Ingles', 'B2', 100, 260.0, '2026-09-07', '2026-12-11', '1820456711', 'Jorge Andres Villacis', 'jorge.villacis@linguaandes.ec', 'S01', 'LinguaAndes Centro', 'Ambato', '2026-08-31', 221.0, 9.83);

DROP TABLE IF EXISTS academia_docente_perfil;
CREATE TABLE academia_docente_perfil (
    cedula_docente VARCHAR(10),
    certificacion VARCHAR(60),
    dia_disponible VARCHAR(12)
);

INSERT INTO academia_docente_perfil (cedula_docente, certificacion, dia_disponible) VALUES
    ('1810234565', 'Cambridge C1 Advanced', 'Lunes'),
    ('1810234565', 'Cambridge C1 Advanced', 'Miercoles'),
    ('1810234565', 'DELF B2', 'Lunes'),
    ('1810234565', 'DELF B2', 'Miercoles'),
    ('1820456711', 'TOEFL iBT 105', 'Martes'),
    ('1820456711', 'TOEFL iBT 105', 'Jueves'),
    ('1820456711', 'TOEFL iBT 105', 'Sabado'),
    ('1820456711', 'Goethe-Zertifikat C1', 'Martes'),
    ('1820456711', 'Goethe-Zertifikat C1', 'Jueves'),
    ('1820456711', 'Goethe-Zertifikat C1', 'Sabado'),
    ('0530678127', 'DALF C1', 'Lunes'),
    ('0530678127', 'DALF C1', 'Viernes'),
    ('0530678127', 'DALF C1', 'Sabado'),
    ('1840123986', 'Cambridge B2 First', 'Miercoles'),
    ('1840123986', 'Cambridge B2 First', 'Viernes'),
    ('1840123986', 'TKT Modulo 1', 'Miercoles'),
    ('1840123986', 'TKT Modulo 1', 'Viernes');

DROP TABLE IF EXISTS academia_oferta;
CREATE TABLE academia_oferta (
    cedula_docente VARCHAR(10),
    idioma VARCHAR(20),
    codigo_sede VARCHAR(5)
);

INSERT INTO academia_oferta (cedula_docente, idioma, codigo_sede) VALUES
    ('0530678127', 'Aleman', 'S03'),
    ('0530678127', 'Frances', 'S02'),
    ('1810234565', 'Frances', 'S01'),
    ('1810234565', 'Frances', 'S02'),
    ('1810234565', 'Ingles', 'S01'),
    ('1810234565', 'Ingles', 'S02'),
    ('1820456711', 'Aleman', 'S01'),
    ('1820456711', 'Aleman', 'S03'),
    ('1820456711', 'Ingles', 'S01'),
    ('1820456711', 'Ingles', 'S03'),
    ('1840123986', 'Ingles', 'S02'),
    ('1840123986', 'Ingles', 'S03');
