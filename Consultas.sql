--Consultas 

--1.

SELECT 
    p.nombre AS nombre_paciente, 
    m.nombre_medico, 
    c.fecha_cita, 
    e.especialidad
FROM Citas c
JOIN Paciente p ON c.id_paciente = p.cedula
JOIN medico m ON c.id_medico = m.cedula_medico
JOIN Especialidad e ON m.cedula_medico = e.cedula_medico;

--2.

SELECT 
    a.nombre_asistente, 
    a.apellido_asistente, 
    m.nombre_medico, 
    e.especialidad
FROM Asistentes a
JOIN medico m ON a.cedula_medico = m.cedula_medico
JOIN Especialidad e ON m.cedula_medico = e.cedula_medico
WHERE e.especialidad IN ('Gastroenterología', 'Urología');

--3.

SELECT * FROM Paciente p
JOIN Citas c ON p.cedula = c.id_paciente
WHERE p.edad < 50 
  AND c.entrada IS NOT NULL 
  AND c.salida IS NOT NULL;

--4.

SELECT 
    m.nombre_medico, 
    m.apellido_medico, 
    COUNT(c.id_paciente) AS total_pacientes
FROM medico m
LEFT JOIN Citas c ON m.cedula_medico = c.id_medico
GROUP BY m.cedula_medico, m.nombre_medico, m.apellido_medico;

--5.

SELECT 
    genero, 
    COUNT(*) AS cantidad
FROM Paciente
GROUP BY genero;

--6.

-- Parte A: Borrar pacientes que ya salieron (tienen fecha de salida)
DELETE FROM Citas 
WHERE salida IS NOT NULL;

-- Parte B: Actualizar fecha de entrada para los que siguen ahí al día de hoy
UPDATE Citas
SET entrada = CURRENT_DATE
WHERE salida IS NULL;