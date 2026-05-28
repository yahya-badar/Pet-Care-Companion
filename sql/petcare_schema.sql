-- Create database
CREATE DATABASE IF NOT EXISTS PetCareDB;
USE PetCareDB;

-- Create user and grant privileges
CREATE USER IF NOT EXISTS 'petcare'@'localhost' IDENTIFIED BY 'petpass';
GRANT ALL PRIVILEGES ON PetCareDB.* TO 'petcare'@'localhost';
FLUSH PRIVILEGES;




-- User roles: Admin, Seller, Buyer, Caretaker
-- CREATE TABLE IF NOT EXISTS User (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(100) NOT NULL,
--     username VARCHAR(100) UNIQUE NOT NULL,
--     password VARCHAR(100) NOT NULL,
--     role ENUM('Admin', 'Buyer', 'Seller', 'Caretaker') NOT NULL
-- );

CREATE TABLE IF NOT EXISTS Pet (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    species VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    owner_id INT NOT NULL,
    description TEXT,
    image_path VARCHAR(255),
    FOREIGN KEY (owner_id) REFERENCES User(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Listing (
    id INT AUTO_INCREMENT PRIMARY KEY,
    seller_id INT NOT NULL,
    pet_id INT NOT NULL,
    price DOUBLE NOT NULL,
    status ENUM('Available', 'Sold') DEFAULT 'Available',
    FOREIGN KEY (seller_id) REFERENCES User(id) ON DELETE CASCADE,
    FOREIGN KEY (pet_id) REFERENCES Pet(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS Purchase (
    id INT AUTO_INCREMENT PRIMARY KEY,
    buyer_id INT NOT NULL,
    pet_id INT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (buyer_id) REFERENCES User(id) ON DELETE CASCADE,
    FOREIGN KEY (pet_id) REFERENCES Pet(id) ON DELETE CASCADE
);

-- CREATE TABLE IF NOT EXISTS Message (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     sender_id INT NOT NULL,
--     receiver_id INT NOT NULL,
--     content TEXT NOT NULL,
--     timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (sender_id) REFERENCES User(id) ON DELETE CASCADE,
--     FOREIGN KEY (receiver_id) REFERENCES User(id) ON DELETE CASCADE
-- );

CREATE TABLE IF NOT EXISTS CareService (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS AssignedCare (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pet_id INT NOT NULL,
    caretaker_id INT NOT NULL,
    service_id INT NOT NULL,
    FOREIGN KEY (pet_id) REFERENCES Pet(id) ON DELETE CASCADE,
    FOREIGN KEY (caretaker_id) REFERENCES User(id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES CareService(id) ON DELETE CASCADE
);





USE PetCareDB;


-- Pets (owned by sellers)
INSERT INTO Pet (name, species, age, owner_id, description, image_path) VALUES
('Buddy', 'Dog', 3, 2, 'Friendly golden retriever.', 'C:/images/buddy.jpg'),
('Whiskers', 'Cat', 2, 3, 'Playful indoor cat.', 'C:/images/whiskers.jpg'),
('Rocky', 'Dog', 4, 2, 'Guard dog, strong and loyal.', 'C:/images/rocky.jpg');

-- Listings for pets
INSERT INTO Listing (seller_id, pet_id, price, status) VALUES
(2, 1, 300.00, 'Available'),
(3, 2, 150.00, 'Available'),
(2, 3, 400.00, 'Available');

-- Purchases by buyers
INSERT INTO Purchase (buyer_id, pet_id) VALUES
(4, 2);  -- Buyer John bought Whiskers

-- Messages between Buyer and Seller
INSERT INTO Message (sender_id, receiver_id, content) VALUES
(4, 2, 'Hi, is Buddy still available?'),
(2, 4, 'Yes, Buddy is still available.'),
(5, 3, 'Can you tell me more about the cat?'),
(3, 5, 'Sure! Whiskers is very affectionate.');

-- Care Services
INSERT INTO CareService (name, description) VALUES
('Feeding', 'Provide food twice daily.'),
('Walking', 'Take pet for walks.'),
('Grooming', 'Brush and wash pet regularly.');

-- Assigned Care to pets by Caretaker
INSERT INTO AssignedCare (pet_id, caretaker_id, service_id) VALUES
(1, 6, 1), -- Feeding for Buddy by Caretaker Mike
(1, 6, 2), -- Walking for Buddy
(3, 6, 3); -- Grooming for Rocky
