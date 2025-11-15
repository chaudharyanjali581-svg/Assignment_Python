CREATE Table client_master(client_no VARCHAR(6)PRIMARY KEY check(left(client_no,1)='C'),
name VARCHAR(20)NOT NULL,
city VARCHAR(15),
pincode INT(8),
state VARCHAR(15),
baldue DECIMAL(10,2));

INSERT INTO client_master VALUES
    ('C00001','Ivan Bayross','Mumbai',400054,'Maharashtra',15000),
    ('C00003','Chhaya Bankar','Mumbai',400057,'Maharashtra',5000),
    ('C00004','Ashwini Joshi','Bangalore',560001,'Karnataka',0),
    ('C00005','Hansel Colaco','Mumbai',400060,'Maharashtra',2000),
    ('C00006','Deepak Sharma','Mangalore',560050,'Karnataka',0);

SELECT* FROM client_master;

SELECT name,city FROM client_master;

SELECT pincode,state,baldue FROM client_master;

SELECT DISTINCT state,city FROM client_master;

SELECT COUNT(DISTINCT city) FROM client_master;

SELECT* from client_master
WHERE state='Karnataka';

SELECT* FROM client_master
WHERE baldue>0 AND name LIKE 'I%';
SELECT* FROM client_master
ORDER BY client_no DESC;
SELECT* FROM client_master
ORDER BY name DESC;
SELECT* FROM client_master
ORDER BY name ASC,city DESC;
SELECT* FROM client_master
WHERE baldue=0 OR name LIKE 'I%';
SELECT* FROM client_master
WHERE city='Mumbai' AND (name like 'C%' OR name LIKE 'H%');
SELECT* FROM client_master
WHERE NOT city='Mumbai';
SELECT* FROM client_master
WHERE name NOT LIKE 'I';
SELECT* FROM client_master
WHERE baldue NOT BETWEEN 0 AND 2000;
SELECT* FROM client_master
WHERE city NOT in ('Mumbai','Bangalore');
SELECT city FROM client_master
WHERE city is NOT NULL;
SELECT* from client_master
LIMIT 3;
SELECT* FROM client_master
WHERE city='Mumbai'
LIMIT 3;
SELECT MAX(baldue)
FROM client_master;
SELECT COUNT(*)
FROM client_master;
SELECT COUNT(city)
FROM client_master;


CREATE table product_master(product_no VARCHAR(6) PRIMARY KEY check(left(product_no,1)='P'),
description VARCHAR(15) NOT NULL,
profit_percent DECIMAL(4,2) NOT NULL,
unit_measure VARCHAR(10) NOT NULL,
qty_on_hand INT(8) NOT NULL,
reorder_lvl INT(8) NOT NULL,
sell_price DECIMAL(8,2) NOT NULL check(sell_price<>0));

ALTER Table product_master(cost_price DECIMAL(8,2) NOT NULL check(cost_price<>0));


INSERT INTO product_master VALUES
('P00001','T-Shirts',5,'Piece',200,50,350,250),
('P03453','Shirts',6,'Piece',150,50,500,350),
('P06734','Cotton Jeans',5,'Piece',100,20,600,450),
('P07865','Jeans',5,'Piece',100,20,750,500),
('P07868','Trousers',2,'Piece',150,50,850,550),
('P07885','Pull Overs',2.5,'Piece',80,30,700,450),
('P07965','Denim Shirts',4,'Piece',100,40,350,250),
('P07975','Lycra Tops',5,'piece',70,30,300,175),
('P08865','Skirts',5,'Piece',75,30,450,300);

SELECT* FROM product_master;
SELECT COUNT(sell_price)
FROM product_master
where sell_price>400;
SELECT COUNT(DISTINCT sell_price)
FROM product_master;

CREATE Table salesman_master(salesman_no VARCHAR(6) PRIMARY KEY check(left(salesman_no,1)='S'),
salesman_name VARCHAR(20) not NULL,
address1 VARCHAR(30) NOT NULL,
address2 VARCHAR(30),
city VARCHAR(20),
pincode INT(8),
state VARCHAR(20),
salamt DECIMAL(8,2) NOT NULL check(salamt<>0),
tgtto_get DECIMAL(6,2) NOT NULL check(tgtto_get<>0),
ytd_sales DECIMAL(6,2) NOT NULL,
remarks VARCHAR(60));

INSERT INTO salesman_master VALUES
('S00001','Aman','A/14','Worli','Mumbai',400002,'Maharashtra',3000,100,50,'Good'),
('S00002','Omkar','65','Nariman','Mumbai',400001,'Maharashtra',3000,200,100,'Good'),
('S00003','Raj','P-7','Bandra','Mumbai',400032,'Maharashtra',3000,200,100,'Good'),
('S00004','Ashish','A/5','Juhu','Bombay',400044,'Maharashtra',3500,200,150,'Good');

SELECT* FROM salesman_master;


CREATE Table sales_order(order_no VARCHAR(6) PRIMARY KEY check(left(order_no,1)='O'),
client_no VARCHAR(6),
FOREIGN KEY(client_no) REFERENCES client_master(client_no),
order_date DATE NOT NULL,
dely_addr VARCHAR(25),
salesman_no VARCHAR(6),
FOREIGN KEY(salesman_no) REFERENCES salesman_master(salesman_no),
dely_type CHAR(1),
bill_yn CHAR(1),
dely_date DATE,
order_status VARCHAR(10));


INSERT INTO sales_order VALUES
    ('O19003','C00001','2002-04-03','Delhi','S00001','F','Y','2002-04-07','Fulfilled'),
    ('O46866','C00004','2002-05-20','Delhi','S00002','P','N','2002-05-22','Cancelled'),
    ('O19008','C00005','2002-05-24','Delhi','S00004','F','N','1996-07-26','IN Process'),
    ('O19001','C00006','2002-06-12','Delhi','S00001','F','N','2002-07-20','In Process'),
    ('O19002','C00003','2002-06-25','Delhi','S00002','P','N','2002-07-27','Cancelled');

SELECT* FROM sales_order;


CREATE Table sales_order_details(order_no VARCHAR(6),
FOREIGN KEY(order_no) REFERENCES sales_order(order_no),
product_no VARCHAR(6),
FOREIGN KEY(product_no) REFERENCES product_master(product_no),
qty_ordered INT(8),
qty_disp INT(8),
product_rate DECIMAL(10,2));

INSERT INTO sales_order_details VALUES
('O19001','P00001',4,4,525),
('O19001','P07965',2,1,8400),
('O19001','P07885',2,1,5250),
('O19002','P00001',10,0,525),
('O19003','P03453',2,2,1050),
('O19003','P06734',1,1,12000),
('O46866','P07965',1,0,8400),
('O46866','P07975',1,0,1050),
('O19008','P00001',10,5,525),
('O19008','P07975',5,3,1050);


SELECT* FROM sales_order_details;

