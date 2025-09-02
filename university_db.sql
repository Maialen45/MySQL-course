CREATE SCHEMA `university_db` ;

CREATE TABLE `university_db`.`estudiantes` (
  `estudiantes_id` INT NOT NULL AUTO_INCREMENT,
  `estudiantes_nombre` VARCHAR(90) NOT NULL,
  `estudiantes_email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`estudiantes_id`),
  UNIQUE INDEX `estudiantes_id_UNIQUE` (`estudiantes_id` ASC) VISIBLE,
  UNIQUE INDEX `estudiantes_email_UNIQUE` (`estudiantes_email` ASC) VISIBLE);

CREATE TABLE `university_db`.`profesores` (
  `profesores_id` INT NOT NULL AUTO_INCREMENT,
  `profesores_nombre` VARCHAR(90) NOT NULL,
  `profesores_email` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`profesores_id`),
  UNIQUE INDEX `profesores_id_UNIQUE` (`profesores_id` ASC) VISIBLE,
  UNIQUE INDEX `profesores_email_UNIQUE` (`profesores_email` ASC) VISIBLE);

CREATE TABLE `university_db`.`cursos` (
  `cursos_id` INT NOT NULL AUTO_INCREMENT,
  `cursos_nombre` VARCHAR(100) NOT NULL,
  `cursos_profesores_id` INT NOT NULL,
  PRIMARY KEY (`cursos_id`),
  UNIQUE INDEX `cursos_id_UNIQUE` (`cursos_id` ASC) VISIBLE,
  UNIQUE INDEX `cursos_nombre_UNIQUE` (`cursos_nombre` ASC) VISIBLE,
  INDEX `cursos_profesores_id_idx` (`cursos_profesores_id` ASC) VISIBLE,
  CONSTRAINT `cursos_profesores_id`
    FOREIGN KEY (`cursos_profesores_id`)
    REFERENCES `university_db`.`profesores` (`profesores_id`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION);

CREATE TABLE `university_db`.`calificaciones` (
  `calificaciones_id` INT NOT NULL AUTO_INCREMENT,
  `calificaciones_resultado` DECIMAL NOT NULL,
  `calificaciones_estudiantes_id` INT NOT NULL,
  `calificaciones_cursos_id` INT NOT NULL,
  PRIMARY KEY (`calificaciones_id`),
  UNIQUE INDEX `calificaciones_id_UNIQUE` (`calificaciones_id` ASC) VISIBLE,
  INDEX `calificaciones_cursos_id_idx` (`calificaciones_cursos_id` ASC) VISIBLE,
  INDEX `calificaciones_estudiantes_id_idx` (`calificaciones_estudiantes_id` ASC) VISIBLE,
  CONSTRAINT `calificaciones_cursos_id`
    FOREIGN KEY (`calificaciones_cursos_id`)
    REFERENCES `university_db`.`cursos` (`cursos_id`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION,
  CONSTRAINT `calificaciones_estudiantes_id`
    FOREIGN KEY (`calificaciones_estudiantes_id`)
    REFERENCES `university_db`.`estudiantes` (`estudiantes_id`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION);


USE university_db;

INSERT INTO profesores (profesores_nombre, profesores_email)
VALUES ('Fran', 'fran@profesor.com');
INSERT INTO profesores (profesores_nombre, profesores_email)
VALUES ('Merche', 'merche@profesor.com');
INSERT INTO profesores (profesores_nombre, profesores_email)
VALUES ('Ramón', 'ramon@profesor.com');
INSERT INTO profesores (profesores_nombre, profesores_email)
VALUES ('Carla', 'carla@profesor.com');

INSERT INTO estudiantes (estudiantes_nombre, estudiantes_email)
VALUES ('Pedro', 'pedro@test.com');
INSERT INTO estudiantes (estudiantes_nombre, estudiantes_email)
VALUES ('Juan', 'juan@test.com');
INSERT INTO estudiantes (estudiantes_nombre, estudiantes_email)
VALUES ('Marta', 'marta@test.com');
INSERT INTO estudiantes (estudiantes_nombre, estudiantes_email)
VALUES ('Ana', 'ana@test.com');
INSERT INTO estudiantes (estudiantes_nombre, estudiantes_email)
VALUES ('Sara', 'sara@test.com');
INSERT INTO estudiantes (estudiantes_nombre, estudiantes_email)
VALUES ('Jose', 'jose@test.com');

INSERT INTO cursos (cursos_nombre, cursos_profesores_id)
VALUES ('Geología', 1);
INSERT INTO cursos (cursos_nombre, cursos_profesores_id)
VALUES ('Biología', 2);
INSERT INTO cursos (cursos_nombre, cursos_profesores_id)
VALUES ('Química', 3);
INSERT INTO cursos (cursos_nombre, cursos_profesores_id)
VALUES ('Física', 4);
INSERT INTO cursos (cursos_nombre, cursos_profesores_id)
VALUES ('Matemáticas', 4);
INSERT INTO cursos (cursos_nombre, cursos_profesores_id)
VALUES ('Anatomía', 2);
INSERT INTO cursos (cursos_nombre, cursos_profesores_id)
VALUES ('Álgebra', 4);

INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (9, 1, 2);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (6, 1, 4);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (10, 2, 2);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (7, 2, 3);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (7, 2, 4);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (6, 3, 1);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (4, 3, 4);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (7, 4, 2);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (7, 4, 3);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (5, 5, 3);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (6, 5, 4);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (9, 6, 1);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (10, 6, 2);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (8, 6, 3);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (9, 4, 5);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (9, 1, 5);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (7, 5, 6);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (4, 6, 6);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (6, 2, 6);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (6, 3, 7);
INSERT INTO calificaciones (calificaciones_resultado, calificaciones_estudiantes_id, calificaciones_cursos_id)
VALUES (7, 1, 7);

-- The average grade that is given by each professor
SELECT p.profesores_nombre, AVG(ca.calificaciones_resultado) AS media
FROM calificaciones ca
JOIN cursos cu
ON ca.calificaciones_cursos_id = cu.cursos_id
JOIN profesores p
ON cu.cursos_profesores_id = p.profesores_id
GROUP BY p.profesores_nombre;

-- The top grades for each student
SELECT e.estudiantes_nombre, MAX(ca.calificaciones_resultado)
FROM calificaciones ca
JOIN estudiantes e
ON ca.calificaciones_estudiantes_id = e.estudiantes_id
GROUP BY estudiantes_nombre;

-- Sort students by the courses that they are enrolled in
SELECT e.estudiantes_nombre, cu.cursos_nombre
FROM estudiantes e
JOIN calificaciones ca
ON ca.calificaciones_estudiantes_id = e.estudiantes_id
JOIN cursos cu
ON ca.calificaciones_cursos_id = cursos_id
ORDER BY e.estudiantes_nombre, cu.cursos_nombre;

-- Create a summary report of courses and their average grades
SELECT cu.cursos_nombre, AVG(ca.calificaciones_resultado) AS media
FROM calificaciones ca
JOIN cursos cu
ON ca.calificaciones_cursos_id = cu.cursos_id
GROUP BY cu.cursos_nombre
ORDER BY media ASC;

-- Finding which student and professor have the most courses in common
SELECT p.profesores_nombre, e.estudiantes_nombre, COUNT(*) AS cursos_comun
FROM calificaciones ca
JOIN estudiantes e
ON ca.calificaciones_estudiantes_id = e.estudiantes_id
JOIN cursos cu
ON ca.calificaciones_cursos_id = cu.cursos_id
JOIN profesores p
ON cu.cursos_profesores_id = p.profesores_id
GROUP BY p.profesores_nombre, e.estudiantes_nombre
ORDER BY cursos_comun DESC;
