DROP DATABASE IF EXISTS location_delivery_db;
CREATE DATABASE location_delivery_db;
USE location_delivery_db;


CREATE TABLE locations (id varchar(20) NOT NULL, name varchar(150) NOT NULL, x DECIMAL(10, 6) NOT NULL, y DECIMAL(10, 6) NOT NULL,location_type VARCHAR(20) NOT NULL,
CONSTRAINT pk_locations PRIMARY KEY (id),
CONSTRAINT chk_location_type CHECK (location_type IN ('General', 'DeliveryPoint', 'Warehouse'))
);

CREATE TABLE delivery_points (location_id varchar(20) NOT NULL,delivery_area varchar(100) NOT NULL, priority_level varchar(10) NOT NULL DEFAULT 'Medium',
CONSTRAINT pk_delivery_points  primary key  (location_id),
CONSTRAINT fk_dp_location foreign key  (location_id) REFERENCES locations(id),
CONSTRAINT chk_priority CHECK (priority_level IN ('Low', 'Medium', 'High'))
);

CREATE TABLE warehouses (location_id varchar(20) NOT NULL,max_capacity  INT NOT NULL CHECK (max_capacity > 0), current_load  INT NOT NULL,
CONSTRAINT pk_warehouses primary key (location_id),
CONSTRAINT fk_wh_location foreign key (location_id) REFERENCES locations(id),
CONSTRAINT chk_load_capacity  CHECK (current_load <= max_capacity)
);

INSERT INTO locations (id, name, x, y, location_type) VALUES
('LOC_1',  'Rabia Location',          32.013379, 35.902490, 'General'),
('LOC_2',  'Abdali Location',         31.925846, 35.816643, 'General'),
('LOC_3',  'Um Uthaina Location',     31.992819, 35.863302, 'General'),
('LOC_4',  'Wehdat Location',         31.891013, 36.029467, 'General'),
('LOC_5',  'Zarqa Location',          31.926150, 35.906261, 'General'),
('LOC_6',  'Tafilah Location',        32.088570, 36.099140, 'General'),
('LOC_7',  'Mafraq Location',         32.027138, 35.926973, 'General'),
('LOC_8',  'Deir Ghbar Location',     31.929893, 35.995394, 'General'),
('LOC_9',  'Dabouq Location',         32.084893, 35.925821, 'General'),
('LOC_10', 'Wadi Seer Location',      31.952872, 35.852181, 'General'),
('DP_1',   'Abdali Delivery',         32.084891, 35.957110, 'DeliveryPoint'),
('DP_2',   'Hashmi Shamali Delivery', 31.979426, 35.980717, 'DeliveryPoint'),
('DP_3',   'Sweileh Delivery',        31.984223, 35.957784, 'DeliveryPoint'),
('DP_4',   'Na ur Delivery',          32.073756, 35.869388, 'DeliveryPoint'),
('DP_5',   'Abu Nsair Delivery',      32.098993, 36.034718, 'DeliveryPoint'),
('DP_6',   'Amman Delivery',          31.956410, 35.939057, 'DeliveryPoint'),
('DP_7',   'Karak Delivery',          32.012651, 35.940251, 'DeliveryPoint'),
('DP_8',   'Irbid Delivery',          32.075821, 35.934248, 'DeliveryPoint'),
('DP_9',   'Madaba Delivery',         31.907003, 36.071820, 'DeliveryPoint'),
('DP_10',  'Aqaba Delivery',          31.903191, 35.984115, 'DeliveryPoint'),
('WH_1',   'Zarqa Warehouse',         32.079823, 36.068908, 'Warehouse'),
('WH_2',   'Salt Warehouse',          31.951735, 36.048371, 'Warehouse'),
('WH_3',   'Jerash Warehouse',        32.043166, 35.834545, 'Warehouse'),
('WH_4',   'Khalda Warehouse',        32.072118, 36.007039, 'Warehouse'),
('WH_5',   'Fuheis Warehouse',        31.966723, 36.002598, 'Warehouse'),
('WH_6',   'Zarqa Warehouse 2',       31.867194, 36.087517, 'Warehouse'),
('WH_7',   'Jabal Hussein Warehouse', 32.086359, 35.817507, 'Warehouse'),
('WH_8',   'Dabouq Warehouse',        32.098086, 35.967071, 'Warehouse'),
('WH_9',   'Jubeiha Warehouse',       31.990554, 35.892972, 'Warehouse'),
('WH_10',  'Amman Warehouse',         32.026032, 36.091902, 'Warehouse');
 
INSERT INTO delivery_points (location_id, delivery_area, priority_level) VALUES
('DP_1',  'Abdali',         'High'),
('DP_2',  'Hashmi Shamali', 'High'),
('DP_3',  'Sweileh',        'High'),
('DP_4',  'Na ur',          'High'),
('DP_5',  'Abu Nsair',      'Medium'),
('DP_6',  'Amman',          'Medium'),
('DP_7',  'Karak',          'Low'),
('DP_8',  'Irbid',          'Low'),
('DP_9',  'Madaba',         'Low'),
('DP_10', 'Aqaba',          'Low');
 
INSERT INTO warehouses (location_id, max_capacity, current_load) VALUES
('WH_1',  1000, 796),   
('WH_2',   200,   9), 
('WH_3',   200, 191),   
('WH_4',  1000,  18),   
('WH_5',  1000, 850),  
('WH_6',  1000, 833),   
('WH_7',   500, 404),   
('WH_8',   100,  55), 
('WH_9',  1000, 887),   
('WH_10',  200,  59);   


SELECT a.id AS from_id, a.name AS from_name, b.id AS to_id, b.name AS to_name,
    ROUND(SQRT(POW(b.x - a.x, 2) + POW(b.y - a.y, 2)), 6) AS straight_distance,
    ROUND(SQRT(POW(b.x - a.x, 2) + POW(b.y - a.y, 2))* CASE WHEN a.location_type = 'Warehouse' THEN 1.2 ELSE 1.0 END, 6) AS adjusted_distance
FROM locations a
JOIN locations b ON a.id <> b.id
WHERE a.id = 'WH_1' AND b.id = 'DP_6';

CREATE VIEW all_locations_view AS
SELECT l.id, l.name, l.x, l.y,
    CASE 
        WHEN l.location_type = 'DeliveryPoint' THEN 'DeliveryPoint'
        WHEN l.location_type = 'Warehouse' THEN 'Warehouse'
        ELSE 'General'
    END AS type,
    CASE 
        WHEN l.location_type = 'DeliveryPoint' 
            THEN CONCAT('area=', dp.delivery_area, ' | priority=', dp.priority_level)
        WHEN l.location_type = 'Warehouse' 
            THEN CONCAT('load=', w.current_load, '/', w.max_capacity)
        ELSE NULL
    END AS extra_info

FROM locations l
LEFT JOIN delivery_points dp ON l.id = dp.location_id
LEFT JOIN warehouses w ON l.id = w.location_id;

 
SELECT v.id, v.name, v.type,v.x,v.y,
    ROUND((SQRT((v.x - 32.0) * (v.x - 32.0) + (v.y - 36.0) * (v.y - 36.0))) *
        (
            CASE 
                WHEN v.type = 'Warehouse' THEN 1.2
                ELSE 1
            END
        ),6) AS distance_from_reference
FROM all_locations_view v
ORDER BY distance_from_reference;


-- filter1: high-priority delivery points
SELECT l.id, l.name, l.x, l.y, dp.delivery_area, dp.priority_level
FROM delivery_points dp
JOIN locations l ON l.id = dp.location_id
WHERE dp.priority_level = 'High'
ORDER BY l.name;


-- filter2: warehouses with available space
SELECT l.id, l.name, l.x, l.y, w.max_capacity, w.current_load, (w.max_capacity - w.current_load) AS remaining_space
FROM warehouses w
JOIN locations l ON l.id = w.location_id
WHERE w.current_load < w.max_capacity
ORDER BY remaining_space DESC;

-- 8a: Nearest delivery point to WH_1
SELECT dp_loc.id AS delivery_id, dp_loc.name AS delivery_name,dp.priority_level,
    ROUND( SQRT(POW(dp_loc.x - wh_loc.x, 2) + POW(dp_loc.y - wh_loc.y, 2)) * 1.2, 6) AS adjusted_distance
FROM warehouses w
JOIN locations wh_loc ON w.location_id = wh_loc.id
JOIN locations dp_loc ON dp_loc.location_type = 'DeliveryPoint'
JOIN delivery_points dp ON dp.location_id = dp_loc.id
WHERE wh_loc.id = 'WH_1'
ORDER BY adjusted_distance ASC
LIMIT 1;


-- 8b: warehouse capacity status
SELECT l.id, l.name, w.max_capacity, w.current_load,
    ROUND((w.current_load / w.max_capacity) * 100, 1) AS used_pct,
    CASE
        WHEN w.current_load  = w.max_capacity THEN 'FULL'
        WHEN w.current_load >= w.max_capacity * 0.9 THEN 'Nearly full (>=90%)'
        WHEN w.current_load >= w.max_capacity * 0.5 THEN 'Half full (>=50%)'
        ELSE 'Has space (<50%)'
    END AS status
FROM warehouses w
JOIN locations l ON l.id = w.location_id
ORDER BY used_pct DESC;


-- 10a: count number of each location type
SELECT location_type, COUNT(*) AS total_count
FROM locations
GROUP BY location_type
ORDER BY location_type;


-- 10b: Warehouse utilization report
SELECT l.id, l.name, w.max_capacity, w.current_load,
    ROUND((w.current_load / w.max_capacity) * 100, 1) AS used_pct,
    CASE
        WHEN w.current_load = w.max_capacity THEN 'FULL'
        WHEN w.current_load >= w.max_capacity * 0.9 THEN 'Nearly full (>=90%)'
        WHEN w.current_load >= w.max_capacity * 0.5 THEN 'Half full (>=50%)'
        ELSE 'Has space (<50%)'
    END AS status
FROM warehouses w
JOIN locations l ON l.id = w.location_id
ORDER BY used_pct DESC;

-- 10c: highest priority deliveries
SELECT l.id, l.name, dp.delivery_area, dp.priority_level
FROM delivery_points dp
JOIN locations l ON l.id = dp.location_id
WHERE dp.priority_level = 'High'
ORDER BY l.name;