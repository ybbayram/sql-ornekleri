-- SQLite Database with One-to-One, One-to-Many, and Many-to-Many Relationships
-- Created for demonstration purposes

-- 1. ONE-TO-MANY RELATIONSHIP
-- Example: Users -> Posts (one user can have many posts)

CREATE TABLE IF NOT EXISTS users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS posts (
    post_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 2. ONE-TO-ONE RELATIONSHIP
-- Example: Users -> UserProfiles (one user has exactly one profile)

CREATE TABLE IF NOT EXISTS user_profiles (
    profile_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL UNIQUE,
    full_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(255),
    birth_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- 3. MANY-TO-MANY RELATIONSHIP
-- Example: Posts <-> Tags (many posts can have many tags)

CREATE TABLE IF NOT EXISTS tags (
    tag_id INTEGER PRIMARY KEY AUTOINCREMENT,
    tag_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS post_tags (
    post_id INTEGER NOT NULL,
    tag_id INTEGER NOT NULL,
    PRIMARY KEY (post_id, tag_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(tag_id) ON DELETE CASCADE
);

-- Insert sample data

-- Insert users (ONE-TO-MANY example)
INSERT INTO users (username, email) VALUES 
    ('ali_kaya', 'ali.kaya@email.com'),
    ('ayse_yilmaz', 'ayse.yilmaz@email.com'),
    ('mehmet_demir', 'mehmet.demir@email.com');

-- Insert user profiles (ONE-TO-ONE example)
INSERT INTO user_profiles (user_id, full_name, bio, birth_date) VALUES
    (1, 'Ali Kaya', 'Yazılım geliştirici ve teknoloji tutkunu', '1990-05-15'),
    (2, 'Ayşe Yılmaz', 'Grafik tasarımcı ve sanat sever', '1992-08-22'),
    (3, 'Mehmet Demir', 'Basketbol oyuncusu', '1988-03-10');

-- Insert posts (ONE-TO-MANY example)
INSERT INTO posts (user_id, title, content) VALUES
    (1, 'Python Programlama', 'Python programlama dili hakkında bilgiler...'),
    (1, 'Veritabanı Tasarımı', 'Veritabanı tasarımı ve normalizasyon...'),
    (2, 'Tasarım Prensipleri', 'Modern tasarım prensipleri ve trendleri...'),
    (2, 'Renk Teorisi', 'Renklerin psikolojik etkileri...'),
    (3, 'Basketbol Teknikleri', 'Temel basketbol teknikleri ve antrenman yöntemleri...');

-- Insert tags (MANY-TO-MANY example)
INSERT INTO tags (tag_name) VALUES
    ('programlama'),
    ('python'),
    ('veritabanı'),
    ('tasarım'),
    ('grafik'),
    ('spor'),
    ('basketbol');

-- Insert post_tags (MANY-TO-MANY relationship)
INSERT INTO post_tags (post_id, tag_id) VALUES
    (1, 1), (1, 2),
    (2, 1), (2, 3),
    (3, 4), (3, 5),
    (4, 4), (4, 5),
    (5, 6), (5, 7); 