# Blog – Schéma de base de données

## Tables

### 1. users
- **id**: INTEGER, PRIMARY KEY, AUTOINCREMENT
- **name**: TEXT, NOT NULL
- **created_at**: DATETIME
- **updated_at**: DATETIME

**Rôle** : représente les utilisateurs du blog.  
**Relations** :  
- 1 user → N articles (relation 1–N via `articles.user_id`)

---

### 2. articles
- **id**: INTEGER, PRIMARY KEY, AUTOINCREMENT
- **title**: TEXT, NOT NULL
- **content**: TEXT
- **user_id**: INTEGER, NOT NULL, FOREIGN KEY → users(id)
- **created_at**: DATETIME
- **updated_at**: DATETIME

**Rôle** : articles de blog.  
**Relations** :  
- N articles → 1 user  
- N articles ↔ N categories (via `articles_categories`)

---

### 3. categories
- **id**: INTEGER, PRIMARY KEY, AUTOINCREMENT
- **title**: TEXT, NOT NULL

**Rôle** : catégories d’articles.  
**Relations** :  
- N categories ↔ N articles (via `articles_categories`)  
- N categories ↔ N tags (via `categories_tags`)

---

### 4. tags
- **id**: INTEGER, PRIMARY KEY, AUTOINCREMENT
- **title**: TEXT, NOT NULL
- **color**: TEXT

**Rôle** : tags associés aux catégories.  
**Relations** :  
- N tags ↔ N categories (via `categories_tags`)

---

### 5. articles_categories (table de jointure)
- **id**: INTEGER, PRIMARY KEY, AUTOINCREMENT
- **article_id**: INTEGER, NOT NULL, FOREIGN KEY → articles(id)
- **category_id**: INTEGER, NOT NULL, FOREIGN KEY → categories(id)

**Rôle** : relation N–N entre `articles` et `categories`.

---

### 6. categories_tags (table de jointure)
- **id**: INTEGER, PRIMARY KEY, AUTOINCREMENT
- **category_id**: INTEGER, NOT NULL, FOREIGN KEY → categories(id)
- **tag_id**: INTEGER, NOT NULL, FOREIGN KEY → tags(id)

**Rôle** : relation N–N entre `categories` et `tags`.
