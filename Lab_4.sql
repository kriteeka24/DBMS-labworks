CREATE TABLE Users (
    id SERIAL PRIMARY KEY,
    name TEXT UNIQUE NOT NULL
);

CREATE TABLE Posts (
    id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES Users(id),
    content TEXT NOT NULL
);

CREATE TABLE Likes (
    user_id INTEGER REFERENCES Users(id),
    post_id INTEGER REFERENCES Posts(id),
    PRIMARY KEY (user_id, post_id)
);

CREATE TABLE Comments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES Users(id),
    post_id INTEGER REFERENCES Posts(id),
    comment TEXT NOT NULL
);

INSERT INTO Users (name) VALUES 
('john doe'), 
('emma smith'), 
('mike jones'), 
('lisa brown');

INSERT INTO Posts (id, user_id, content) VALUES
(1, 1, 'Just visited an amazing place! #travel'),
(5, 1, 'Weekend vibes! #relaxation'),
(2, 2, 'Cooked a delicious meal today! #foodie'),
(3, 3, 'Reached a new milestone in my career! #success'),
(6, 3, 'Exploring new hobbies! #hobbies'),
(4, 4, 'Enjoying a beautiful sunset! #nature');


INSERT INTO Likes (user_id, post_id) VALUES
(1, 2), (1, 3), (1, 6),     
(2, 1), (2, 3), (2, 5),     
(3, 1), (3, 4),             
(4, 5);

INSERT INTO Comments (user_id, post_id, comment) VALUES
(1, 2, 'Recipe please!'),
(1, 3, 'Congratulations!'),
(1, 6, 'Looks fun!'),
(2, 1, 'Wish I could go there!'),
(2, 3, 'Well done!'),
(3, 1, 'Looks amazing!'),
(3, 4, 'Beautiful view!'),
(4, 6, 'Nice hobby!');

--1. Retrieve the username of users who liked any posts.
SELECT DISTINCT u.name
FROM Likes l
JOIN Users u ON l.user_id = u.id;

--2. Find the posts that have more than one like.
SELECT p.id, p.content, COUNT(*) AS like_count
FROM Likes l
JOIN Posts p ON l.post_id = p.id
GROUP BY p.id, p.content
HAVING COUNT(*) > 1;

--3. Find the posts that have comments but no likes.
SELECT DISTINCT p.id, p.content
FROM Comments c
JOIN Posts p ON c.post_id = p.id
WHERE p.id NOT IN (SELECT post_id FROM Likes);

--4. Retrieve the username of users who commented on post 1.
SELECT DISTINCT u.name
FROM Comments c
JOIN Users u ON c.user_id = u.id
WHERE c.post_id = 1;

--5. Get the count of posts made by each user.
SELECT u.name, COUNT(p.id) AS post_count
FROM Users u
LEFT JOIN Posts p ON u.id = p.user_id
GROUP BY u.name;

--6. Find the users who have made more than one post.
SELECT u.name, COUNT(p.id) AS post_count
FROM Users u
JOIN Posts p ON u.id = p.user_id
GROUP BY u.name
HAVING COUNT(p.id) > 1;

--7. Retrieve the posts that have both likes and comments.
SELECT DISTINCT p.id, p.content
FROM Posts p
JOIN Likes l ON p.id = l.post_id
JOIN Comments c ON p.id = c.post_id;

--8. Get the total number of likes and comments for each post.
SELECT p.id, p.content,
       COUNT(DISTINCT l.user_id) AS total_likes,
       COUNT(DISTINCT c.id) AS total_comments
FROM Posts p
LEFT JOIN Likes l ON p.id = l.post_id
LEFT JOIN Comments c ON p.id = c.post_id
GROUP BY p.id, p.content;






