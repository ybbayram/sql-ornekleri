-- Query Examples for Different Relationship Types

-- ==========================================
-- ONE-TO-MANY RELATIONSHIP QUERIES
-- ==========================================

-- Get all users with their posts
SELECT u.username, u.email, p.title, p.content
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id;

-- Count posts per user
SELECT u.username, COUNT(p.post_id) as post_count
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
GROUP BY u.user_id, u.username;

-- Get all posts with author information
SELECT p.post_id, p.title, u.username as author
FROM posts p
JOIN users u ON p.user_id = u.user_id;

-- ==========================================
-- ONE-TO-ONE RELATIONSHIP QUERIES
-- ==========================================

-- Get all users with their profiles
SELECT u.username, u.email, up.full_name, up.bio, up.birth_date
FROM users u
JOIN user_profiles up ON u.user_id = up.user_id;

-- Find users without profiles
SELECT u.user_id, u.username, u.email
FROM users u
LEFT JOIN user_profiles up ON u.user_id = up.user_id
WHERE up.profile_id IS NULL;

-- ==========================================
-- MANY-TO-MANY RELATIONSHIP QUERIES
-- ==========================================

-- Get all posts with their tags
SELECT p.title, GROUP_CONCAT(t.tag_name, ', ') as tags
FROM posts p
LEFT JOIN post_tags pt ON p.post_id = pt.post_id
LEFT JOIN tags t ON pt.tag_id = t.tag_id
GROUP BY p.post_id, p.title;

-- Find all posts tagged with a specific tag (e.g., 'programlama')
SELECT p.post_id, p.title, p.content
FROM posts p
JOIN post_tags pt ON p.post_id = pt.post_id
JOIN tags t ON pt.tag_id = t.tag_id
WHERE t.tag_name = 'programlama';

-- Count tags per post
SELECT p.title, COUNT(pt.tag_id) as tag_count
FROM posts p
LEFT JOIN post_tags pt ON p.post_id = pt.post_id
GROUP BY p.post_id, p.title;

-- Find posts with multiple tags
SELECT p.title, GROUP_CONCAT(t.tag_name, ', ') as tags
FROM posts p
JOIN post_tags pt ON p.post_id = pt.post_id
JOIN tags t ON pt.tag_id = t.tag_id
GROUP BY p.post_id, p.title
HAVING COUNT(pt.tag_id) > 1;

-- ==========================================
-- COMPLEX QUERIES (COMBINING RELATIONSHIPS)
-- ==========================================

-- Get complete information: users, their profiles, posts, and tags
SELECT 
    u.username,
    up.full_name,
    p.title,
    GROUP_CONCAT(t.tag_name, ', ') as tags
FROM users u
JOIN user_profiles up ON u.user_id = up.user_id
LEFT JOIN posts p ON u.user_id = p.user_id
LEFT JOIN post_tags pt ON p.post_id = pt.post_id
LEFT JOIN tags t ON pt.tag_id = t.tag_id
GROUP BY u.user_id, up.full_name, p.post_id, p.title;

-- Find most active user (user with most posts)
SELECT u.username, COUNT(p.post_id) as total_posts
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
GROUP BY u.user_id, u.username
ORDER BY total_posts DESC
LIMIT 1;

-- Find most used tags
SELECT t.tag_name, COUNT(pt.post_id) as usage_count
FROM tags t
LEFT JOIN post_tags pt ON t.tag_id = pt.tag_id
GROUP BY t.tag_id, t.tag_name
ORDER BY usage_count DESC; 