-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it


PRAGMA foreign_keys = ON;

-- users: simple user table
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

-- books: canonical book metadata
CREATE TABLE IF NOT EXISTS books (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    author TEXT,
    isbn TEXT,             -- optional, may be NULL
    UNIQUE(title, author, isbn)
);

-- listings: a user's copy of a book available for borrow/swap
CREATE TABLE IF NOT EXISTS listings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    book_id INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    owner_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    condition TEXT,              -- e.g., 'like new', 'good', 'worn'
    is_available INTEGER NOT NULL DEFAULT 1, -- 1 = available, 0 = not
    created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

-- requests: a user requests a listing (to borrow or swap)
CREATE TABLE IF NOT EXISTS requests (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    listing_id INTEGER NOT NULL REFERENCES listings(id) ON DELETE CASCADE,
    requester_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    message TEXT,
    status TEXT NOT NULL CHECK(status IN ('pending','accepted','rejected','cancelled')),
    created_at TEXT NOT NULL DEFAULT (datetime('now')),
    UNIQUE(listing_id, requester_id)  -- single request per user per listing
);

-- swaps: record of completed transaction (when a request is accepted and completed)
CREATE TABLE IF NOT EXISTS swaps (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    request_id INTEGER NOT NULL REFERENCES requests(id) ON DELETE CASCADE,
    started_at TEXT NOT NULL DEFAULT (datetime('now')),
    ended_at TEXT,  -- when the book was returned / swap completed
    notes TEXT
);

-- Indexes for typical lookups
CREATE INDEX IF NOT EXISTS idx_listings_owner ON listings(owner_id);
CREATE INDEX IF NOT EXISTS idx_listings_available ON listings(is_available);
CREATE INDEX IF NOT EXISTS idx_requests_listing ON requests(listing_id);
CREATE INDEX IF NOT EXISTS idx_requests_requester ON requests(requester_id);
