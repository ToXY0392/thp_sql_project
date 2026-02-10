PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS links;

CREATE TABLE links (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    url TEXT NOT NULL
);

CREATE TABLE comments (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    content TEXT NOT NULL,
    link_id INTEGER,
    parent_comment_id INTEGER,
    FOREIGN KEY (link_id) REFERENCES links(id),
    FOREIGN KEY (parent_comment_id) REFERENCES comments(id)
);

INSERT INTO links (title, url)
VALUES ('Hacker News clone', 'https://example.com');

INSERT INTO comments (content, link_id, parent_comment_id)
VALUES ('Premier commentaire', 1, NULL);

INSERT INTO comments (content, link_id, parent_comment_id)
VALUES ('Réponse au premier commentaire', 1, 1);
