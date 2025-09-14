
-- agrego 5 estudiantes--

INSERT INTO estudiantes(nombre, edad )
VALUES 
('Damian Lopez', 20),
('Joaquin Martinez',22),
('Andrea Perez',19), 
('Belen Gonzalez',21), 
('Tamara Alvarez',23),
('Laura Vera', 24);

SELECT* FROM estudiantes;

-- agrego 4 cursos --
INSERT INTO cursos(nombre, duracion)
VALUES 
('Introducción a Python','10 semanas'), 
('Java desde cero','8 semanas'), 
('Ciberseguridad','5 semanas'), 
('Excel Avanzado ','4 semanas');
SELECT *
FROM cursos;

-- Asociar a cuatro de los estudiantes a al menos dos de los cursos dados de alta --
 INSERT INTO inscripciones(cursos_id_curso, estudiantes_id_estudiante)
VALUES 
(1,2),
(2,4), 
(4,1);
 INSERT INTO inscripciones(cursos_id_curso, estudiantes_id_estudiante)
VALUES 
(3,5);
INSERT INTO inscripciones(cursos_id_curso, estudiantes_id_estudiante)
VALUES
(1,5),
(3,4),
(3,1);

-- Proyecta a todos los estudiantes y sus respectivos cursos --
SELECT * FROM ESTUDIANTES;
SELECT * FROM CURSOS;
SELECT* FROM inscripciones;
SELECT e.nombre AS estudiante,  c.nombre AS curso, c.duracion
FROM estudiantes e
JOIN inscripciones i ON e.id_estudiante = i.estudiantes_id_estudiante
JOIN cursos c ON i.cursos_id_curso = c.id_curso;

-- Proyecta todos los estudiantes que están inscritos en un curso específico, utilizando el nombre del curso como criterio de búsqueda.--

SELECT e.nombre AS estudiante, c.nombre AS curso 
FROM estudiantes e
JOIN inscripciones i ON e.id_estudiante = i.estudiantes_id_estudiante
JOIN cursos c ON i.cursos_id_curso = c.id_curso
WHERE c.nombre = 'Java desde cero';

-- Proyecta todos los cursos en los que está inscrito un estudiante específico, utilizando su nombre como criterio de búsqueda.--
SELECT c.nombre AS curso, e.nombre AS estudiante 
FROM cursos c
JOIN inscripciones i ON c.id_curso = i.cursos_id_curso
JOIN estudiantes e ON i.estudiantes_id_estudiante = e.id_estudiante
WHERE e.nombre = 'Tamara Alvarez';

-- Proyecta todos los cursos en los que está inscrito un estudiante específico, utilizando su nombre como criterio de búsqueda.--
SELECT c.nombre AS curso,
COUNT(i.estudiantes_id_estudiante) AS total_estudiantes
FROM cursos c
LEFT JOIN inscripciones i ON  c.id_curso = i.cursos_id_curso
GROUP BY c.nombre;
-- Encuentra los estudiantes que no están inscritos en ningún curso.--
SELECT e.id_estudiante, e.nombre, i.estudiantes_id_estudiante
FROM estudiantes e 
LEFT JOIN inscripciones i ON e.id_estudiante = i.estudiantes_id_estudiante
ORDER BY e.id_estudiante;




