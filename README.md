# 🐾 Pet Care Companion

> A Java desktop application for managing pet listings, purchases, caretaker assignments, and care services — built with Java Swing and MySQL.

![Java](https://img.shields.io/badge/Java-JDK_17+-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Swing](https://img.shields.io/badge/Java_Swing-GUI-007396?style=for-the-badge&logo=java&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

---

## 📋 About The Project

**Pet Care Companion** is a role-based desktop application that connects pet sellers, buyers, and caretakers on a single platform. It allows sellers to list pets for sale, buyers to browse and purchase, and caretakers to manage assigned care services — all backed by a relational MySQL database.

**Built as a semester project for Object-Oriented Programming / Database course.**

---

## 👥 User Roles

| Role | Permissions |
|---|---|
| **Admin** | Full access — manage all users, listings, and services |
| **Seller** | List pets for sale, view own listings |
| **Buyer** | Browse available pets, make purchases |
| **Caretaker** | View and manage assigned care tasks for pets |

---

## 🗄️ Database Schema

```
User ──────────────────────────────────────────────────────┐
 │                                                          │
 ├──< Pet (owner_id → User.id)                             │
 │     └──< Listing (pet_id, seller_id → User.id)         │
 │     └──< Purchase (pet_id, buyer_id → User.id)         │
 │     └──< AssignedCare (pet_id, caretaker_id, service_id)│
 │                                                          │
 └──< CareService ─────────────────────────────────────────┘
```

### Tables

| Table | Description |
|---|---|
| `User` | All users — Admin, Seller, Buyer, Caretaker (role-based) |
| `Pet` | Pet records with name, species, age, owner, description |
| `Listing` | Pets listed for sale with price and status (Available/Sold) |
| `Purchase` | Transaction records linking buyer to pet with timestamp |
| `CareService` | Named care services (Feeding, Walking, Grooming, etc.) |
| `AssignedCare` | Links pets, caretakers, and services together |

---

## 🏗️ Project Structure

```
petcare-companion/
│
├── src/
│   ├── Main.java                    ← Application entry point
│   ├── db/
│   │   └── DatabaseConnection.java  ← MySQL JDBC connection manager
│   ├── models/
│   │   ├── User.java
│   │   ├── Pet.java
│   │   ├── Listing.java
│   │   ├── Purchase.java
│   │   └── CareService.java
│   ├── controllers/
│   │   ├── UserController.java
│   │   ├── PetController.java
│   │   ├── ListingController.java
│   │   └── CareController.java
│   └── views/
│       ├── LoginView.java
│       ├── AdminView.java
│       ├── SellerView.java
│       ├── BuyerView.java
│       └── CaretakerView.java
│
├── lib/
│   └── mysql-connector-j-9.3.0.jar  ← MySQL JDBC driver
│
├── sql/
│   └── petcare_schema.sql           ← Database + tables + sample data
│
├── manifest.txt                     ← JAR manifest (Main-Class entry)
├── .vscode/settings.json            ← VS Code Java config
└── README.md
```

---

## ⚙️ Setup & Installation

### Prerequisites
- [Java JDK 17+](https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html)
- [MySQL Server 8.0+](https://dev.mysql.com/downloads/installer/)
- [MySQL Workbench](https://dev.mysql.com/downloads/workbench/) (optional but recommended)

---

### Step 1 — Set up the Database

Open MySQL Workbench (or any MySQL client) and run the schema file:

```sql
SOURCE sql/petcare_schema.sql;
```

This will:
- Create the `PetCareDB` database
- Create a `petcare` user with password `petpass`
- Create all tables with foreign key constraints
- Insert sample data (pets, listings, purchases, care assignments)

---

### Step 2 — Configure the Database Connection

Open `src/db/DatabaseConnection.java` and verify these values match your MySQL setup:

```java
private static final String URL  = "jdbc:mysql://localhost:3306/PetCareDB";
private static final String USER = "petcare";
private static final String PASS = "petpass";
```

Change them if you used different credentials during MySQL setup.

---

### Step 3 — Compile the Project

From the project root directory, run:

```bash
javac -cp lib/mysql-connector-j-9.3.0.jar -d out src/db/*.java src/models/*.java src/controllers/*.java src/views/*.java src/Main.java
```

---

### Step 4 — Run the Application

```bash
java -cp "out;lib/mysql-connector-j-9.3.0.jar" Main
```

On Linux/macOS, replace `;` with `:`:
```bash
java -cp "out:lib/mysql-connector-j-9.3.0.jar" Main
```

---

### Step 5 — Test Logins

Use these demo credentials to test each role:

| Role | Username | Password |
|---|---|---|
| Admin | `admin` | `admin123` |
| Seller | `seller1` | `pass123` |
| Buyer | `buyer1` | `pass123` |
| Caretaker | `caretaker` | `pass123` |

---

## 🔧 Build a JAR (Optional)

To package the application as a runnable JAR:

```bash
jar cfm PetCareCompanion.jar manifest.txt -C out .
```

Then run it with:
```bash
java -jar PetCareCompanion.jar
```

---

## 📦 Dependencies

| Library | Version | Purpose |
|---|---|---|
| `mysql-connector-j` | 9.3.0 | MySQL JDBC driver for database connection |
| Java Swing | Built-in | GUI framework |
| Java AWT | Built-in | UI components |

---

## 🔒 Security Notes

- Passwords in the demo data are **plaintext for testing only**
- In production, passwords should be hashed (BCrypt recommended)
- Database credentials should be stored in a config file excluded from version control
- Never commit real passwords to GitHub — the `.gitignore` excludes `db_config.properties`

---

## 📄 License

This project is licensed under the MIT License.
