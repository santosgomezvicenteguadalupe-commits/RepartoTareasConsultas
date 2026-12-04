-- AÑADO MÁS FILAS A LA TABLA PARA PROBAR EL SELECT CON INNER JOIN
INSERT INTO reparto (idPersona, idTarea, fecha) VALUES
('1', '2', '2026-12-2'),
('2', '3', '2026-12-2'),
('3', '1', '2026-12-2'),
('1', '3', '2026-12-3'),
('2', '1', '2026-12-3'),
('3', '2', '2026-12-3');

-- ESTA CONSULTA SACA LOS USUARIOS, LAS FILAS Y SUS RESPECTIVOS ID SI TIENEN UNA TAREA EL DIA DE HOY.
SELECT tareas.idTarea, nombreTarea, personas.idPersona, nombrePersona
FROM reparto INNER JOIN tareas ON reparto.idTarea = tareas.idTarea
INNER JOIN personas ON reparto.idPersona = personas.idPersona
WHERE fecha=CURRENT_DATE();

-- ESTA CONSULTA SACA LA TAREAS DE UN USUARIO CONCRETO EN UNA FECHA CONCRETA.
SELECT tareas.idTarea, nombreTarea
FROM reparto INNER JOIN tareas ON reparto.idTarea = tareas.idTarea
INNER JOIN personas ON reparto.idPersona = personas.idPersona
WHERE fecha='2026-12-03' AND personas.nombrePersona='Juanjo';

-- ESTA CONSULTA SACA LA PERSONA A LA QUE LE TOCA UNA TAREA EN UNA FECHA EN CONCRETO.
SELECT personas.idPersona, nombrePersona
FROM reparto INNER JOIN tareas ON reparto.idTarea = tareas.idTarea
INNER JOIN personas ON reparto.idPersona = personas.idPersona
WHERE fecha='2026-12-03' AND tareas.nombreTarea='Fregar platos';
