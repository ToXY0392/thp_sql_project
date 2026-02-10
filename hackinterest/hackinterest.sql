PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS pins;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
);

CREATE TABLE pins (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    image_url TEXT NOT NULL,
    user_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE comments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    content TEXT NOT NULL,
    pin_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    FOREIGN KEY (pin_id) REFERENCES pins(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO users (name)
VALUES ('Alice');

INSERT INTO pins (image_url, user_id)
VALUES ('https://image.example.com/pin1.png', 1);

INSERT INTO comments (content, pin_id, user_id)
VALUES ('Super image !', 1, 1);
