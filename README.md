
BookSwap is a compact database for managing physical book lending and swapping within a small community. It tracks ownership, availability, borrow requests, and completed exchanges. The project demonstrates core relational design patterns, workflow tracking, and the minimal set of queries needed by a client app.
# BookSwap: Community Lending Database

**BookSwap** is a relational database designed to manage the lending and swapping of physical books within a small community. It demonstrates core principles of **Database Normalization**, **Relational Design**, and **SQL Logic**.

The project simulates a backend environment where users can list books, request to borrow items, and track transaction histories.

## 📂 Project Structure
* `schema.sql`: Contains the DDL (Data Definition Language) to build the database structure, including tables, foreign key constraints, and indexes.
* `queries.sql`: Contains DML (Data Manipulation Language) examples demonstrating how a client application would interact with the database (inserting data, joining tables for reports, updating statuses).

## 🛠️ Technical Implementation

### Database Schema
The design follows 3rd Normal Form (3NF) to minimize redundancy and ensure data integrity.

* **`users`**: Stores identity and contact info.
* **`books`**: Canonical metadata (Title, Author, ISBN) to avoid duplicate book entries.
* **`listings`**: Connects a User to a Book instance, tracking specific condition and availability.
* **`requests`**: Manages the borrowing workflow with status tracking (`pending`, `accepted`, `rejected`).
* **`swaps`**: A historical record of completed transactions, including timestamps.

### Key Features
* **Referential Integrity:** Uses `FOREIGN KEY` constraints with `ON DELETE CASCADE` to ensure no orphaned records exist if a user or book is deleted.
* **Workflow Logic:** Implements status checks to manage the lifecycle of a borrow request.
* **Optimized Lookups:** Includes `CREATE INDEX` statements on frequently queried columns like `owner_id` and `is_available` to improve query performance.

## 🚀 How to Run

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/Shounak-Ekbote/Minor-projects.git](https://github.com/Shounak-Ekbote/Minor-projects.git)
   cd Minor-projects
