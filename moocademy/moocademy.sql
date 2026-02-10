PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS lessons;
DROP TABLE IF EXISTS courses;

CREATE TABLE courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE lessons (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    body TEXT NOT NULL,
    course_id INTEGER NOT NULL,
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

INSERT INTO courses (title, description)
VALUES ('Introduction à Ruby', 'Cours complet pour apprendre les bases de Ruby');

INSERT INTO lessons (title, body, course_id)
VALUES ('Variables en Ruby', 'Les variables permettent de stocker des valeurs.', 1);

INSERT INTO lessons (title, body, course_id)
VALUES ('Méthodes en Ruby', 'Les méthodes permettent de structurer votre code.', 1);
