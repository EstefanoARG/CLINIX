-- ============================================================================
-- SEED DATA - SISTEMA CLINIX
-- Ejecutar DESPUÉS de init.sql sobre BD vacía
-- Orden: respetar FKs (insertar padres antes que hijos)
-- ============================================================================
USE Clinix;
GO

-- ============================================================================
-- 1. CLÍNICAS
-- ============================================================================
INSERT INTO CLINICA (Nombre, RUC, Direccion, Telefono, Email, PlanSuscripcion) VALUES
('Clínica San Pablo',       '20123456789', 'Av. Guardia Civil 337, San Borja, Lima',       '(01) 224-2224', 'contacto@sanpablo.com.pe',   'Premium'),
('Clínica Internacional',   '20987654321', 'Av. Garcilazo de la Vega 1420, Lima Centro',   '(01) 619-6161', 'contacto@clinicaint.com.pe',  'Standard'),
('Clínica El Golf',         '20456789123', 'Av. Aurelio Miro Quesada 1030, San Isidro',    '(01) 264-3320', 'contacto@clinicaelgolf.com',  'Basic');
GO

-- ============================================================================
-- 2. ESPECIALIDADES
-- ============================================================================
INSERT INTO ESPECIALIDAD (NombreEspecialidad, Descripcion) VALUES
('Cardiología',         'Diagnóstico y tratamiento de enfermedades del corazón'),
('Neurología',          'Diagnóstico y tratamiento de enfermedades del sistema nervioso'),
('Pediatría General',   'Atención médica para niños y adolescentes'),
('Traumatología',       'Diagnóstico y tratamiento del sistema músculo-esquelético'),
('Ginecología',         'Salud del sistema reproductor femenino'),
('Oncología',           'Diagnóstico y tratamiento del cáncer'),
('Medicina General',    'Atención primaria y preventiva'),
('Dermatología',        'Diagnóstico y tratamiento de enfermedades de la piel'),
('Oftalmología',        'Diagnóstico y tratamiento de enfermedades oculares'),
('Psicología',          'Salud mental y bienestar emocional');
GO

-- ============================================================================
-- 3. ROLES
-- ============================================================================
INSERT INTO ROLE (NombreRole) VALUES
('Administrador'),
('Médico'),
('Enfermero'),
('Recepcionista'),
('SuperAdmin');
GO

-- ============================================================================
-- 4. DEPARTAMENTOS
-- ============================================================================
INSERT INTO DEPARTAMENTO (ClinicalID, Nombre, Descripcion) VALUES
(1, 'Cardiovascular',   'Área de cardiología e intervención cardíaca'),
(1, 'Neurología',       'Área de enfermedades neurológicas'),
(1, 'Pediatría',        'Área de atención pediátrica'),
(2, 'Traumatología',    'Área de cirugía y trauma ortopédico'),
(2, 'Ginecología',      'Área de salud femenina'),
(3, 'Medicina General', 'Consultas generales y emergencias menores'),
(1, 'Oncología',        'Área de diagnóstico y tratamiento oncológico'),
(2, 'Dermatología',     'Área de enfermedades de la piel'),
(1, 'Oftalmología',     'Área de salud ocular y cirugía de ojos'),
(3, 'Psicología',       'Área de salud mental y consejería psicológica');
GO

-- ============================================================================
-- 5. UBICACIONES FÍSICAS
-- ============================================================================
INSERT INTO UBICACION_FISICA (DepartamentoID, Nombre, Tipo, Piso) VALUES
(1, 'Consultorio 101',          'Consultorio',  '1'),
(1, 'Sala de Operaciones A',    'Operaciones',  '2'),
(2, 'Consultorio 201',          'Consultorio',  '2'),
(3, 'Consultorio Pediatría 1',  'Consultorio',  '1'),
(3, 'Emergencias Pediátricas',  'Emergencias',  '1'),
(4, 'Consultorio Trauma 1',     'Consultorio',  '3'),
(5, 'Consultorio Gine 1',       'Consultorio',  '3'),
(6, 'Consultorio MG 1',         'Consultorio',  '1'),
(7, 'Consultorio Oncología 1',  'Consultorio',  '4'),
(6, 'Consultorio MG 2',         'Consultorio',  '1'),
(6, 'Emergencias Generales',    'Emergencias',  '1'),
(8, 'Consultorio Dermatología 1','Consultorio', '2'),
(9, 'Consultorio Oftalmología 1','Consultorio', '3'),
(9, 'Sala de Exámenes Visuales', 'Consultorio', '3'),
(10,'Consultorio Psicología 1',  'Consultorio', '1'),
(10,'Consultorio Psicología 2',  'Consultorio', '2');
GO

-- ============================================================================
-- 6. HABITACIONES
-- ============================================================================
INSERT INTO HABITACION (DepartamentoID, Numero, Piso, Tipo, Capacidad, Estado) VALUES
(1, '6025', '6', 'UCI',       2, 'Disponible'),
(1, '6026', '6', 'Privado',   1, 'Ocupada'),
(1, '6027', '6', 'Privado',   1, 'Disponible'),
(3, '101',  '1', 'Pediatria', 4, 'Disponible'),
(3, '102',  '1', 'Neonatal',  2, 'Disponible'),
(4, '301',  '3', 'Post-op',   4, 'Mantenimiento'),
(4, '302',  '3', 'Compartido',2, 'Disponible'),
(5, '401',  '4', 'Privado',   1, 'Disponible');
GO

-- ============================================================================
-- 7. USUARIOS (personal de la clínica)
-- ============================================================================
INSERT INTO USUARIO (ClinicalID, RoleID, UbicacionID, Nombre, Apellido, DNI, Email, Telefono, PasswordHash) VALUES
-- Administradores
(1, 1, NULL, 'Carlos',   'Mendoza Ríos',   '40123456', 'carlos.admin@sanpablo.com',        '999111222', 'hash_pass_admin_1'),
(2, 1, NULL, 'Sandra',   'Flores Huamán',  '41123456', 'sandra.admin@clinicaint.com',       '998111222', 'hash_pass_admin_2'),
-- Recepcionista
(1, 4, 1,    'Roberto',  'Sánchez Díaz',   '40567890', 'roberto.sanchez@sanpablo.com',      '999555666', 'hash_pass_rec_1'),
-- Médicos originales
(1, 2, 1,    'Alberto',  'Rivera Salas',   '40234567', 'alberto.rivera@sanpablo.com',       '999222333', 'hash_pass_med_1'),
(1, 2, 3,    'Patricia', 'Vega Montes',    '40345678', 'patricia.vega@sanpablo.com',        '999333444', 'hash_pass_med_2'),
(2, 2, 7,    'Elena',    'Torres Cabrera', '41234567', 'elena.torres@clinicaint.com',       '998222333', 'hash_pass_med_3'),
-- Nuevos médicos
(1, 2, 4,    'Fernando', 'López Castillo',  '40678901', 'fernando.lopez@sanpablo.com',      '999666777', 'hash_pass_med_4'),
(2, 2, 6,    'Ricardo',  'Álvarez Guerra',  '41456789', 'ricardo.alvarez@clinicaint.com',   '998444555', 'hash_pass_med_5'),
(1, 2, 9,    'Carmen',   'Reyes Palomino',  '40789012', 'carmen.reyes@sanpablo.com',       '999777888', 'hash_pass_med_6'),
(3, 2, 10,   'Luis',     'Mendoza Paredes', '42123456', 'luis.mendoza@elgolf.com',          '997111222', 'hash_pass_med_7'),
(1, 2, 1,    'Diana',    'Huamán Salazar',  '40890123', 'diana.huaman@sanpablo.com',        '999888999', 'hash_pass_med_8'),
(1, 2, 3,    'Javier',   'Castro Núñez',    '40901234', 'javier.castro@sanpablo.com',       '999000111', 'hash_pass_med_9'),
(2, 2, 12,   'Marco',    'Guerra Silva',    '41678901', 'marco.guerra@clinicaint.com',      '998666777', 'hash_pass_med_10'),
(1, 2, NULL, 'Silvia',   'Ramos Pineda',    '41789012', 'silvia.ramos@sanpablo.com',        '999222444', 'hash_pass_med_11'),
(1, 2, 13,   'Hugo',     'Salinas Torres',  '41890123', 'hugo.salinas@sanpablo.com',        '999333555', 'hash_pass_med_12'),
(2, 2, NULL, 'Claudia',  'Mori Vargas',     '41901234', 'claudia.mori@clinicaint.com',      '998777888', 'hash_pass_med_13'),
(3, 2, 15,   'Raúl',     'Pizarro Delgado', '42012345', 'raul.pizarro@elgolf.com',          '997222333', 'hash_pass_med_14'),
(3, 2, 16,   'Verónica', 'Linares Cruz',    '42123457', 'veronica.linares@elgolf.com',      '997333444', 'hash_pass_med_15'),
(1, 2, 4,    'Miguel',   'Córdova Ríos',    '42234567', 'miguel.cordova@sanpablo.com',      '999444666', 'hash_pass_med_16'),
(2, 2, 6,    'Beatriz',  'Solís Huerta',    '42345678', 'beatriz.solis@clinicaint.com',     '998888999', 'hash_pass_med_17'),
(3, 2, 10,   'Tomás',    'Guerrero Meza',   '42456789', 'tomas.guerrero@elgolf.com',        '997444555', 'hash_pass_med_18'),
(1, 2, 1,    'Paola',    'Cárdenas Vega',   '42567890', 'paola.cardenas@sanpablo.com',      '999555777', 'hash_pass_med_19'),
(2, 2, 7,    'Lorena',   'Ponte Sánchez',   '42678901', 'lorena.ponte@clinicaint.com',      '998999000', 'hash_pass_med_20'),
(1, 2, 3,    'Daniel',   'Zambrano Gil',    '42789012', 'daniel.zambrano@sanpablo.com',     '999666888', 'hash_pass_med_21'),
(1, 2, 9,    'Andrea',   'Quispe Tapia',    '42890123', 'andrea.quispe@sanpablo.com',       '999777999', 'hash_pass_med_22'),
-- Enfermeros originales
(1, 3, 2,    'María',    'Gómez Paredes',   '40456789', 'maria.gomez@sanpablo.com',         '999444555', 'hash_pass_enf_1'),
(2, 3, 6,    'Jorge',    'Quispe Luna',     '41345678', 'jorge.quispe@clinicaint.com',      '998333444', 'hash_pass_enf_2'),
-- Enfermeros nuevos
(1, 3, 2,    'Rosa',     'Mamani Quispe',   '41012345', 'rosa.mamani@sanpablo.com',         '999111333', 'hash_pass_enf_3'),
(2, 3, 6,    'Pedro',    'Gutiérrez Ríos',  '41567890', 'pedro.gutierrez@clinicaint.com',   '998555666', 'hash_pass_enf_4');
GO

-- Mapa de UsuarioIDs (orden de inserción):
--  1=Carlos(Admin), 2=Sandra(Admin), 3=Roberto(Recep)
--  4=Alberto(Rivera-Cardio), 5=Patricia(Vega-Neuro), 6=Elena(Torres-Gineco)
--  7=Fernando(López-Ped), 8=Ricardo(Álvarez-Traum), 9=Carmen(Reyes-Onco)
--  10=Luis(Mendoza-MG), 11=Diana(Huamán-Cardio), 12=Javier(Castro-Neuro)
--  13=Marco(Guerra-Derma), 14=Silvia(Ramos-Derma), 15=Hugo(Salinas-Oftal)
--  16=Claudia(Mori-Oftal), 17=Raúl(Pizarro-Psico), 18=Verónica(Linares-Psico)
--  19=Miguel(Córdova-Ped), 20=Beatriz(Solís-Traum), 21=Tomás(Guerrero-MG)
--  22=Paola(Cárdenas-Cardio), 23=Lorena(Ponte-Gineco), 24=Daniel(Zambrano-Neuro)
--  25=Andrea(Quispe-Onco)
--  26=María(Gómez-Enf), 27=Jorge(Quispe-Enf), 28=Rosa(Mamani-Enf), 29=Pedro(Gutiérrez-Enf)

-- ============================================================================
-- 8. MÉDICOS
-- ============================================================================
INSERT INTO MEDICO (UsuarioID, EspecialidadID, DepartamentoID, NumeroColegiatura) VALUES
(4, 1, 1,  'CMP-45678'),   -- ID 1: Dr. Rivera     → Cardiología
(5, 2, 2,  'CMP-56789'),   -- ID 2: Dra. Vega      → Neurología
(6, 5, 5,  'CMP-78912'),   -- ID 3: Dra. Torres    → Ginecología
(7, 3, 3,  'CMP-67890'),   -- ID 4: Dr. López      → Pediatría
(8, 4, 4,  'CMP-89012'),   -- ID 5: Dr. Álvarez    → Traumatología
(9, 6, 7,  'CMP-90123'),   -- ID 6: Dra. Reyes     → Oncología
(10,7, 6,  'CMP-01234'),   -- ID 7: Dr. Mendoza    → Medicina General
(11,1, 1,  'CMP-12345'),   -- ID 8: Dra. Huamán    → Cardiología
(12,2, 2,  'CMP-23456'),   -- ID 9: Dr. Castro     → Neurología
(13,8, 8,  'CMP-34567'),   -- ID 10: Dr. Guerra    → Dermatología
(14,8, 8,  'CMP-45678_2'), -- ID 11: Dra. Ramos    → Dermatología
(15,9, 9,  'CMP-56789_2'), -- ID 12: Dr. Salinas   → Oftalmología
(16,9, 9,  'CMP-67891'),   -- ID 13: Dra. Mori     → Oftalmología
(17,10,10, 'CMP-78901'),   -- ID 14: Dr. Pizarro   → Psicología
(18,10,10, 'CMP-89012_2'), -- ID 15: Dra. Linares  → Psicología
(19,3, 3,  'CMP-90124'),   -- ID 16: Dr. Córdova   → Pediatría
(20,4, 4,  'CMP-01235'),   -- ID 17: Dra. Solís    → Traumatología
(21,7, 6,  'CMP-12346'),   -- ID 18: Dr. Guerrero  → Medicina General
(22,1, 1,  'CMP-23457'),   -- ID 19: Dra. Cárdenas → Cardiología
(23,5, 5,  'CMP-34568'),   -- ID 20: Dra. Ponte    → Ginecología
(24,2, 2,  'CMP-45679'),   -- ID 21: Dr. Zambrano  → Neurología
(25,6, 7,  'CMP-56780');   -- ID 22: Dra. Quispe   → Oncología
GO

-- ============================================================================
-- 9. HORARIOS (intervalo 60 min, patrones muy variados)
-- ============================================================================

-- [1] Dr. Rivera - Solo MAR y JUE 8-12
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(1, 2, '08:00', '12:00', 60), (1, 4, '08:00', '12:00', 60);
GO

-- [2] Dra. Vega - LUN, MIÉ, VIE 14-18
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(2, 1, '14:00', '18:00', 60), (2, 3, '14:00', '18:00', 60), (2, 5, '14:00', '18:00', 60);
GO

-- [3] Dra. Torres - LUN a VIE 9-13 (clásico)
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(3, 1, '09:00', '13:00', 60), (3, 2, '09:00', '13:00', 60), (3, 3, '09:00', '13:00', 60),
(3, 4, '09:00', '13:00', 60), (3, 5, '09:00', '13:00', 60);
GO

-- [4] Dr. López - Solo MIÉ 8-16
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(4, 3, '08:00', '16:00', 60);
GO

-- [5] Dr. Álvarez - LUN, MIÉ, VIE 14-20
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(5, 1, '14:00', '20:00', 60), (5, 3, '14:00', '20:00', 60), (5, 5, '14:00', '20:00', 60);
GO

-- [6] Dra. Reyes - MAR y JUE 17-22 (noche)
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(6, 2, '17:00', '22:00', 60), (6, 4, '17:00', '22:00', 60);
GO

-- [7] Dr. Mendoza - LUN a VIE 8-12
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(7, 1, '08:00', '12:00', 60), (7, 2, '08:00', '12:00', 60), (7, 3, '08:00', '12:00', 60),
(7, 4, '08:00', '12:00', 60), (7, 5, '08:00', '12:00', 60);
GO

-- [8] Dra. Huamán - Solo SÁB 8-16
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(8, 6, '08:00', '16:00', 60);
GO

-- [9] Dr. Castro - Solo DOM 8-14
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(9, 7, '08:00', '14:00', 60);
GO

-- [10] Dr. Guerra - MAR y JUE 18-22
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(10, 2, '18:00', '22:00', 60), (10, 4, '18:00', '22:00', 60);
GO

-- [11] Dra. Ramos - LUN, MIÉ, VIE 7-9 (early bird)
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(11, 1, '07:00', '09:00', 60), (11, 3, '07:00', '09:00', 60), (11, 5, '07:00', '09:00', 60);
GO

-- [12] Dr. Salinas - SÁB y DOM 9-17 (finde)
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(12, 6, '09:00', '17:00', 60), (12, 7, '09:00', '17:00', 60);
GO

-- [13] Dra. Mori - Solo MAR 8-18 (jornada extendida)
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(13, 2, '08:00', '18:00', 60);
GO

-- [14] Dr. Pizarro - LUN, MIÉ, VIE 18-22 (noche)
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(14, 1, '18:00', '22:00', 60), (14, 3, '18:00', '22:00', 60), (14, 5, '18:00', '22:00', 60);
GO

-- [15] Dra. Linares - Solo SÁB 8-12
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(15, 6, '08:00', '12:00', 60);
GO

-- [16] Dr. Córdova - LUN a VIE 22-02 (trasnoche)
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(16, 1, '22:00', '23:59', 60), (16, 2, '00:00', '02:00', 60),
(16, 2, '22:00', '23:59', 60), (16, 3, '00:00', '02:00', 60),
(16, 3, '22:00', '23:59', 60), (16, 4, '00:00', '02:00', 60),
(16, 4, '22:00', '23:59', 60), (16, 5, '00:00', '02:00', 60),
(16, 5, '22:00', '23:59', 60), (16, 6, '00:00', '02:00', 60);
GO

-- [17] Dra. Solís - LUN-MIÉ 6-10 + JUE-VIE 16-20 (mixto)
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(17, 1, '06:00', '10:00', 60), (17, 2, '06:00', '10:00', 60), (17, 3, '06:00', '10:00', 60),
(17, 4, '16:00', '20:00', 60), (17, 5, '16:00', '20:00', 60);
GO

-- [18] Dr. Guerrero - MIÉ-JUE 8-12 + SÁB 14-18
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(18, 3, '08:00', '12:00', 60), (18, 4, '08:00', '12:00', 60), (18, 6, '14:00', '18:00', 60);
GO

-- [19] Dra. Cárdenas - LUN y VIE 10-14
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(19, 1, '10:00', '14:00', 60), (19, 5, '10:00', '14:00', 60);
GO

-- [20] Dra. Ponte - JUE-VIE 17-21 + DOM 9-13
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(20, 4, '17:00', '21:00', 60), (20, 5, '17:00', '21:00', 60), (20, 7, '09:00', '13:00', 60);
GO

-- [21] Dr. Zambrano - LUN a VIE 13-17
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(21, 1, '13:00', '17:00', 60), (21, 2, '13:00', '17:00', 60), (21, 3, '13:00', '17:00', 60),
(21, 4, '13:00', '17:00', 60), (21, 5, '13:00', '17:00', 60);
GO

-- [22] Dra. Quispe - Solo MIÉ 14-20
INSERT INTO HORARIO_MEDICO (MedicoID, DiaSemana, HoraInicio, HoraFin, IntervaloCitas) VALUES
(22, 3, '14:00', '20:00', 60);
GO

-- ============================================================================
-- 10. ENFERMEROS
-- ============================================================================
INSERT INTO ENFERMERO (UsuarioID, DepartamentoID, NumeroLicencia, Turno) VALUES
(26, 1, 'CEP-12345', 'Mañana'),   -- María Gómez → Cardiovascular
(27, 4, 'CEP-67890', 'Tarde'),    -- Jorge Quispe → Traumatología
(28, 3, 'CEP-23456', 'Mañana'),   -- Rosa Mamani  → Pediatría
(29, 4, 'CEP-78901', 'Noche');    -- Pedro Gutiérrez → Traumatología
GO

-- ============================================================================
-- 11. PACIENTES
-- ============================================================================
INSERT INTO PACIENTE (ClinicalID, DNI, Nombre, Apellido, FechaNacimiento, Genero, Direccion, Telefono, Email, GrupoSanguineo, Alergias) VALUES
(1, '44556677', 'Juan',     'Pérez García',    '1980-03-15', 'Masculino', 'Jr. Las Flores 234, Miraflores', '987654321', 'juan.perez@gmail.com',    'O+',  'Penicilina'),
(1, '88776655', 'Ana',      'Martínez López',  '1992-07-22', 'Femenino',  'Av. Brasil 890, Jesús María',    '976543210', 'ana.martinez@gmail.com',  'A+',  NULL),
(1, '55443322', 'Carlos',   'Herrera Pinto',   '1975-11-05', 'Masculino', 'Calle Los Pinos 12, Surco',      '965432109', 'carlos.herrera@gmail.com','B+',  'Aspirina'),
(2, '66778899', 'Lucía',    'Delgado Ruiz',    '1988-04-10', 'Femenino',  'Av. Universitaria 567, SMP',     '954321098', 'lucia.delgado@gmail.com', 'AB-', NULL),
(2, '11223344', 'Miguel',   'Castro Vargas',   '2010-08-30', 'Masculino', 'Jr. Lima 456, Callao',           '943210987', NULL,                      'O-',  'Ibuprofeno'),
(1, '33445566', 'María',    'Torres Luna',     '1995-02-14', 'Femenino',  'Jr. Las Orquídeas 432, San Isidro','998877665','maria.torres@gmail.com',   'A+',  'Sulfa'),
(1, '22334455', 'José',     'Rodríguez Silva', '1970-09-08', 'Masculino', 'Av. Arequipa 1560, Lince',       '987766554', 'jose.rodriguez@gmail.com','O+',  NULL),
(3, '77889900', 'Sofía',    'Castillo Marín',  '2005-12-20', 'Femenino',  'Calle Los Olivos 89, Magdalena', '976655443', 'sofia.castillo@gmail.com','B-',  'Penicilina'),
(1, '55667788', 'Andrés',   'Paredes Vega',    '1988-06-30', 'Masculino', 'Av. La Marina 2450, San Miguel','965544332', 'andres.paredes@gmail.com','AB+', NULL),
(2, '12345678', 'Gabriela', 'Montes Rivas',    '1990-11-25', 'Femenino',  'Jr. Los Claveles 88, Surquillo', '954433221', 'gabriela.montes@gmail.com','O-', 'Ibuprofeno');
GO

-- ============================================================================
-- 12. AUTENTICACIÓN PACIENTES (portal público)
-- ============================================================================
INSERT INTO PACIENTE_AUTH (PacienteID, Email, PasswordHash) VALUES
(1, 'juan.perez@gmail.com',    'hash_paciente_1'),
(2, 'ana.martinez@gmail.com',  'hash_paciente_2'),
(3, 'carlos.herrera@gmail.com','hash_paciente_3'),
(4, 'lucia.delgado@gmail.com', 'hash_paciente_4');
GO

-- ============================================================================
-- 13. RESERVAS WEB (portal público)
-- ============================================================================
INSERT INTO RESERVA_WEB (PacienteID, NombreSolicitante, DNISolicitante, EmailSolicitante, TelefonoSolicitante, EspecialidadID, MedicoID, FechaHoraDeseada, MotivoConsulta, Estado, AceptaTerminos) VALUES
(1, 'Juan Pérez García',   '44556677', 'juan.perez@gmail.com',    '987654321', 1, 1, '2026-06-25 09:00:00', 'Dolor en el pecho al hacer ejercicio',     'Pendiente',   1),
(4, 'Lucía Delgado Ruiz',  '66778899', 'lucia.delgado@gmail.com', '954321098', 5, 3, '2026-06-26 10:00:00', 'Control ginecológico de rutina',            'Confirmada',  1),
(NULL, 'Pedro Ríos Cano',  '99887766', 'pedro.rios@outlook.com',  '932109876', 7, NULL,'2026-06-27 11:00:00','Dolor de cabeza frecuente y mareos',       'Pendiente',   1);
GO

-- ============================================================================
-- 14. CITAS (ocupar slots específicos según cada horario)
-- ============================================================================
INSERT INTO CITA (PacienteID, MedicoID, EspecialidadID, UbicacionID, FechaHora, DuracionMinutos, EstadoCita, MotivoConsulta, CreadoPorUsuarioID) VALUES
(1, 1, 1, 1, '2026-06-23 09:00:00', 60, 'Programada', 'Control post-operatorio cardíaco',          1),
(2, 2, 2, 3, '2026-06-22 14:00:00', 60, 'Programada', 'Seguimiento de migraña crónica',            3),
(4, 1, 1, 1, '2026-06-25 09:00:00', 60, 'Confirmada', 'Dolor en el pecho recurrente',              3),
(10,3, 5, 7, '2026-06-22 09:00:00', 60, 'Programada', 'Control prenatal',                          2),
(6, 4, 3, 4, '2026-06-24 09:00:00', 60, 'Programada', 'Control pediátrico de rutina',              1),
(7, 5, 4, 6, '2026-06-26 16:00:00', 60, 'Programada', 'Dolor lumbar crónico',                      1),
(8, 6, 6, 9, '2026-06-23 18:00:00', 60, 'Programada', 'Quimioterapia de seguimiento',              1),
(9, 7, 7, 10,'2026-06-23 08:00:00', 60, 'Programada', 'Control de presión arterial',               1),
(10,8, 1, 1, '2026-06-27 09:00:00', 60, 'Programada', 'Electrocardiograma de control',             1),
(3, 9, 2, 3, '2026-06-28 09:00:00', 60, 'Programada', 'Evaluación de cefaleas persistentes',       3),
(3, 10,8,12, '2026-06-23 19:00:00', 60, 'Programada', 'Evaluación de lunar sospechoso',            1),
(5, 12,9,13, '2026-06-27 10:00:00', 60, 'Programada', 'Examen de vista anual',                     2),
(4, 14,10,15,'2026-06-22 19:00:00', 60, 'Programada', 'Sesión de terapia semanal',                 1),
(8, 18,7,10, '2026-06-24 08:00:00', 60, 'Programada', 'Chequeo general',                           1);
GO

-- ============================================================================
-- 15. ADMISIONES
-- ============================================================================
INSERT INTO ADMISION (PacienteID, MedicoID, EnfermeroID, HabitacionID, CitaID, FechaIngreso, MotivoIngreso, DiagnosticoIngreso, Estado, CreadoPorUsuarioID) VALUES
(1, 1, 1, 2, NULL, '2026-06-16 14:30:00', 'Dolor torácico agudo con elevación del ST', 'Infarto agudo de miocardio anterolateral', 'Activa', 1),
(3, 2, NULL, 7, NULL, '2026-06-17 08:00:00', 'Crisis convulsiva en casa', 'Epilepsia focal sintomática', 'Activa', 3);
GO

-- ============================================================================
-- 16. HISTORIA CLÍNICA
-- ============================================================================
INSERT INTO HISTORIA_CLINICA (PacienteID, MedicoID, CitaID, AdmisionID, Anamnesis, Diagnostico, Tratamiento, Prescripcion) VALUES
(1, 1, NULL, 1, 'Paciente masculino de 46 años, tabaquismo leve, sin antecedentes cardíacos previos.', 'Infarto agudo de miocardio anterolateral (STEMI).', 'Angioplastia coronaria percutánea primaria (ICP). Stent en arteria descendente anterior.', 'Ácido acetilsalicílico 100mg/día, Clopidogrel 75mg/día, Atorvastatina 40mg/noche.'),
(2, 1, NULL, NULL, 'Paciente femenina de 34 años con HTA diagnosticada hace 2 años.', 'Hipertensión arterial estadio 1 en control.', 'Ajuste de medicación antihipertensiva. Dieta hiposódica. Control en 3 meses.', 'Losartán 50mg cada 12 horas. Control de PA en casa.'),
(3, 2, NULL, 2, 'Paciente masculino de 51 años, sin antecedentes neurológicos. Cefalea progresiva hace 3 semanas.', 'Epilepsia focal sintomática en estudio. Posible lesión estructural a descartar.', 'Hospitalización para monitoreo EEG continuo y resonancia magnética de urgencia.', 'Valproato de sodio 500mg cada 12 horas. Reposo absoluto.'),
(6, 4, NULL, NULL, 'Paciente femenina de 31 años, sin antecedentes relevantes.', 'Chequeo general sin hallazgos patológicos.', 'Seguimiento anual. Estilo de vida saludable.', 'Multivitamínico diario.'),
(7, 5, NULL, NULL, 'Paciente masculino de 56 años, trabajador de construcción.', 'Lumbalgia crónica por esfuerzo laboral. Discopatía L4-L5.', 'Fisioterapia 3 veces por semana. Reposo laboral 15 días.', 'Ketorolaco 10mg c/8h por 5 días. Relajante muscular.'),
(8, 6, NULL, NULL, 'Paciente femenina de 36 años. Cáncer de mama diagnosticado en 2024.', 'Carcinoma ductal infiltrante estadio IIB. Post-quimioterapia.', 'Continuar esquema de quimioterapia adyuvante. Control en 3 semanas.', 'Esquema ACT.');
GO

-- ============================================================================
-- 17. DOCUMENTOS ADJUNTOS
-- ============================================================================
INSERT INTO DOCUMENTO_ADJUNTO (HistorialID, BlobURL, NombreArchivo, TipoArchivo, TamanoKB, Descripcion, SubidoPorUsuarioID) VALUES
(1, 'https://storage.clinix.com/docs/ecg_perez_20260616.pdf',    'ecg_perez_20260616.pdf',    'PDF',  450, 'Electrocardiograma de ingreso con elevación del ST en V1-V4', 4),
(1, 'https://storage.clinix.com/docs/catlab_perez_20260617.pdf', 'catlab_perez_20260617.pdf', 'PDF',  820, 'Informe de cateterismo y angioplastia coronaria',             4),
(2, 'https://storage.clinix.com/docs/lab_martinez_20260618.pdf', 'lab_martinez_20260618.pdf', 'PDF',  210, 'Resultados analítica: perfil lipídico y función renal',       4),
(3, 'https://storage.clinix.com/docs/rm_herrera_20260618.jpeg',  'rm_herrera_20260618.jpeg',  'JPEG', 3200,'Imágenes de resonancia magnética cerebral - cortes axiales',  5);
GO

-- ============================================================================
-- 18. LOG DE AUDITORÍA
-- ============================================================================
INSERT INTO LOG_AUDITORIA (UsuarioID, Accion, Descripcion, TablaAfectada, RegistroID, IPOrigen) VALUES
(1, 'LOGIN',         'Inicio de sesión exitoso',                          NULL, NULL, '192.168.1.10'),
(4, 'LOGIN',         'Inicio de sesión exitoso',                          NULL, NULL, '192.168.1.11'),
(1, 'CREATE',        'Admisión registrada para paciente Juan Pérez',      'ADMISION', 1, '192.168.1.10'),
(3, 'CREATE',        'Cita programada para Carlos Herrera',               'CITA', 3, '192.168.1.12'),
(4, 'CREATE',        'Historia clínica registrada para admisión #1',      'HISTORIA_CLINICA', 1, '192.168.1.11'),
(2, 'LOGIN',         'Inicio de sesión exitoso en Clínica Internacional', NULL, NULL, '192.168.1.20'),
(1, 'EXECUTE_SEED',  'Ejecución de seed_data.sql completada',             NULL, NULL, '192.168.1.1');
GO

-- ============================================================================
-- 19. CIE10_DIAGNOSTICO - Diagnósticos CIE-10 por especialidad (MINSA Perú)
-- ============================================================================
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('A09', 7, 'Diarrea y gastroenteritis de presunto origen infeccioso', 'Enfermedades infecciosas intestinales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B34', 7, 'Infección viral de sitio no especificado', 'Enfermedades virales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('E78', 7, 'Hiperlipidemia no especificada', 'Trastornos del metabolismo lipídico', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J00', 7, 'Resfriado común', 'Infecciones agudas de las vías respiratorias superiores', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J06.9', 7, 'Infección aguda de las vías respiratorias superiores, no especificada', 'Infecciones agudas de las vías respiratorias superiores', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J15', 7, 'Neumonía bacteriana no clasificada en otra parte', 'Neumonía', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N39', 7, 'Trastorno del sistema urinario no especificado', 'Enfermedades del sistema urinario', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R05', 7, 'Tos', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R10', 7, 'Dolor abdominal y pélvico', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R50', 7, 'Fiebre de origen desconocido', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R51', 7, 'Cefalea', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R53', 7, 'Malestar y fatiga', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z00', 7, 'Examen general y reconocimiento de personas sin quejas', 'Exámenes de salud de rutina', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z23', 7, 'Necesidad de vacunación contra enfermedad bacteriana única', 'Vacunación', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z30', 7, 'Atención para anticoncepción', 'Anticoncepción', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('E78', 1, 'Hiperlipidemia no especificada', 'Trastornos del metabolismo lipídico', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I10', 1, 'Hipertensión esencial (primaria)', 'Enfermedades hipertensivas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I11', 1, 'Cardiopatía hipertensiva', 'Enfermedades hipertensivas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I20', 1, 'Angina de pecho', 'Cardiopatía isquémica', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I21', 1, 'Infarto agudo de miocardio', 'Cardiopatía isquémica', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I25', 1, 'Cardiopatía isquémica crónica', 'Cardiopatía isquémica', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I42', 1, 'Miocardiopatía', 'Miocardiopatías', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I47', 1, 'Taquicardia paroxística', 'Trastornos del ritmo cardíaco', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I48', 1, 'Fibrilación y aleteo auricular', 'Trastornos del ritmo cardíaco', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I49', 1, 'Otras arritmias cardíacas', 'Trastornos del ritmo cardíaco', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I50', 1, 'Insuficiencia cardíaca', 'Insuficiencia cardíaca', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I51', 1, 'Complicaciones de cardiopatía y descripción inadecuada', 'Enfermedades cardiovasculares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I63', 1, 'Infarto cerebral', 'Enfermedades cerebrovasculares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I64', 1, 'Accidente vascular encefálico agudo no especificado', 'Enfermedades cerebrovasculares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I70', 1, 'Aterosclerosis', 'Enfermedades arteriales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R00', 1, 'Palpitaciones', 'Síntomas cardiovasculares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F03', 2, 'Demencia no especificada', 'Demencia', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F07', 2, 'Trastorno orgánico de la personalidad', 'Trastornos de la personalidad orgánicos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G20', 2, 'Enfermedad de Parkinson', 'Enfermedades extrapiramidales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G30', 2, 'Enfermedad de Alzheimer', 'Enfermedades degenerativas del sistema nervioso', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G40', 2, 'Epilepsia', 'Epilepsia', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G43', 2, 'Migraña', 'Cefaleas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G44', 2, 'Otras cefaleas', 'Cefaleas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G45', 2, 'Ataques de isquemia cerebral transitoria', 'Enfermedades cerebrovasculares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G50', 2, 'Trastornos del nervio trigémino', 'Trastornos de nervios craneales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G54', 2, 'Trastornos de raíces y plexos nerviosos', 'Trastornos de raíces y plexos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G56', 2, 'Síndrome del túnel carpiano', 'Mononeuropatías', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G62', 2, 'Polineuropatía no especificada', 'Polineuropatías', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('G90', 2, 'Trastornos del sistema nervioso autónomo', 'Trastornos del SNA', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I63', 2, 'Infarto cerebral', 'Enfermedades cerebrovasculares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('I67', 2, 'Enfermedad cerebrovascular aterosclerótica', 'Enfermedades cerebrovasculares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R51', 2, 'Cefalea', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('A09', 3, 'Diarrea y gastroenteritis de presunto origen infeccioso', 'Enfermedades infecciosas intestinales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B05', 3, 'Sarampión', 'Enfermedades virales exantemáticas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B06', 3, 'Rubeola', 'Enfermedades virales exantemáticas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B15', 3, 'Hepatitis aguda tipo A', 'Hepatitis viral', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('E10', 3, 'Diabetes mellitus tipo 1', 'Diabetes mellitus', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H10', 3, 'Conjuntivitis', 'Conjuntivitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H66', 3, 'Otitis media supurativa', 'Otitis media', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J00', 3, 'Resfriado común', 'Infecciones agudas de las vías respiratorias superiores', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J02', 3, 'Faringitis aguda', 'Infecciones agudas de las vías respiratorias superiores', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J03', 3, 'Amigdalitis aguda', 'Infecciones agudas de las vías respiratorias superiores', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J06.9', 3, 'Infección aguda de las vías respiratorias superiores, no especificada', 'Infecciones agudas de las vías respiratorias superiores', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J15', 3, 'Neumonía bacteriana no clasificada en otra parte', 'Neumonía', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('J45', 3, 'Asma', 'Asma', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('K29', 3, 'Gastritis no especificada', 'Enfermedades del esófago, estómago y duodeno', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N39', 3, 'Trastorno del sistema urinario no especificado', 'Enfermedades del sistema urinario', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R05', 3, 'Tos', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R10', 3, 'Dolor abdominal y pélvico', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R50', 3, 'Fiebre de origen desconocido', 'Síntomas generales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z23', 3, 'Necesidad de vacunación contra enfermedad bacteriana única', 'Vacunación', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z27', 3, 'Necesidad de vacunación contra combinaciones de enfermedades', 'Vacunación', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M13', 4, 'Artritis no especificada', 'Artritis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M16', 4, 'Coxartrosis (artrosis de cadera)', 'Artrosis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M17', 4, 'Gonartrosis (artrosis de rodilla)', 'Artrosis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M19', 4, 'Artrosis no especificada', 'Artrosis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M23', 4, 'Trastorno interno de rodilla', 'Trastornos articulares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M25', 4, 'Otros trastornos articulares no clasificados', 'Trastornos articulares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M40', 4, 'Cifosis y lordosis', 'Deformidades de la columna', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M41', 4, 'Escoliosis', 'Deformidades de la columna', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M43', 4, 'Otras deformidades de la columna', 'Deformidades de la columna', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M48', 4, 'Estenosis del conducto raquídeo', 'Espondilopatías', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M51', 4, 'Trastorno de disco lumbar', 'Trastornos de disco intervertebral', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M54', 4, 'Lumbago (dolor en la espalda baja)', 'Dorsopatías', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M75', 4, 'Hombro doloroso', 'Lesiones del hombro', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('M79', 4, 'Otros trastornos de los tejidos blandos', 'Trastornos de tejidos blandos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S06', 4, 'Traumatismo intracraneal', 'Traumatismos de la cabeza', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S22', 4, 'Fractura de costilla', 'Fracturas del tórax', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S42', 4, 'Fractura de húmero', 'Fracturas del miembro superior', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S52', 4, 'Fractura de antebrazo', 'Fracturas del miembro superior', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S62', 4, 'Fractura de mano', 'Fracturas del miembro superior', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S72', 4, 'Fractura de fémur', 'Fracturas del miembro inferior', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S82', 4, 'Fractura de pierna', 'Fracturas del miembro inferior', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S83', 4, 'Luxación de rodilla', 'Luxaciones', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('S93', 4, 'Luxación de tobillo', 'Luxaciones', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('T14', 4, 'Traumatismo de región no especificada del cuerpo', 'Traumatismos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C53', 5, 'Neoplasia maligna del cuello uterino', 'Neoplasias malignas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('D05', 5, 'Carcinoma in situ de mama', 'Neoplasias in situ', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('D25', 5, 'Leiomioma del útero', 'Neoplasias benignas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('D26', 5, 'Otros neoplasmas benignos del útero', 'Neoplasias benignas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('E28', 5, 'Disfunción ovárica', 'Trastornos ováricos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N20', 5, 'Cálculo del riñón y uréter', 'Litiasis urinaria', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N23', 5, 'Cólico renal no especificado', 'Litiasis urinaria', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N30', 5, 'Cistitis', 'Cistitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N39', 5, 'Trastorno del sistema urinario no especificado', 'Enfermedades del sistema urinario', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N61', 5, 'Trastornos inflamatorios de la mama', 'Trastornos de la mama', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N63', 5, 'Nódulo mamario no especificado', 'Trastornos de la mama', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N64', 5, 'Otros trastornos de la mama', 'Trastornos de la mama', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N70', 5, 'Salpingitis y ooforitis', 'Enfermedades inflamatorias pélvicas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N72', 5, 'Enfermedad inflamatoria del cuello uterino', 'Enfermedades inflamatorias pélvicas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N76', 5, 'Inflamación de la vagina y vulva', 'Enfermedades inflamatorias pélvicas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N80', 5, 'Endometriosis', 'Endometriosis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N81', 5, 'Prolapso genital femenino', 'Prolapso genital', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N85', 5, 'Otros trastornos no inflamatorios del útero', 'Trastornos uterinos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N91', 5, 'Ausencia de menstruación', 'Trastornos menstruales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N92', 5, 'Menstruación excesiva o irregular', 'Trastornos menstruales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N93', 5, 'Sangrado uterino anormal', 'Trastornos menstruales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('N95', 5, 'Trastornos menopáusicos y perimenopáusicos', 'Trastornos menopáusicos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z01', 5, 'Examen ginecológico', 'Exámenes de salud de rutina', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z12', 5, 'Examen de detección de neoplasias malignas', 'Exámenes de salud de rutina', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z30', 5, 'Atención para anticoncepción', 'Anticoncepción', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z32', 5, 'Examen de embarazo', 'Atención materna', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C00', 6, 'Neoplasia maligna del labio', 'Neoplasias malignas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C16', 6, 'Neoplasia maligna del estómago', 'Neoplasias malignas del tracto digestivo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C18', 6, 'Neoplasia maligna del colon', 'Neoplasias malignas del tracto digestivo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C22', 6, 'Neoplasia maligna del hígado', 'Neoplasias malignas del tracto digestivo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C25', 6, 'Neoplasia maligna del páncreas', 'Neoplasias malignas del tracto digestivo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C34', 6, 'Neoplasia maligna de bronquio y pulmón', 'Neoplasias malignas respiratorias', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C50', 6, 'Neoplasia maligna de la mama', 'Neoplasias malignas de mama', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C53', 6, 'Neoplasia maligna del cuello uterino', 'Neoplasias malignas ginecológicas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C56', 6, 'Neoplasia maligna del ovario', 'Neoplasias malignas ginecológicas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C61', 6, 'Neoplasia maligna de la próstata', 'Neoplasias malignas urológicas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C64', 6, 'Neoplasia maligna del riñón', 'Neoplasias malignas urológicas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C67', 6, 'Neoplasia maligna de la vejiga', 'Neoplasias malignas urológicas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C71', 6, 'Neoplasia maligna del encéfalo', 'Neoplasias malignas del SNC', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C73', 6, 'Neoplasia maligna de la glándula tiroides', 'Neoplasias malignas endócrinas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C81', 6, 'Enfermedad de Hodgkin', 'Neoplasias malignas linfáticas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C82', 6, 'Linfoma no Hodgkin', 'Neoplasias malignas linfáticas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C91', 6, 'Leucemia linfoide', 'Leucemias', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('C92', 6, 'Leucemia mieloide', 'Leucemias', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('D05', 6, 'Carcinoma in situ de mama', 'Neoplasias in situ', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('D09', 6, 'Carcinoma in situ de otros sitios', 'Neoplasias in situ', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('A63', 8, 'Otras enfermedades de transmisión principalmente sexual', 'ETS', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B00', 8, 'Infecciones por virus del herpes', 'Enfermedades virales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B02', 8, 'Herpes zóster', 'Enfermedades virales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B07', 8, 'Verrugas virales', 'Enfermedades virales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B35', 8, 'Dermatofitosis (tiña)', 'Micosis superficiales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B36', 8, 'Otras micosis superficiales', 'Micosis superficiales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('B86', 8, 'Escabiosis (sarna)', 'Infestaciones', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L00', 8, 'Síndrome de piel escaldada estafilocócica', 'Infecciones de la piel', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L01', 8, 'Impétigo', 'Infecciones de la piel', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L02', 8, 'Absceso cutáneo, forúnculo y ántrax', 'Infecciones de la piel', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L03', 8, 'Celulitis', 'Infecciones de la piel', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L20', 8, 'Dermatitis atópica (eczema)', 'Dermatitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L21', 8, 'Dermatitis seborreica', 'Dermatitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L23', 8, 'Dermatitis alérgica de contacto', 'Dermatitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L25', 8, 'Dermatitis de contacto no especificada', 'Dermatitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L30', 8, 'Otra dermatitis no especificada', 'Dermatitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L40', 8, 'Psoriasis', 'Psoriasis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L50', 8, 'Urticaria', 'Urticaria', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L60', 8, 'Trastornos de las uñas', 'Trastornos ungueales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L70', 8, 'Acné', 'Acné', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L81', 8, 'Trastornos de la pigmentación', 'Trastornos pigmentarios', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L89', 8, 'Úlcera de decúbito', 'Úlceras', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L90', 8, 'Trastornos atróficos de la piel', 'Trastornos cutáneos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L91', 8, 'Trastornos hipertróficos de la piel', 'Trastornos cutáneos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('L92', 8, 'Trastornos granulomatosos de la piel', 'Trastornos cutáneos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R21', 8, 'Salpullido y erupción cutánea', 'Síntomas cutáneos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H00', 9, 'Orzuelo y calacio', 'Trastornos del párpado', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H01', 9, 'Blefaritis', 'Trastornos del párpado', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H02', 9, 'Otros trastornos del párpado', 'Trastornos del párpado', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H04', 9, 'Trastornos del aparato lagrimal', 'Trastornos lagrimales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H10', 9, 'Conjuntivitis', 'Conjuntivitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H11', 9, 'Otros trastornos de la conjuntiva', 'Conjuntivitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H15', 9, 'Trastornos de la esclerótica', 'Trastornos esclerales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H16', 9, 'Queratitis', 'Queratitis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H18', 9, 'Otros trastornos de la córnea', 'Trastornos corneales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H20', 9, 'Iridociclitis (uveítis anterior)', 'Trastornos del iris', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H25', 9, 'Catarata senil', 'Cataratas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H26', 9, 'Otras cataratas', 'Cataratas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H27', 9, 'Otros trastornos del cristalino', 'Cataratas', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H33', 9, 'Desprendimiento de retina', 'Trastornos retinianos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H35', 9, 'Otros trastornos de la retina', 'Trastornos retinianos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H40', 9, 'Glaucoma', 'Glaucoma', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H43', 9, 'Trastornos del vítreo', 'Trastornos vítreos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H46', 9, 'Neuritis óptica', 'Trastornos del nervio óptico', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H52', 9, 'Trastornos de la refracción y acomodación', 'Trastornos refractivos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H53', 9, 'Alteraciones visuales', 'Alteraciones visuales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H54', 9, 'Ceguera', 'Alteraciones visuales', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('H57', 9, 'Otros trastornos del ojo', 'Trastornos oculares', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('Z01', 9, 'Examen oftalmológico', 'Exámenes de salud de rutina', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F10', 10, 'Trastornos mentales y del comportamiento por consumo de alcohol', 'Trastornos por consumo de sustancias', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F11', 10, 'Trastornos mentales por consumo de opiáceos', 'Trastornos por consumo de sustancias', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F12', 10, 'Trastornos mentales por consumo de cannabis', 'Trastornos por consumo de sustancias', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F17', 10, 'Trastornos mentales por consumo de tabaco', 'Trastornos por consumo de sustancias', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F20', 10, 'Esquizofrenia', 'Esquizofrenia', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F25', 10, 'Trastorno esquizoafectivo', 'Trastornos esquizoafectivos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F29', 10, 'Psicosis no orgánica no especificada', 'Psicosis', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F31', 10, 'Trastorno bipolar', 'Trastornos del estado de ánimo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F32', 10, 'Episodio depresivo', 'Trastornos del estado de ánimo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F33', 10, 'Trastorno depresivo recurrente', 'Trastornos del estado de ánimo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F34', 10, 'Trastornos del estado de ánimo persistentes', 'Trastornos del estado de ánimo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F40', 10, 'Trastorno fóbico', 'Trastornos de ansiedad', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F41', 10, 'Trastorno de ansiedad generalizada', 'Trastornos de ansiedad', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F42', 10, 'Trastorno obsesivo-compulsivo', 'Trastornos de ansiedad', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F43', 10, 'Reacción al estrés grave y trastornos de adaptación', 'Trastornos de ansiedad', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F44', 10, 'Trastorno disociativo', 'Trastornos disociativos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F45', 10, 'Trastorno somatomorfo', 'Trastornos somatomorfos', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F50', 10, 'Trastorno de la conducta alimentaria', 'Trastornos alimentarios', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F51', 10, 'Trastorno del sueño no orgánico', 'Trastornos del sueño', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F60', 10, 'Trastorno específico de la personalidad', 'Trastornos de la personalidad', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F70', 10, 'Discapacidad intelectual leve', 'Discapacidad intelectual', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F80', 10, 'Trastorno del desarrollo del habla', 'Trastornos del desarrollo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F84', 10, 'Autismo infantil', 'Trastornos del desarrollo', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F90', 10, 'Trastorno hipercinético (TDAH)', 'Trastornos del comportamiento', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F91', 10, 'Trastorno de la conducta', 'Trastornos del comportamiento', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F93', 10, 'Trastorno emocional de inicio en la infancia', 'Trastornos emocionales infantiles', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('F98', 10, 'Otros trastornos emocionales y del comportamiento infantiles', 'Trastornos emocionales infantiles', 1);
INSERT INTO CIE10_DIAGNOSTICO (Codigo, EspecialidadID, Descripcion, Categoria, Activo) VALUES ('R45', 10, 'Inquietud y agitación', 'Síntomas emocionales', 1);
GO

PRINT 'Seed data cargada exitosamente.';
GO
