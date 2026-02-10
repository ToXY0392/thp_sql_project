# THP – SQL Databases & Queries Project

This project is a complete introduction to relational databases using **SQLite3**.  
It was created during The Hacking Project bootcamp to practice SQL fundamentals, database modeling, CRUD operations, joins, and data querying using a real dataset.

---

## 📁 File Tree: `thp-sql-project`

```
thp-sql-project/
├── blog
│   ├── blog.sql
│   ├── blog.sqlite
│   └── blog_schema.md
├── hacking_class
│   ├── hacking_class.sql
│   ├── hacking_class.sqlite
│   └── hacking_class_schema.md
├── hacking_news
│   ├── hacking_news.sql
│   ├── hacking_news.sqlite
│   └── hacking_news_schema.md
├── hackinterest
│   ├── hackinterest.sql
│   ├── hackinterest.sqlite
│   └── hackinterest_schema.md
├── moocademy
│   ├── moocademy.sql
│   ├── moocademy.sqlite
│   └── moocademy_schema.md
└── music
    ├── music.sqlite
    └── music_queries.txt
```

---

# 📝 BLOG DATABASE

## ▶️ Enter database:
```bash
cd blog
sqlite3 blog.sqlite
```

## 🔁 Rebuild database:
```bash
sqlite3 blog.sqlite < blog.sql
```

## 📄 List tables:
```sql
.tables
```

## 🧪 Example query:
```sql
SELECT * FROM users;
```

---

# 📝 HACKING CLASS DATABASE

## ▶️ Enter database:
```bash
cd hacking_class
sqlite3 hacking_class.sqlite
```

## 🔁 Rebuild:
```bash
sqlite3 hacking_class.sqlite < hacking_class.sql
```

## 📄 List tables:
```sql
.tables
```

## 🧪 Example query:
```sql
SELECT * FROM courses;
```

---

# 📝 HACKING NEWS DATABASE

## ▶️ Enter:
```bash
cd hacking_news
sqlite3 hacking_news.sqlite
```

## 🔁 Rebuild:
```bash
sqlite3 hacking_news.sqlite < hacking_news.sql
```

## 📄 List tables:
```sql
.tables
```

## 🧪 Example query:
```sql
SELECT * FROM comments;
```

---

# 📝 HACKINTEREST DATABASE

## ▶️ Enter:
```bash
cd hackinterest
sqlite3 hackinterest.sqlite
```

## 🔁 Rebuild:
```bash
sqlite3 hackinterest.sqlite < hackinterest.sql
```

## 📄 List tables:
```sql
.tables
```

## 🧪 Example query:
```sql
SELECT * FROM pins;
```

---

# 📝 MOOCademy DATABASE

## ▶️ Enter:
```bash
cd moocademy
sqlite3 moocademy.sqlite
```

## 🔁 Rebuild:
```bash
sqlite3 moocademy.sqlite < moocademy.sql
```

## 📄 List tables:
```sql
.tables
```

## 🧪 Example query:
```sql
SELECT * FROM courses;
```

---

# 🎵 MUSIC DATABASE (Chinook)

## ▶️ Enter:
```bash
cd music
sqlite3 music.sqlite
```

## ▶️ Run ALL queries:
```sql
.read music_queries.txt
```

---

# 🧪 Example Manual Queries

### 1️⃣ Get all albums:
```sql
SELECT * FROM albums;
```

### 2️⃣ Albums whose title contains "Great":
```sql
SELECT * FROM albums
WHERE Title LIKE '%Great%';
```

### 3️⃣ Total number of albums:
```sql
SELECT COUNT(*) FROM albums;
```

### 4️⃣ Delete albums with “music” in the title:
```sql
DELETE FROM albums
WHERE Title LIKE '%music%';
```

### 5️⃣ Albums written by AC/DC:
```sql
SELECT albums.*
FROM albums
JOIN artists ON albums.ArtistId = artists.ArtistId
WHERE artists.Name = 'AC/DC';
```

### 6️⃣ Titles of AC/DC albums:
```sql
SELECT albums.Title
FROM albums
JOIN artists ON albums.ArtistId = artists.ArtistId
WHERE artists.Name = 'AC/DC';
```

### 7️⃣ Track names from the album “Let There Be Rock”:
```sql
SELECT tracks.Name
FROM tracks
JOIN albums ON tracks.AlbumId = albums.AlbumId
WHERE albums.Title = 'Let There Be Rock';
```

### 8️⃣ Price + Duration of that album:
```sql
SELECT albums.Title,
       SUM(tracks.Milliseconds) AS duration,
       SUM(tracks.UnitPrice) AS total_price
FROM tracks
JOIN albums ON tracks.AlbumId = albums.AlbumId
WHERE albums.Title = 'Let There Be Rock';
```

### 9️⃣ Total cost of Deep Purple discography:
```sql
SELECT SUM(tracks.UnitPrice)
FROM tracks
JOIN albums ON tracks.AlbumId = albums.AlbumId
JOIN artists ON albums.ArtistId = artists.ArtistId
WHERE artists.Name = 'Deep Purple';
```

### 🔟 Insert artist + album + track:
```sql
INSERT INTO artists (Name)
VALUES ('My Favorite Artist');

INSERT INTO albums (Title, ArtistId)
VALUES ('New Album', (SELECT ArtistId FROM artists WHERE Name = 'My Favorite Artist'));

INSERT INTO tracks (Name, AlbumId, MediaTypeId, GenreId, Composer,
                    Milliseconds, Bytes, UnitPrice)
VALUES ('My First Track',
        (SELECT AlbumId FROM albums WHERE Title = 'New Album'),
        1, 1, 'Me', 200000, 5000000, 0.99);
```

---

# 🧠 Learning Outcomes

- SQL table creation (DDL)
- CRUD operations
- Primary & foreign keys  
- One-to-many relationships  
- Many-to-many relationships  
- JOIN tables  
- SQL JOINS (including multi-table joins)
- Aggregations (COUNT, SUM, etc.)
- Filtering (WHERE, LIKE)
- Subqueries
- Using a real dataset (Chinook)

---
