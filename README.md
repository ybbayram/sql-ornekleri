# SQLite Veritabanı Örneği

Bu proje, farklı ilişki türlerini (bire-bir, bire-çok, çoka-çok) gösteren bir SQLite veritabanı örneğidir.

## 📁 Proje Yapısı

- `create_database.sql` - Veritabanı şeması ve örnek veriler
- `create_database.js` - Veritabanını oluşturan JavaScript dosyası
- `query_examples.sql` - Örnek SQL sorguları
- `database.db` - Oluşturulan SQLite veritabanı dosyası

## 🔗 İlişki Türleri

### 1. Bire-Çok (One-to-Many)
**Users → Posts**
- Bir kullanıcının birden fazla postu olabilir
- Her post bir kullanıcıya aittir

**Tablolar:**
- `users` (user_id, username, email, created_at)
- `posts` (post_id, user_id, title, content, created_at)

### 2. Bire-Bir (One-to-One)
**Users → UserProfiles**
- Her kullanıcının tam olarak bir profili vardır
- Her profil bir kullanıcıya aittir

**Tablolar:**
- `users`
- `user_profiles` (profile_id, user_id, full_name, bio, avatar_url, birth_date)

### 3. Çoka-Çok (Many-to-Many)
**Posts ↔ Tags**
- Bir post birden fazla tage sahip olabilir
- Bir tag birden fazla postta kullanılabilir
- Ara tablo kullanılır: `post_tags`

**Tablolar:**
- `posts`
- `tags` (tag_id, tag_name)
- `post_tags` (post_id, tag_id) - Ara tablo

## 🚀 Kullanım

### Kurulum
```bash
npm install
```

### Veritabanını Oluşturma
```bash
npm run create
```

veya

```bash
node create_database.js
```

### Veritabanını Sorgulama

`query_examples.sql` dosyasındaki örnek sorguları kullanabilirsiniz.

#### Örnek Sorgular:

**Bire-Çok - Kullanıcıların postlarını listele:**
```sql
SELECT u.username, u.email, p.title, p.content
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id;
```

**Bire-Bir - Kullanıcıların profil bilgilerini getir:**
```sql
SELECT u.username, u.email, up.full_name, up.bio, up.birth_date
FROM users u
JOIN user_profiles up ON u.user_id = up.user_id;
```

**Çoka-Çok - Postları etiketleriyle birlikte listele:**
```sql
SELECT p.title, GROUP_CONCAT(t.tag_name, ', ') as tags
FROM posts p
LEFT JOIN post_tags pt ON p.post_id = pt.post_id
LEFT JOIN tags t ON pt.tag_id = t.tag_id
GROUP BY p.post_id, p.title;
```

## 📊 Örnek Veriler

Veritabanı şu örnek verilerle oluşturulur:

- **3 kullanıcı** (ali_kaya, ayse_yilmaz, mehmet_demir)
- **3 profil** (her kullanıcı için bir profil)
- **5 post** (kullanıcılar tarafından oluşturulan)
- **7 etiket** (programlama, python, veritabanı, tasarım, grafik, spor, basketbol)

## 🛠️ Teknolojiler

- SQLite3
- Node.js
- better-sqlite3

## 📝 Lisans

MIT
