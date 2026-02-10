PRAGMA foreign_keys = ON;


DROP TABLE IF EXISTS categories_tags;
DROP TABLE IF EXISTS articles_categories;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS articles;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
);

CREATE TABLE articles (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    content TEXT,
    user_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL
);

CREATE TABLE tags (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    color TEXT
);

CREATE TABLE articles_categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    article_id INTEGER NOT NULL,
    category_id INTEGER NOT NULL,
    FOREIGN KEY (article_id) REFERENCES articles(id),
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE categories_tags (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER NOT NULL,
    tag_id INTEGER NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id),
    FOREIGN KEY (tag_id) REFERENCES tags(id)
);

INSERT INTO users (name)
VALUES ('Alice');

INSERT INTO articles (title, content, user_id)
VALUES ('Mon premier article', 'Contenu de test', 1);

INSERT INTO categories (title)
VALUES ('Tech');

INSERT INTO tags (title, color)
VALUES ('Ruby', 'red');

INSERT INTO articles_categories (article_id, category_id)
VALUES (1, 1);

INSERT INTO categories_tags (category_id, tag_id)
VALUES (1, 1);
