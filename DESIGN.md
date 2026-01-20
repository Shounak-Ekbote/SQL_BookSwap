# Design Document

Name: Shounak Ekbote


Video URL : <https://youtu.be/vUimUfzd5hg>

## Scope

Purpose:

BookSwap is a compact database to manage lending and swapping of physical books among a small community. It stores who owns which copies, which copies are available, requested to borrow, and completed exchanges. The aim is to demonstrate core relational design patterns, simple workflow tracking (request → accept → complete), and a minimal set of queries a client app would need

In-scope:

People who use the service (users).
Canonical book metadata (title, author, optional ISBN).
Individual listings representing a specific copy owned by a user.
Requests from one user to borrow a listing.
Records of completed transactions (swaps) created when an accepted request is completed.


Out-scope:

Authentication, password storage, or account security flows.
Messaging between users, ratings/reviews, or payment processing.
Location-based search beyond simple community assumption.



## Functional Requirements

What a user should be able to do:

Register as a user (name, email stored).
Add book metadata (title, author, optional ISBN).
Create a listing for a book they own (indicate condition and availability).
Browse available listings (see owner, title, condition).
Request to borrow a listing with a short message.
Owners can view pending requests for their listings, accept or reject them.
When accepted, a swap record is created; the listing becomes unavailable until the swap completes.

Beyond scope:

Automatic conflict resolution if multiple users request the same listing simultaneously (app-level concern).
Detailed loan durations, penalties, or escrow-style tracking.
Search-by-text beyond LIKE pattern matching.

## Representation

### Entities

1. users

Attributes: id (PK, integer autoincrement), name (TEXT, NOT NULL), email (TEXT, NOT NULL UNIQUE), created_at (TEXT default now).

Rationale: Minimal user profile is sufficient for demonstration. email is unique to prevent duplicate accounts in the demo dataset. created_at helps auditing and ordering.

2. books

Attributes: id (PK), title (TEXT, NOT NULL), author (TEXT), isbn (TEXT, optional), UNIQUE(title, author, isbn).

Rationale: Separating canonical book metadata from listings avoids redundant copies of the same book data. isbn optional because many older or local editions may not have it. The UNIQUE constraint helps maintain clean book entries.

3. listings

Attributes: id (PK), book_id (FK → books.id), owner_id (FK → users.id), condition (TEXT), is_available (INTEGER CHECK 0/1), created_at (TEXT).

Rationale: A listing represents a physical copy owned by a user. is_available is a simple boolean-like flag for quick filtering. Including condition is practical for users deciding whether to request.

4. requests

Attributes: id (PK), listing_id (FK → listings.id), requester_id (FK → users.id), message (TEXT), status (TEXT CHECK in ('pending','accepted','rejected','cancelled')), created_at (TEXT), UNIQUE(listing_id, requester_id).

Rationale: Stores each request lifecycle; the status column tracks progress. The uniqueness constraint prevents duplicate identical requests from the same user for a given listing.

5. swaps

Attributes: id (PK), request_id (FK → requests.id), started_at (TEXT default now), ended_at (TEXT), notes (TEXT).

Rationale: Records of completed transactions separate from requests provide an audit trail and let demo queries show past swaps. ended_at marks completion/return.

### Relationships

![BookSwap ER Diagram](er_diagram.png)


## Optimizations

Indexes and views created.

Indexes:

idx_listings_owner on listings(owner_id) to let owners quickly fetch their listings and pending requests.

idx_listings_available on listings(is_available) to speed browsing for available books.

idx_requests_listing on requests(listing_id) so owners can rapidly retrieve requests for a listing.

idx_requests_requester on requests(requester_id) so users can view their outgoing requests quickly.

Rationale: These indexes target the most common operations: browse available listings, owner reviewing requests, and a user checking their activity.

Views:

A simple available_listings view can be created to present joined listing/book/owner data for the application without repeating JOIN logic in the client queries.


## Limitations

What the design struggles to represent:

Simultaneous request acceptance conflicts: if two users request the same listing and the owner accepts both quickly, the schema does not inherently prevent both from becoming active without application-level locking or transactional checks.
No detailed duration enforcement (e.g., borrow for exactly 14 days) or automated reminders.
No messaging, negotiation, or ratings.
Scalability: built for a small community; full-text search, pagination, and advanced indexing would be needed for larger datasets.
