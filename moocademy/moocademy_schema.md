# MOOCademy – Schéma de base de données

## Tables

### 1. courses
- **id**: INTEGER, PRIMARY KEY, AUTOINCREMENT
- **title**: TEXT, NOT NULL
- **description**: TEXT

**Relations** :  
- 1 course → N lessons

---

### 2. lessons
- **id**: INTEGER, PRIMARY KEY, AUTOINCREMENT
- **title**: TEXT, NOT NULL
- **body**: TEXT
- **course_id**: INTEGER, NOT NULL, FOREIGN KEY → courses(id)

**Relations** :  
- N lessons → 1 course
