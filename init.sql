CREATE DATABASE IF NOT EXISTS train_reservation;
USE train_reservation;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE stations (
    station_id INT AUTO_INCREMENT PRIMARY KEY,
    station_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE trains (
    train_no VARCHAR(10) PRIMARY KEY,
    train_name VARCHAR(100) NOT NULL
);

CREATE TABLE routes (
    route_id INT AUTO_INCREMENT PRIMARY KEY,
    train_no VARCHAR(10) NOT NULL,
    station_id INT NOT NULL,
    position INT NOT NULL,
    arrival_time TIME NOT NULL,
    FOREIGN KEY (train_no) REFERENCES trains(train_no),
    FOREIGN KEY (station_id) REFERENCES stations(station_id)
);

CREATE TABLE seats (
    seat_id INT AUTO_INCREMENT PRIMARY KEY,
    train_no VARCHAR(10) NOT NULL,
    travel_date DATE NOT NULL,
    seats_available INT NOT NULL DEFAULT 100,
    FOREIGN KEY (train_no) REFERENCES trains(train_no)
);

CREATE TABLE tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    pnr VARCHAR(20) UNIQUE NOT NULL,
    username VARCHAR(50) NOT NULL,
    train_no VARCHAR(10) NOT NULL,
    journey_date DATE NOT NULL,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    total_fare VARCHAR(20) NOT NULL,
    total_seats INT NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (username) REFERENCES users(username),
    FOREIGN KEY (train_no) REFERENCES trains(train_no)
);

-- Stations: 1=Agra, 2=Banaras, 3=Bangalore, 4=Chennai, 5=Delhi, 6=Gwalior, 7=Jhansi, 8=Lucknow, 9=Mumbai, 10=Sithouli
INSERT INTO stations (station_id, station_name) VALUES
(1, 'Agra'), (2, 'Banaras'), (3, 'Bangalore'), (4, 'Chennai'), (5, 'Delhi'),
(6, 'Gwalior'), (7, 'Jhansi'), (8, 'Lucknow'), (9, 'Mumbai'), (10, 'Sithouli');

-- 50 Indian Trains
INSERT INTO trains (train_no, train_name) VALUES
('12002', 'Bhopal Shatabdi'),
('12952', 'Mumbai Rajdhani'),
('12622', 'Tamil Nadu Express'),
('12560', 'Shatabdi Express'),
('14854', 'Marudhar Express'),
('12308', 'Jodhpur Rajdhani'),
('16526', 'Bangalore Express'),
('12180', 'Agra Intercity'),
('11078', 'Jhelum Express'),
('15018', 'Kashi Express'),
('12302', 'Howrah Rajdhani'),
('12626', 'Kerala Express'),
('12724', 'Telangana Express'),
('12802', 'Purushottam Express'),
('12910', 'Garib Rath'),
('13010', 'Doon Express'),
('14212', 'Intercity Express'),
('15024', 'Lucknow Mail'),
('16588', 'BKN Express'),
('18238', 'Chhattisgarh Express'),
('12004', 'Lucknow Shatabdi'),
('12006', 'Kalka Shatabdi'),
('12034', 'Kanpur Shatabdi'),
('12138', 'Punjab Mail'),
('12156', 'Saptagiri Express'),
('12260', 'Duronto Express'),
('12280', 'Taj Express'),
('12312', 'Kalka Mail'),
('12398', 'Mahabodhi Express'),
('12418', 'Prayagraj Express'),
('12488', 'Seemanchal Express'),
('12556', 'Gorakhdham Express'),
('12650', 'Sampark Kranti'),
('12708', 'AP Sampark Kranti'),
('12804', 'Vishakapatnam Express'),
('12904', 'Golden Temple Mail'),
('12954', 'August Kranti Rajdhani'),
('13006', 'Amritsar Mail'),
('14008', 'Sadhbhavna Express'),
('14016', 'Dehradun Express'),
('15012', 'Lucknow Jn Express'),
('15652', 'Lohit Express'),
('16032', 'Andhra Express'),
('18610', 'Ranchi Express'),
('19020', 'Dehradun Express'),
('22110', 'AC Express'),
('22436', 'Vande Bharat Express'),
('12050', 'Gatimaan Express'),
('12986', 'Double Decker'),
('20504', 'Tejas Express');

-- Routes for all 50 trains

-- 12002 Bhopal Shatabdi: Delhi -> Agra -> Gwalior -> Jhansi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12002', 5, 1, '06:00:00'), ('12002', 1, 2, '08:00:00'), ('12002', 6, 3, '09:30:00'), ('12002', 7, 4, '11:00:00');

-- 12952 Mumbai Rajdhani: Mumbai -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12952', 9, 1, '16:35:00'), ('12952', 5, 2, '08:35:00');

-- 12622 Tamil Nadu Express: Chennai -> Jhansi -> Agra -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12622', 4, 1, '22:00:00'), ('12622', 7, 2, '14:30:00'), ('12622', 1, 3, '18:00:00'), ('12622', 5, 4, '22:30:00');

-- 12560 Shatabdi Express: Delhi -> Lucknow
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12560', 5, 1, '06:15:00'), ('12560', 8, 2, '12:30:00');

-- 14854 Marudhar Express: Delhi -> Agra -> Gwalior -> Sithouli
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('14854', 5, 1, '15:25:00'), ('14854', 1, 2, '18:30:00'), ('14854', 6, 3, '20:00:00'), ('14854', 10, 4, '20:30:00');

-- 12308 Jodhpur Rajdhani: Delhi -> Mumbai
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12308', 5, 1, '18:00:00'), ('12308', 9, 2, '10:00:00');

-- 16526 Bangalore Express: Chennai -> Bangalore
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('16526', 4, 1, '06:00:00'), ('16526', 3, 2, '11:30:00');

-- 12180 Agra Intercity: Delhi -> Agra
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12180', 5, 1, '07:00:00'), ('12180', 1, 2, '09:45:00');

-- 11078 Jhelum Express: Mumbai -> Jhansi -> Agra -> Lucknow
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('11078', 9, 1, '00:10:00'), ('11078', 7, 2, '10:30:00'), ('11078', 1, 3, '13:00:00'), ('11078', 8, 4, '20:00:00');

-- 15018 Kashi Express: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('15018', 5, 1, '23:30:00'), ('15018', 8, 2, '06:00:00'), ('15018', 2, 3, '11:30:00');

-- 12302 Howrah Rajdhani: Delhi -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12302', 5, 1, '16:55:00'), ('12302', 8, 2, '22:30:00'), ('12302', 2, 3, '01:30:00');

-- 12626 Kerala Express: Delhi -> Agra -> Jhansi -> Chennai -> Bangalore
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12626', 5, 1, '11:25:00'), ('12626', 1, 2, '14:30:00'), ('12626', 7, 3, '18:00:00'), ('12626', 4, 4, '18:30:00'), ('12626', 3, 5, '23:00:00');

-- 12724 Telangana Express: Delhi -> Agra -> Jhansi -> Chennai
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12724', 5, 1, '12:30:00'), ('12724', 1, 2, '15:30:00'), ('12724', 7, 3, '19:00:00'), ('12724', 4, 4, '16:00:00');

-- 12802 Purushottam Express: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12802', 5, 1, '22:35:00'), ('12802', 8, 2, '04:30:00'), ('12802', 2, 3, '09:00:00');

-- 12910 Garib Rath: Delhi -> Mumbai
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12910', 5, 1, '15:55:00'), ('12910', 9, 2, '06:25:00');

-- 13010 Doon Express: Delhi -> Lucknow
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('13010', 5, 1, '21:00:00'), ('13010', 8, 2, '05:30:00');

-- 14212 Intercity Express: Delhi -> Agra -> Gwalior
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('14212', 5, 1, '06:30:00'), ('14212', 1, 2, '09:00:00'), ('14212', 6, 3, '10:45:00');

-- 15024 Lucknow Mail: Mumbai -> Jhansi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('15024', 9, 1, '22:00:00'), ('15024', 7, 2, '09:00:00'), ('15024', 8, 3, '15:00:00'), ('15024', 2, 4, '20:30:00');

-- 16588 BKN Express: Bangalore -> Chennai
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('16588', 3, 1, '14:00:00'), ('16588', 4, 2, '20:00:00');

-- 18238 Chhattisgarh Express: Mumbai -> Jhansi -> Agra -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('18238', 9, 1, '14:00:00'), ('18238', 7, 2, '02:00:00'), ('18238', 1, 3, '05:00:00'), ('18238', 8, 4, '11:00:00'), ('18238', 2, 5, '16:00:00');

-- 12004 Lucknow Shatabdi: Delhi -> Lucknow
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12004', 5, 1, '06:30:00'), ('12004', 8, 2, '12:45:00');

-- 12006 Kalka Shatabdi: Delhi -> Agra
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12006', 5, 1, '07:40:00'), ('12006', 1, 2, '09:50:00');

-- 12034 Kanpur Shatabdi: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12034', 5, 1, '06:10:00'), ('12034', 8, 2, '11:30:00'), ('12034', 2, 3, '15:00:00');

-- 12138 Punjab Mail: Mumbai -> Agra -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12138', 9, 1, '19:00:00'), ('12138', 1, 2, '07:30:00'), ('12138', 5, 3, '10:30:00');

-- 12156 Saptagiri Express: Chennai -> Bangalore
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12156', 4, 1, '06:25:00'), ('12156', 3, 2, '11:00:00');

-- 12260 Duronto Express: Delhi -> Mumbai
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12260', 5, 1, '23:00:00'), ('12260', 9, 2, '15:50:00');

-- 12280 Taj Express: Delhi -> Agra
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12280', 5, 1, '07:15:00'), ('12280', 1, 2, '10:00:00');

-- 12312 Kalka Mail: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12312', 5, 1, '07:30:00'), ('12312', 8, 2, '14:00:00'), ('12312', 2, 3, '19:30:00');

-- 12398 Mahabodhi Express: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12398', 5, 1, '15:15:00'), ('12398', 8, 2, '21:30:00'), ('12398', 2, 3, '02:00:00');

-- 12418 Prayagraj Express: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12418', 5, 1, '21:15:00'), ('12418', 8, 2, '03:30:00'), ('12418', 2, 3, '08:00:00');

-- 12488 Seemanchal Express: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12488', 5, 1, '14:00:00'), ('12488', 8, 2, '20:30:00'), ('12488', 2, 3, '01:00:00');

-- 12556 Gorakhdham Express: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12556', 5, 1, '13:40:00'), ('12556', 8, 2, '19:45:00'), ('12556', 2, 3, '00:30:00');

-- 12650 Sampark Kranti: Delhi -> Agra -> Jhansi -> Chennai
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12650', 5, 1, '08:00:00'), ('12650', 1, 2, '11:00:00'), ('12650', 7, 3, '14:30:00'), ('12650', 4, 4, '08:00:00');

-- 12708 AP Sampark Kranti: Delhi -> Agra -> Jhansi -> Bangalore
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12708', 5, 1, '06:50:00'), ('12708', 1, 2, '09:50:00'), ('12708', 7, 3, '13:00:00'), ('12708', 3, 4, '06:30:00');

-- 12804 Vishakapatnam Express: Delhi -> Agra -> Jhansi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12804', 5, 1, '20:30:00'), ('12804', 1, 2, '23:30:00'), ('12804', 7, 3, '03:00:00');

-- 12904 Golden Temple Mail: Mumbai -> Agra -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12904', 9, 1, '21:00:00'), ('12904', 1, 2, '09:00:00'), ('12904', 5, 3, '12:00:00');

-- 12954 August Kranti Rajdhani: Mumbai -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12954', 9, 1, '17:40:00'), ('12954', 5, 2, '10:55:00');

-- 13006 Amritsar Mail: Delhi -> Lucknow
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('13006', 5, 1, '20:30:00'), ('13006', 8, 2, '04:00:00');

-- 14008 Sadhbhavna Express: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('14008', 5, 1, '21:45:00'), ('14008', 8, 2, '05:00:00'), ('14008', 2, 3, '10:30:00');

-- 14016 Dehradun Express: Delhi -> Gwalior -> Jhansi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('14016', 5, 1, '22:00:00'), ('14016', 6, 2, '03:30:00'), ('14016', 7, 3, '05:30:00');

-- 15012 Lucknow Jn Express: Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('15012', 8, 1, '05:30:00'), ('15012', 2, 2, '11:00:00');

-- 15652 Lohit Express: Gwalior -> Jhansi -> Agra -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('15652', 6, 1, '04:00:00'), ('15652', 7, 2, '05:30:00'), ('15652', 1, 3, '08:00:00'), ('15652', 5, 4, '11:00:00');

-- 16032 Andhra Express: Chennai -> Bangalore
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('16032', 4, 1, '18:00:00'), ('16032', 3, 2, '23:30:00');

-- 18610 Ranchi Express: Delhi -> Lucknow -> Banaras
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('18610', 5, 1, '19:00:00'), ('18610', 8, 2, '02:00:00'), ('18610', 2, 3, '07:30:00');

-- 19020 Dehradun Express: Mumbai -> Agra -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('19020', 9, 1, '23:45:00'), ('19020', 1, 2, '12:00:00'), ('19020', 5, 3, '15:00:00');

-- 22110 AC Express: Delhi -> Mumbai
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('22110', 5, 1, '16:00:00'), ('22110', 9, 2, '08:30:00');

-- 22436 Vande Bharat Express: Delhi -> Agra -> Gwalior -> Jhansi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('22436', 5, 1, '06:00:00'), ('22436', 1, 2, '07:40:00'), ('22436', 6, 3, '08:50:00'), ('22436', 7, 4, '10:00:00');

-- 12050 Gatimaan Express: Delhi -> Agra
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12050', 5, 1, '08:10:00'), ('12050', 1, 2, '09:50:00');

-- 12986 Double Decker: Mumbai -> Agra -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('12986', 9, 1, '06:00:00'), ('12986', 1, 2, '18:00:00'), ('12986', 5, 3, '21:00:00');

-- 20504 Tejas Express: Mumbai -> Gwalior -> Delhi
INSERT INTO routes (train_no, station_id, position, arrival_time) VALUES
('20504', 9, 1, '05:30:00'), ('20504', 6, 2, '14:00:00'), ('20504', 5, 3, '17:30:00');

-- Seats for all trains for next 7 days
INSERT INTO seats (train_no, travel_date, seats_available)
SELECT t.train_no, DATE_ADD(CURDATE(), INTERVAL d.day DAY),
    CASE
        WHEN t.train_no IN ('12952','12308','12302','12954','12260','12910') THEN 80
        WHEN t.train_no IN ('22436','12050','12180','12280','12006') THEN 150
        ELSE 120
    END
FROM trains t
CROSS JOIN (
    SELECT 0 AS day UNION SELECT 1 UNION SELECT 2 UNION SELECT 3
    UNION SELECT 4 UNION SELECT 5 UNION SELECT 6
) d;
