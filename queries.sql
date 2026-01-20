-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database


INSERT INTO users (name, email) VALUES
('Asha Rao', 'asha@example.com'),
('Ravi Patel', 'ravi@example.com');

INSERT INTO books (title, author, isbn) VALUES
('The Pragmatic Programmer', 'Andrew Hunt, David Thomas', '9780201616224'),
('Clean Code', 'Robert C. Martin', '9780132350884');

-- Create listings
INSERT INTO listings (book_id, owner_id, condition) VALUES
(1, 1, 'good'),
(2, 2, 'like new');


--  Find available listings.

SELECT l.id AS listing_id, b.title, b.author, u.name AS owner, l.condition, l.created_at
FROM listings l
JOIN books b ON l.book_id = b.id
JOIN users u ON l.owner_id = u.id
WHERE l.is_available = 1
ORDER BY l.created_at DESC;


-- Request a listing

INSERT INTO requests (listing_id, requester_id, message, status) VALUES
(1, 2, 'Hi — can I borrow this for two weeks?', 'pending');


-- Owner views pending requests for their listings

SELECT r.id AS request_id, r.listing_id, r.requester_id, u.name AS requester_name, r.message, r.created_at
FROM requests r
JOIN listings l ON r.listing_id = l.id
JOIN users u ON r.requester_id = u.id
WHERE l.owner_id = 1 AND r.status = 'pending'
ORDER BY r.created_at;


-- Mark swap completed (return)

UPDATE swaps SET ended_at = datetime('now') WHERE id = 1;
UPDATE listings SET is_available = 1 WHERE id = 1;
UPDATE requests SET status = 'completed' WHERE id = 1; -- optional status value for app demo



-- Cleanup example (delete a user and cascade)

DELETE FROM users WHERE id = 2;
