CREATE DATABASE IF NOT EXISTS event_aggregator;
USE event_aggregator;

DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS bookmarks;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('student', 'admin') DEFAULT 'student',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    category VARCHAR(100) NOT NULL,
    date DATE NOT NULL,
    description TEXT,
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE bookmarks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    event_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_event_bookmark (user_id, event_id)
);

CREATE TABLE registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    event_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    UNIQUE KEY unique_user_event_registration (user_id, event_id)
);

-- ==========================================
-- DUMMY DATA INSERTION
-- ==========================================

-- Insert Admins
INSERT INTO users (name, email, password, role) VALUES 
('System Administrator', 'admin@eventhub.com', 'admin123', 'admin'),
('Tech Society Lead', 'admin2@eventhub.com', 'admin123', 'admin');

-- Insert Students
INSERT INTO users (name, email, password, role) VALUES 
('Alice Johnson', 'student1@gmail.com', 'password123', 'student'),
('Bob Smith', 'student2@gmail.com', 'password123', 'student'),
('Charlie Davis', 'student3@gmail.com', 'password123', 'student'),
('Diana Prince', 'student4@gmail.com', 'password123', 'student'),
('Ethan Hunt', 'student5@gmail.com', 'password123', 'student'),
('Fiona Gallagher', 'student6@gmail.com', 'password123', 'student'),
('George Miller', 'student7@gmail.com', 'password123', 'student'),
('Hannah Abbott', 'student8@gmail.com', 'password123', 'student');

-- Insert Events
-- Since we cannot alter the schema to natively hold Location or Images without breaking the existing backend code,
-- we gracefully inject them directly into the description string!
INSERT INTO events (title, category, date, description, created_by) VALUES 
('Global Hackathon 2026', 'Hackathon', '2026-08-15', '📍 Location: Main College Auditorium\n\nJoin the largest global coding challenge! 48 hours to build a working prototype. Huge prizes await.', 1),
('Tech Giant Internship Drive', 'Internship', '2026-06-10', '📍 Location: Virtual on Zoom\n\nExclusive campus internship drive by Google, Amazon, and Microsoft. Perfect for 3rd-year students.', 2),
('AI & Machine Learning Workshop', 'Workshop', '2026-07-05', '📍 Location: Computer Lab Alpha\n\nHands-on practical session on neural networks and computer vision using Python and PyTorch.', 1),
('Competitive Programming Contest', 'Competition', '2026-05-30', '📍 Location: College Library Center\n\nShow off your algorithmic problem-solving skills! Codeforces style challenges with cash bounties.', 2),
('Future of Cloud Computing', 'Webinar', '2026-06-25', '📍 Location: Microsoft Teams\n\nGuest speakers from AWS and Azure will discuss serverless architectures and cloud scalability.', 1),
('Cybersecurity Bootcamp', 'Workshop', '2026-09-12', '📍 Location: Tech Wing Room 402\n\nLearn ethical hacking, penetration testing, and secure coding practices over the weekend.', 2),
('FinTech Startup Pitch Day', 'Startup Events', '2026-10-20', '📍 Location: The Innovation Hub\n\nPitch your innovative financial tech ideas to angel investors. Open to all business and engineering majors.', 1),
('Silicon Valley Graduate Placements', 'Placement Drive', '2026-11-05', '📍 Location: Career Center Hall\n\nDirect hiring event for graduating seniors looking for roles in Silicon Valley.', 2),
('Web3 & Blockchain Seminar', 'AI/ML Seminars', '2026-07-20', '📍 Location: Seminar Hall 1\n\nDemystifying Smart Contracts, DeFi, and NFTs. No prior blockchain knowledge required.', 1),
('Open Source Contribution Sprint', 'Hackathon', '2026-08-10', '📍 Location: Main Lab\n\nLet''s fix bugs and add features to popular open-source repositories during Octoberfest!', 2),
('Next-Gen Quantum Computing', 'Webinar', '2026-06-18', '📍 Location: Online via WebEx\n\nAn exclusive introductory webinar on quantum bits, superposition, and next-gen encryption.', 1),
('Game Development Jam', 'Hackathon', '2026-12-01', '📍 Location: Creative Arts Building\n\nBuild a fully functional indie game using Unity or Unreal Engine in exactly 72 hours.', 2),
('Google Cloud Certification Workshop', 'Workshop', '2026-09-01', '📍 Location: Lab Beta\n\nPreparation classes for the GCP Associate Cloud Engineer certification.', 1),
('TCS Mass Recruitment Drive', 'Placement Drive', '2026-05-28', '📍 Location: Main College Campus\n\nPreliminary aptitude and coding round for thousands of freshers entering the IT industry.', 2),
('Startup Founder AMA', 'Startup Events', '2026-10-10', '📍 Location: Entrepreneurship Cell\n\nAsk me anything! Top 5 YCombinator alumni answer questions on building scalable businesses.', 1);

-- Insert Registrations (Students registered for events)
-- Note: users 3-10 are the students (ids 3 to 10)
-- Note: events 1-15 are the events
INSERT INTO registrations (user_id, event_id) VALUES 
(3, 1), (4, 1), (5, 1), (6, 1), (8, 1), (9, 1), -- Heavy turnout for Hackathon
(3, 2), (4, 2), (6, 2), (7, 2), (10, 2),        -- Internship Drive
(5, 3), (7, 3), (8, 3), (9, 3),                 -- AI Workshop
(3, 4), (5, 4), (10, 4),                        -- CP Contest
(4, 5), (6, 5), (8, 5),                         -- Cloud Webinar
(3, 8), (4, 8), (5, 8), (6, 8), (7, 8), (10, 8),-- Silicon Valley Placements
(3, 14), (5, 14), (7, 14), (9, 14), (10, 14);   -- TCS Mass Recruitment

-- Insert Bookmarks (Students saving events for later)
INSERT INTO bookmarks (user_id, event_id) VALUES 
(3, 7), (4, 7), (8, 7),  -- Fintech Pitch
(5, 12), (7, 12),        -- Game Dev Jam
(6, 13), (4, 13),        -- GCP Cert
(9, 9), (10, 9);         -- Web3 Seminar

-- ==========================================
-- PHASE 4 ADVANCED FEATURES UPGRADE (ALTER SCHEMA)
-- Run these statements to upgrade existing database to v2
-- ==========================================

ALTER TABLE events
ADD COLUMN time TIME,
ADD COLUMN location VARCHAR(255),
ADD COLUMN eligibility VARCHAR(255),
ADD COLUMN last_date DATE,
ADD COLUMN seats INT,
ADD COLUMN mode VARCHAR(50),
ADD COLUMN prize VARCHAR(255);

ALTER TABLE registrations
ADD COLUMN college_name VARCHAR(150),
ADD COLUMN branch VARCHAR(100),
ADD COLUMN year VARCHAR(50),
ADD COLUMN phone VARCHAR(20),
ADD COLUMN skills TEXT,
ADD COLUMN message TEXT,
ADD COLUMN resume_path VARCHAR(255),
ADD COLUMN status ENUM('Pending', 'Approved', 'Rejected') DEFAULT 'Pending';
