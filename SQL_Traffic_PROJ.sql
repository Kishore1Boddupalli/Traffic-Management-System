CREATE DATABASE Traffic_mngnt;
USE Traffic_mngnt;

-- 1. Traffic_Locations
CREATE TABLE traffic_locations (
    loc_id INT PRIMARY KEY,
    loc_name VARCHAR(100),
    area_zone VARCHAR(100)
);

INSERT INTO traffic_locations VALUES
(1, 'KPHB Main Road', 'Kukatpally Zone'),
(2, 'Ameerpet Signal', 'Ameerpet Zone'),
(3, 'Dilsukhnagar X Road', 'LB Nagar Zone'),
(4, 'Gachibowli ORR', 'Gachibowli Zone'),
(5, 'Madhapur', 'Hitech City Zone'),
(6, 'Banjara Hills Road No.12', 'Banjara Zone'),
(7, 'Secunderabad Clock Tower', 'Secunderabad Zone'),
(8, 'Uppal X Road', 'Uppal Zone'),
(9, 'LB Nagar Circle', 'LB Nagar Zone'),
(10, 'Jubilee Hills Checkpost', 'Jubilee Hills Zone');

-- 2. Violation_Types
CREATE TABLE violation_types (
    violation_id INT PRIMARY KEY,
    violation_name VARCHAR(100),
    fine_amount DECIMAL(10,2)
);

INSERT INTO violation_types VALUES
(201, 'No Helmet', 500.00),
(202, 'No Seat Belt', 1000.00),
(203, 'Overspeeding', 1500.00),
(204, 'Signal Jumping', 1000.00),
(205, 'Wrong Side Driving', 1500.00),
(206, 'Drunk and Drive', 10000.00),
(207, 'Using Mobile While Driving', 1000.00),
(208, 'No Pollution Certificate', 500.00);

-- 3. Traffic_Officers
CREATE TABLE traffic_officers (
    officer_id INT PRIMARY KEY,
    officer_name VARCHAR(100),
    badge_no VARCHAR(50)
);

INSERT INTO traffic_officers VALUES
(310, 'Ramesh Kumar', 'TS-BDG-101'),
(311, 'Suresh Reddy', 'TS-BDG-102'),
(312, 'Anil Verma', 'TS-BDG-103'),
(313, 'Sunil Patil', 'TS-BDG-104'),
(314, 'Vijay Singh', 'TS-BDG-105'),
(315, 'Arjun Rao', 'TS-BDG-106'),
(316, 'Prakash', 'TS-BDG-107'),
(317, 'Naresh', 'TS-BDG-108'),
(318, 'Kiran Kumar', 'TS-BDG-109'),
(319, 'Mahesh Babu', 'TS-BDG-110');

-- 4. Vehicle_Owners
CREATE TABLE vehicle_owners (
    owner_id INT PRIMARY KEY,
    owner_name VARCHAR(100),
    phone VARCHAR(20),
    address TEXT
);

INSERT INTO vehicle_owners VALUES
(451, 'Arun Kumar', '9876543210', 'KPHB, Hyderabad'),
(452, 'Sneha Reddy', '9876543211', 'Ameerpet'),
(453, 'Anu Priya', '9876543212', 'Dilsukhnagar'),
(454, 'Rahul Verma', '9876543213', 'Gachibowli'),
(455, 'Suresh', '9876543214', 'Madhapur'),
(456, 'Lakshmi', '9876543215', 'Kukatpally'),
(457, 'Naveen', '9876543216', 'Banjara Hills'),
(458, 'Harish', '9876543217', 'Secunderabad'),
(459, 'Keerthi', '9876543218', 'Uppal'),
(460, 'Mahesh', '9876543219', 'LB Nagar'),
(461, 'Swathi', '9876543220', 'Miyapur'),
(462, 'Pavan', '9876543221', 'Kondapur'),
(463, 'Geetha', '9876543222', 'Jubilee Hills'),
(464, 'Rajesh', '9876543223', 'Chanda Nagar'),
(465, 'Sai Krishna', '9876543224', 'ECIL');

-- 5. Vehicles
CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY,
    vehicle_no VARCHAR(20),
    vehicle_type VARCHAR(50),
    owner_id INT,
    FOREIGN KEY (owner_id) REFERENCES vehicle_owners(owner_id) ON UPDATE CASCADE ON DELETE CASCADE
);

INSERT INTO vehicles VALUES
(501, 'TG08AB1234', 'Bike', 451),
(502, 'TS09CD5678', 'Car', 452),
(503, 'TG10EF9012', 'Bike', 463),
(504, 'TS08GH3456', 'Auto', 454),
(505, 'TG11IJ7890', 'Car', 455),
(506, 'TS08KL1235', 'Bike', 460),
(507, 'TG09MN5679', 'Lorry', 457),
(508, 'TS08OP9013', 'Car', 458),
(509, 'TG12QR3457', 'Bike', 451),
(510, 'TS08ST7891', 'Car', 460),
(511, 'TG08UV1236', 'Bike', 452),
(512, 'TS09WX5680', 'Car', 453),
(513, 'TG08YZ9014', 'Bike', 461),
(514, 'TS08AB1237', 'Auto', 462),
(515, 'TG09CD5681', 'Car', 464);

-- 6. Challans (Main Table)
CREATE TABLE challans (
    challan_id INT PRIMARY KEY,
    vehicle_id INT,
    violation_id INT,
    officer_id INT,
    loc_id INT,
    challan_date DATE,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (violation_id) REFERENCES violation_types(violation_id) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (officer_id) REFERENCES traffic_officers(officer_id) ON UPDATE CASCADE ON DELETE CASCADE,
    FOREIGN KEY (loc_id) REFERENCES traffic_locations(loc_id) ON UPDATE CASCADE ON DELETE CASCADE
);

INSERT INTO challans VALUES
(661, 501, 201, 310, 1, '2024-01-10'),
(662, 502, 202, 311, 2, '2024-01-15'),
(663, 503, 203, 310, 3, '2024-02-20'),
(664, 504, 204, 312, 4, '2024-02-25'),
(665, 505, 207, 311, 5, '2024-03-10'),
(666, 506, 201, 313, 6, '2024-03-18'),
(667, 507, 205, 310, 7, '2024-04-05'),
(668, 508, 206, 314, 8, '2024-04-12'),
(669, 509, 201, 312, 1, '2024-05-20'),
(670, 510, 203, 315, 2, '2024-06-15'),
(671, 511, 202, 311, 3, '2024-07-10'),
(672, 512, 204, 316, 4, '2024-07-22'),
(673, 513, 201, 310, 5, '2024-08-08'),
(674, 514, 208, 317, 6, '2024-09-14'),
(675, 515, 203, 313, 7, '2024-10-05'),
(676, 501, 207, 318, 8, '2024-10-20'),
(677, 502, 201, 312, 9, '2024-11-11'),
(678, 505, 205, 314, 10, '2024-11-25'),
(679, 503, 206, 315, 1, '2024-12-01'),
(680, 501, 202, 311, 2, '2024-12-10');

-- 7. Payments
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    challan_id INT,
    payment_date DATE,
    payment_status VARCHAR(20),
    amount_paid DECIMAL(10,2),
    FOREIGN KEY (challan_id) REFERENCES challans(challan_id) ON UPDATE CASCADE ON DELETE CASCADE
);

INSERT INTO payments VALUES
(721, 661, '2024-01-11', 'Paid', 500.00),
(722, 662, '2024-01-16', 'Paid', 1000.00),
(723, 663, '2024-02-21', 'Paid', 1500.00),
(724, 664, '2024-02-26', 'Unpaid', 1000.00),
(725, 665, '2024-03-11', 'Paid', 1000.00),
(726, 666, '2024-03-19', 'Unpaid', 500.00),
(727, 667, '2024-04-06', 'Paid', 1500.00),
(728, 668, '2024-04-13', 'Paid', 10000.00),
(729, 669, '2024-05-21', 'Paid', 500.00),
(730, 670, '2024-06-16', 'Unpaid', 1500.00),
(731, 671, '2024-07-11', 'Paid', 1000.00),
(732, 672, '2024-07-23', 'Paid', 1000.00),
(733, 673, '2024-08-09', 'Unpaid', 500.00),
(734, 674, '2024-09-15', 'Paid', 500.00),
(735, 675, '2024-10-06', 'Paid', 1500.00),
(736, 676, '2024-10-21', 'Unpaid', 1000.00),
(737, 677, '2024-11-12', 'Paid', 500.00),
(738, 678, '2024-11-26', 'Paid', 1500.00),
(739, 679, '2024-12-02', 'Unpaid', 10000.00),
(740, 680, '2024-12-11', 'Paid', 1000.00);

-- 1. Traffic lo
-- Hotspot locations count
SELECT l.loc_name, COUNT(c.challan_id) AS total_challans
FROM traffic_locations l 
JOIN challans c ON l.loc_id = c.loc_id
GROUP BY l.loc_name ORDER BY total_challans DESC;

-- Zone wise locations
SELECT area_zone, COUNT(*) FROM traffic_locations
GROUP BY area_zone;


-- 2. violatio types
-- Most repeated violation
SELECT v.violation_name, COUNT(c.challan_id) AS times
FROM violation_types v 
JOIN challans c ON v.violation_id = c.violation_id
GROUP BY v.violation_name ORDER BY times DESC;

-- Highest & Lowest with Names
SELECT violation_name, fine_amount, 'Highest Fine' AS fine_type
FROM violation_types
WHERE fine_amount = (SELECT MAX(fine_amount) FROM violation_types)
UNION ALL
SELECT violation_name, fine_amount, 'Lowest Fine' AS fine_type
FROM violation_types
WHERE fine_amount = (SELECT MIN(fine_amount) FROM violation_types);


-- 3. traffic officers
-- Officer performance
CREATE VIEW officer_performance_view AS
SELECT o.officer_name, COUNT(c.challan_id) AS challans_issued
FROM traffic_officers o
JOIN challans c ON o.officer_id = c.officer_id
GROUP BY o.officer_name
ORDER BY challans_issued DESC;
SELECT * FROM officer_performance_view;

-- Least active
SELECT officer_name FROM traffic_officers WHERE officer_id NOT IN 
(SELECT officer_id FROM challans GROUP BY officer_id HAVING COUNT(*) > 1);


-- 4. vehicle owners
-- Repeat offender owner
SELECT vo.owner_name, COUNT(c.challan_id) AS total
FROM vehicle_owners vo JOIN vehicles vh ON vo.owner_id = vh.owner_id
JOIN challans c ON vh.vehicle_id = c.vehicle_id
GROUP BY vo.owner_name ORDER BY total DESC LIMIT 1;

-- Owners with multiple vehicles
SELECT owner_id, COUNT(*) FROM vehicles 
GROUP BY owner_id HAVING COUNT(*) > 1;


-- 5. Vehicle TG/TS - Total Fine Comparison
SELECT
SUM(CASE WHEN v.vehicle_no LIKE 'TG%' THEN vt.fine_amount ELSE 0 END) AS TG_Total_Fine,
SUM(CASE WHEN v.vehicle_no LIKE 'TS%' THEN vt.fine_amount ELSE 0 END) AS TS_Total_Fine,
SUM(vt.fine_amount) AS Grand_Total_Fine
FROM vehicles v
JOIN challans c ON v.vehicle_id = c.vehicle_id
JOIN violation_types vt ON c.violation_id = vt.violation_id;

-- Vehicle type wise challans
SELECT vehicle_type, COUNT(c.challan_id) AS challans
FROM vehicles v 
JOIN challans c ON v.vehicle_id = c.vehicle_id
GROUP BY vehicle_type;


-- 6. challans
-- Month wise challans
DELIMITER //
create PROCEDURE GetMonthWiseChallans()
BEGIN
SELECT  MONTHNAME(challan_date) AS month_name, COUNT(*) AS total_challans
FROM challans
GROUP BY MONTHNAME(challan_date)
ORDER BY total_challans DESC;
END 
// DELIMITER ;
CALL GetMonthWiseChallans();

-- Repeat vehicle
SELECT vehicle_no, COUNT(*) FROM vehicles v 
JOIN challans c ON v.vehicle_id=c.vehicle_id
GROUP BY vehicle_no ORDER BY COUNT(*) DESC LIMIT 1;


-- 7. payments
-- Paid vs Unpaid
SELECT payment_status, COUNT(*), SUM(amount_paid) FROM payments GROUP BY payment_status;

-- Total collected vs pending 
SELECT
SUM(CASE WHEN payment_status = 'Paid' THEN amount_paid ELSE 0 END) AS total_collected,
SUM(CASE WHEN payment_status = 'Unpaid' THEN amount_paid ELSE 0 END) AS total_pending,
SUM(amount_paid) AS total_fine_amount
FROM payments;


-- Delay
SELECT DATEDIFF(p.payment_date, c.challan_date) AS delay_days 
FROM payments p JOIN challans c ON p.challan_id=c.challan_id;