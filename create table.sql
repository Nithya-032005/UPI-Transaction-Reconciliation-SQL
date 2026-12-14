create database Payment_tracker;
use payment_tracker;

Create table banks (
    bank_id INT PRIMARY KEY,
    bank_name VARCHAR(50) NOT NULL
);

Create table customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    Customer_number Bigint not null,
    Address Varchar(80),
    city VARCHAR(50)
);

Alter table customers
Add column Pincode Varchar(10) After Address;

ALTER TABLE customers
ADD COLUMN Region_type VARCHAR(20) AFTER city;

Create table merchants (
    merchant_id INT PRIMARY KEY,
    merchant_name VARCHAR(50) NOT NULL,
    category VARCHAR(30)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    merchant_id INT NOT NULL,
    order_date DATE NOT NULL,
    payment_mode VARCHAR(20) NOT NULL, 
    order_amount DECIMAL(10, 2) NOT NULL CHECK (order_amount > 0),
    order_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id)
);

Create table Upi_transactions(
Trans_id int primary key,
Trans_Date Date,
Trans_time Time,
Payment_mode Varchar(20),
Amount decimal(10,2) Check(Amount>0),
Trans_status Varchar(30),
Customer_id int,
Merchant_id int,
Foreign key (Customer_id) References Customers(Customer_id),
Foreign Key(Merchant_id) References Merchants(Merchant_id));

ALTER TABLE Upi_transactions
ADD COLUMN order_id INT AFTER Trans_id;

ALTER TABLE Upi_transactions
ADD COLUMN bank_id INT AFTER Order_id;

select * from Upi_transactions;

CREATE TABLE payment_failures (
    failure_id INT PRIMARY KEY,
    trans_id INT NOT NULL,
    failure_reason VARCHAR(100) NOT NULL,
    retry_count INT DEFAULT 0,
    logged_at DATETIME,
    FOREIGN KEY (trans_id) REFERENCES Upi_transactions(Trans_id)
);

CREATE TABLE returns_refunds (
    refund_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    trans_id INT NULL,
    return_reason VARCHAR(100),
    refund_amount DECIMAL(10, 2) NOT NULL CHECK (refund_amount >= 0),
    refund_status VARCHAR(20) NOT NULL, -- 'Pending', 'Processed', 'Failed'
    refund_date DATE NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (trans_id) REFERENCES Upi_transactions(Trans_id)
);


INSERT INTO banks (bank_id, bank_name) VALUES
(1, 'HDFC Bank'),
(2, 'State Bank of India'),
(3, 'ICICI Bank'),
(4, 'Axis Bank'),
(5, 'Kotak Mahindra Bank'),
(6, 'Canara bank');

INSERT INTO customers (customer_id, customer_name, Customer_number, Address, Pincode, city, region_type) VALUES
(101, 'Aadhitiyan B', 9876543210, '14 Perumal Kovil Street, Alangudi', '612801', 'Thiruvarur', 'Rural'),
(102, 'Nithyasri R', 9845123456, '482 Perumal Kovil Street, Melaulur', '614904', 'Thanjavur', 'Rural'),
(103, 'Surya R', 9884556688, '63 Velachery Main Rd, Velachery', '600042', 'Chennai', 'Metro'),
(104, 'Nivetha S', 9841110011, '11 Mount Road, Thousand Lights', '600006', 'Chennai', 'Metro'),
(105, 'Ajith M', 9840110016, '88 Lattice Bridge Rd, Adyar', '600020', 'Chennai', 'Metro'),
(106, 'Deepika L', 9443110021, '27 Usman Road, T Nagar', '600017', 'Chennai', 'Metro'),
(107, 'Bharath V', 9841220031, '5 East Mada St, Mylapore', '600004', 'Chennai', 'Metro'),
(108, 'Aishwarya R', 9840220036, '19 Race Course Rd, Guindy', '600032', 'Chennai', 'Metro'),
(109, 'Vasanth L', 9443220041, '72 GST Road, Tambaram West', '600045', 'Chennai', 'Metro'),
(110, 'Shruti N', 9841330046, '40 Radha Nagar, Chromepet', '600044', 'Chennai', 'Metro'),
(111, 'Ashwin R', 9840330051, '17 Anna Salai, Nandanam', '600035', 'Chennai', 'Metro'),
(112, 'Balaji K', 9443330056, '53 Paper Mills Rd, Perambur', '600011', 'Chennai', 'Metro'),
(113, 'Aravind M', 9789012345, '8 Avinashi Road, Peelamedu', '641004', 'Coimbatore', 'Metro'),
(114, 'Meena L', 9790223355, '56 Race Course Road, Town Hall', '641018', 'Coimbatore', 'Metro'),
(115, 'Dinesh K', 9750778811, '9 Cross Cut Road, Gandhipuram', '641012', 'Coimbatore', 'Metro'),
(116, 'Santhosh D', 9629110018, '62 DB Road, RS Puram', '641002', 'Coimbatore', 'Metro'),
(117, 'Monika R', 9600110023, '19 Sathy Road, Saravanampatti', '641035', 'Coimbatore', 'Metro'),
(118, 'Prakash N', 9677220033, '44 Trichy Road, Singanallur', '641005', 'Coimbatore', 'Metro'),
(119, 'Lokesh M', 9629330053, '12 NSR Road, Saibaba Colony', '641011', 'Coimbatore', 'Metro'),
(120, 'Sudhakar N', 9600330058, '39 Pollachi Main Rd, Ukkadam', '641001', 'Coimbatore', 'Metro'),
(141, 'Karthik S', 9876543211, '14 Nehru Street, Alwarpet', '600018', 'Chennai', 'Metro'),
(142, 'Pooja N', 9444556677, '31 Park Avenue, Anna Nagar', '600040', 'Chennai', 'Metro'),
(121, 'Divya R', 9845123457, '22 Medical College Rd, Membalam', '613004', 'Thanjavur', 'Semi-Urban'),
(122, 'Harish V', 9840112244, '7 South Main Street, Old Bus Stand', '613001', 'Thanjavur', 'Semi-Urban'),
(123, 'Keerthana B', 9443667799, '18 North Main St, Karanthai', '613002', 'Thanjavur', 'Semi-Urban'),
(124, 'Gayathri S', 9789220032, '28 West Main Street, Fort', '613009', 'Thanjavur', 'Semi-Urban'),
(125, 'Abirami S', 9750220042, '9 Arulananda Nagar, 4th Cross', '613007', 'Thanjavur', 'Semi-Urban'),
(126, 'Priya S', 9790330052, '49 East Main Street, Manojiappa', '613001', 'Thanjavur', 'Semi-Urban'),
(127, 'Sneha K', 9677889900, '45 Gandhi Road, Tallakulam', '625002', 'Madurai', 'Semi-Urban'),
(128, 'Praveen T', 9629334466, '12 KK Nagar, Anna Nagar', '625020', 'Madurai', 'Semi-Urban'),
(129, 'Lavanya M', 9600889922, '41 Bypass Road, Kalavasal', '625016', 'Madurai', 'Semi-Urban'),
(130, 'Revathi N', 9500110019, '15 Albert Victor Bridge Rd, Goripalayam', '625002', 'Madurai', 'Semi-Urban'),
(131, 'Janani K', 9566220034, '16 Lake Area, Mattuthavani', '625007', 'Madurai', 'Semi-Urban'),
(132, 'Madhumitha M', 9597220044, '58 North Veli St, Simmakkal', '625001', 'Madurai', 'Semi-Urban'),
(133, 'Sowmya T', 9500330054, '64 Palace Rd, Thiruparankundram', '625005', 'Madurai', 'Semi-Urban'),
(134, 'Vignesh P', 9566112233, '19 Ammamandapam Rd, Srirangam', '620006', 'Trichy', 'Semi-Urban'),
(135, 'Ananya D', 9500445577, '29 Thillai Nagar Main Rd', '620018', 'Trichy', 'Semi-Urban'),
(136, 'Raghul S', 9597990033, '25 Williams Road, Cantonment', '620001', 'Trichy', 'Semi-Urban'),
(137, 'Pranav B', 9884110020, '73 Salai Road, Woraiyur', '620003', 'Trichy', 'Semi-Urban'),
(138, 'Pavithra M', 9842110025, '10 Sundar Nagar, KK Nagar', '620021', 'Trichy', 'Semi-Urban'),
(139, 'Sindhu B', 9884220040, '14 Bharathidasan Salai, Tennur', '620017', 'Trichy', 'Semi-Urban'),
(140, 'Tarun S', 9842330060, '47 Madurai Main Rd, Crawford Colony', '620012', 'Trichy', 'Semi-Urban'),
(143, 'Manoj K', 9789110012, '54 Big Bazaar St, Orathanadu Village', '614625', 'Thanjavur', 'Rural'),
(144, 'Bhavana T', 9790110017, '4 New Bus Stand Rd, Ammapettai Village', '614401', 'Thanjavur', 'Rural'),
(145, 'Muthu V', 9790220037, '61 Pattukkottai Rd, Madukkur Village', '614903', 'Thanjavur', 'Rural'),
(146, 'Keerthi L', 9750330057, '8 Pudukkottai Rd, Sengipatti Village', '613402', 'Thanjavur', 'Rural'),
(147, 'Swathi P', 9677110013, '17 Pollachi Rd, Kinathukadavu Village', '642109', 'Coimbatore', 'Rural'),
(148, 'Nandhini D', 9629220038, '23 Avinashi Rd, Annur Village', '641653', 'Coimbatore', 'Rural'),
(149, 'Sathish K', 9600220043, '30 Sathy Rd, Kovilpalayam Village', '641107', 'Coimbatore', 'Rural'),
(150, 'Varsha P', 9677330048, '81 Trichy Rd, Sulur Village', '641402', 'Coimbatore', 'Rural'),
(151, 'Gokul R', 9566110014, '38 Theni Road, Usilampatti Village', '625532', 'Madurai', 'Rural'),
(152, 'Saravana K', 9597110024, '46 Dindigul Rd, Vadipatti Village', '625218', 'Madurai', 'Rural'),
(153, 'Hariharan T', 9500220039, '37 Sivaganga Rd, Melur Village', '625106', 'Madurai', 'Rural'),
(154, 'Naveen K', 9566330049, '22 South St, Sholavandan Village', '625214', 'Madurai', 'Rural'),
(155, 'Ramya V', 9597330059, '15 Alagar Kovil Rd, Alanganallur Village', '625501', 'Madurai', 'Rural'),
(156, 'Harini V', 9444110015, '21 Main Street, Lalgudi Village', '621601', 'Trichy', 'Rural'),
(157, 'Yuvaraj P', 9444220035, '52 Cauvery Bank Rd, Musiri Village', '621211', 'Trichy', 'Rural'),
(158, 'Karthikeyan R', 9842220045, '26 Agraharam St, Manapparai Village', '621306', 'Trichy', 'Rural'),
(159, 'Roshni D', 9444330050, '35 Main Rd, Thuraiyur Village', '621010', 'Trichy', 'Rural'),
(160, 'Dharani B', 9884330055, '29 Bypass Rd, Samayapuram Village', '621112', 'Trichy', 'Rural');

Select * from Customers;

INSERT INTO merchants (merchant_id, merchant_name, category) VALUES
(201, 'UrbanCart', 'Electronics'),
(202, 'StyleNest', 'Fashion'),
(203, 'FreshBasket', 'Grocery'),
(204, 'SpiceRoute', 'Food'),
(205, 'HomeEase', 'Home Appliances'),
(206, 'BookHaven', 'Books & Stationery'),
(207, 'FitGear', 'Sports & Fitness'),
(208, 'GlowCare', 'Personal Care');

Select * from Merchants;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE Upi_transactions;
SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO Upi_transactions (Trans_id, order_id, bank_id, Trans_Date, Trans_time, Payment_mode, Amount, Trans_status, Customer_id, Merchant_id) VALUES
(5001, 1001, 2, '2026-09-02', '10:14:20', 'PhonePe', 2499.00, 'Failed', 101, 201),
(5002, 1001, 2, '2026-09-02', '10:15:00', 'PhonePe', 2499.00, 'Success', 101, 201),
(5003, 1003, 6, '2026-09-03', '11:05:00', NULL, 1599.00, 'Success', 102, 202),
(5004, 1005, 6, '2026-09-22', '09:28:10', 'Google Pay', 799.00, 'Failed', 102, 208),
(5005, 1005, NULL, '2026-09-22', '09:30:00', 'Google Pay', 799.00, 'Failed', 102, 208),
(5006, 1008, 2, '2026-09-06', '17:58:40', 'Paytm', 4599.00, 'Failed', 145, 201),
(5007, 1008, 2, '2026-09-06', '18:00:00', 'Paytm', 4599.00, 'Success', 145, 201),
(5008, 1011, NULL, '2026-09-09', '17:15:00', 'PhonePe', 890.00, 'Pending', 148, 203),
(5009, 1014, 1, '2026-09-13', NULL, 'Google Pay', 380.00, 'Success', 151, 204),
(5010, 1016, 2, '2026-09-16', '16:28:00', 'BHIM', 3299.00, 'Failed', 153, 201),
(5011, 1016, 2, '2026-09-16', '16:30:00', 'BHIM', 3299.00, 'Success', 153, 201),
(5012, 1019, 6, '2026-09-19', '10:00:00', 'PhonePe', 1399.00, 'Success', 156, 202),
(5013, 1022, 2, '2026-09-23', '18:20:00', 'PhonePe', 1799.00, 'Pending', 159, 207),
(5014, 1025, 3, '2026-09-26', '11:50:00', 'Google Pay', 5499.00, 'Success', 102, 201),
(5015, 1026, 1, '2026-09-02', '12:30:00', 'Google Pay', 1899.00, 'Success', 121, 202),
(5016, 1027, 4, '2026-09-03', '15:13:50', 'PhonePe', 4999.00, 'Failed', 122, 201),
(5017, 1027, 4, '2026-09-03', '15:15:00', 'PhonePe', 4999.00, 'Success', 122, 201),
(5018, 1029, 3, '2026-09-05', '17:00:00', 'Paytm', 3490.00, 'Success', 124, 205),
(5019, 1030, 1, '2026-09-06', '11:10:00', 'Google Pay', 949.00, 'Success', 125, 208),
(5020, 1032, 5, '2026-09-08', '19:20:00', 'CRED', 8499.00, 'Success', 127, 201),
(5021, 1034, 3, '2026-09-10', '16:50:00', NULL, 1499.00, 'Success', 129, 202),
(5022, 1035, 1, '2026-09-11', NULL, 'PhonePe', 590.00, 'Pending', 130, 204),
(5023, 1037, 4, '2026-09-13', '15:40:00', 'Google Pay', 2790.00, 'Success', 132, 205),
(5024, 1039, 2, '2026-09-15', '18:08:30', 'PhonePe', 3999.00, 'Failed', 134, 201),
(5025, 1039, 2, '2026-09-15', '18:10:00', 'PhonePe', 3999.00, 'Success', 134, 201),
(5026, 1040, 1, '2026-09-16', '14:00:00', 'CRED', 2199.00, 'Success', 135, 202),
(5027, 1042, NULL, '2026-09-18', '16:45:00', 'Paytm', 1999.00, 'Success', 137, 207),
(5028, 1043, 3, '2026-09-19', '11:55:00', 'Google Pay', 930.00, 'Success', 138, 203),
(5029, 1045, 5, '2026-09-21', '15:20:00', 'PhonePe', 4290.00, 'Success', 140, 205),
(5030, 1046, 1, '2026-09-22', '10:40:00', 'Google Pay', 699.00, 'Success', 121, 208),
(5031, 1048, 4, '2026-09-24', '17:35:00', 'PhonePe', 810.00, 'Success', 134, 203),
(5032, 1049, 3, '2026-09-25', '12:05:00', 'CRED', 6299.00, 'Pending', 135, 201),
(5033, 1050, 1, '2026-09-01', '11:20:00', 'CRED', 12999.00, 'Success', 103, 201),
(5034, 1051, 3, '2026-09-02', '15:45:00', 'Google Pay', 2499.00, 'Success', 104, 202),
(5035, 1052, 1, '2026-09-03', '09:15:00', 'PhonePe', 1450.00, 'Success', 105, 203),
(5036, 1053, 4, '2026-09-04', '18:30:00', 'CRED', 7999.00, 'Success', 106, 201),
(5037, 1054, 5, '2026-09-05', '20:15:00', 'Google Pay', 680.00, 'Success', 107, 204),
(5038, 1055, 1, '2026-09-06', '13:40:00', 'PhonePe', 5490.00, 'Success', 108, 205),
(5039, 1057, 3, '2026-09-08', '11:50:00', NULL, 1199.00, 'Success', 110, 208),
(5040, 1058, 1, '2026-09-09', '14:23:10', 'CRED', 15999.00, 'Failed', 111, 201),
(5041, 1058, 1, '2026-09-09', '14:25:00', 'CRED', 15999.00, 'Success', 111, 201),
(5042, 1059, 4, '2026-09-10', '10:05:00', 'Google Pay', 1699.00, 'Failed', 112, 202),
(5043, 1060, 3, '2026-09-11', '17:55:00', 'PhonePe', 3890.00, 'Success', 113, 205),
(5044, 1061, 1, '2026-09-12', '08:50:00', 'Google Pay', 1280.00, 'Success', 114, 203),
(5045, 1062, NULL, '2026-09-13', '12:35:00', 'CRED', 9499.00, 'Pending', 115, 201),
(5046, 1063, 5, '2026-09-14', '19:00:00', 'PhonePe', 1899.00, 'Success', 116, 207),
(5047, 1065, 1, '2026-09-16', '11:15:00', 'Google Pay', 999.00, 'Success', 118, 208),
(5048, 1066, 3, '2026-09-17', '14:40:00', 'Paytm', 790.00, 'Success', 119, 206),
(5049, 1068, 1, '2026-09-19', '13:20:00', 'CRED', 6999.00, 'Success', 141, 201),
(5050, 1069, 4, '2026-09-20', '16:50:00', 'PhonePe', 2149.00, 'Success', 142, 202),
(5051, 1070, 1, '2026-09-21', '09:35:00', 'Google Pay', 1560.00, 'Success', 103, 203),
(5052, 1071, 3, '2026-09-22', '14:15:00', 'CRED', 4790.00, 'Success', 104, 205),
(5053, 1072, 5, '2026-09-23', '18:05:00', 'Google Pay', 1349.00, 'Success', 106, 208),
(5054, 1073, 1, '2026-09-24', '11:40:00', 'CRED', 11499.00, 'Success', 113, 201),
(5055, 1074, 3, '2026-09-25', '15:25:00', 'PhonePe', 1999.00, 'Success', 116, 202),
(5056, 1075, 4, '2026-09-26', NULL, 'Google Pay', 2599.00, 'Pending', 141, 207),
(5057, 1076, 1, '2026-09-27', '12:50:00', 'PhonePe', 720.00, 'Success', 142, 204),
(5058, 1077, 1, '2026-09-27', '16:30:00', 'CRED', 8899.00, 'Success', 105, 201),
(5059, 1078, 3, '2026-09-28', '10:15:00', 'Google Pay', 1599.00, 'Success', 108, 202),
(5060, 1079, 5, '2026-09-28', '19:20:00', 'PhonePe', 1190.00, 'Success', 111, 203),
(5061, 1081, 1, '2026-09-29', '11:25:00', 'CRED', 5199.00, 'Success', 121, 201),
(5062, 1082, 3, '2026-09-29', '15:50:00', 'Google Pay', 1849.00, 'Success', 128, 202);

select * from Upi_transactions;

USE Payment_tracker;

INSERT INTO orders (order_id,customer_id,merchant_id,order_date,payment_mode,order_amount,order_status) VALUES
(1001, 101, 201, '2026-09-02', 'UPI', 2499.00, 'Delivered'),
(1002, 101, 203, '2026-09-02', 'COD', 1249.00, 'Delivered'),
(1003, 102, 202, '2026-09-03', 'UPI', 1599.00, 'Delivered'),
(1004, 102, 204, '2026-09-12', 'COD', 649.00, 'Returned'),
(1005, 102, 208, '2026-09-22', 'UPI', 799.00, 'Cancelled'),
(1006, 143, 201, '2026-09-04', 'COD', 3199.00, 'Delivered'),
(1007, 144, 202, '2026-09-05', 'COD', 1499.00, 'Returned'),
(1008, 145, 201, '2026-09-06', 'UPI', 4599.00, 'Delivered'),
(1009, 146, 205, '2026-09-07', 'COD', 2890.00, 'Delivered'),
(1010, 147, 208, '2026-09-08', 'COD', 999.00, 'Delivered'),
(1011, 148, 203, '2026-09-09', 'UPI', 890.00, 'Pending'),
(1012, 149, 206, '2026-09-10', 'COD', 749.00, 'Delivered'),
(1013, 150, 202, '2026-09-11', 'COD', 1899.00, 'Delivered'),
(1014, 151, 204, '2026-09-13', 'UPI', 380.00, 'Delivered'),
(1015, 152, 207, '2026-09-14', 'COD', 2299.00, 'Returned'),
(1016, 153, 201, '2026-09-16', 'UPI', 3299.00, 'Delivered'),
(1017, 154, 203, '2026-09-17', 'COD', 1120.00, 'Delivered'),
(1018, 155, 208, '2026-09-18', 'COD', 599.00, 'Cancelled'),
(1019, 156, 202, '2026-09-19', 'UPI', 1399.00, 'Delivered'),
(1020, 157, 205, '2026-09-20', 'COD', 3790.00, 'Delivered'),
(1021, 158, 206, '2026-09-21', 'COD', 899.00, 'Delivered'),
(1022, 159, 207, '2026-09-23', 'UPI', 1799.00, 'Pending'),
(1023, 160, 204, '2026-09-24', 'COD', 450.00, 'Delivered'),
(1024, 101, 202, '2026-09-25', 'COD', 1999.00, 'Delivered'),
(1025, 102, 201, '2026-09-26', 'UPI', 5499.00, 'Delivered'),
(1026, 121, 202, '2026-09-02', 'UPI', 1899.00, 'Delivered'),
(1027, 122, 201, '2026-09-03', 'UPI', 4999.00, 'Delivered'),
(1028, 123, 203, '2026-09-04', 'COD', 950.00, 'Delivered'),
(1029, 124, 205, '2026-09-05', 'UPI', 3490.00, 'Delivered'),
(1030, 125, 208, '2026-09-06', 'UPI', 949.00, 'Returned'),
(1031, 126, 206, '2026-09-07', 'COD', 649.00, 'Delivered'),
(1032, 127, 201, '2026-09-08', 'UPI', 8499.00, 'Delivered'),
(1033, 128, 207, '2026-09-09', 'COD', 2599.00, 'Delivered'),
(1034, 129, 202, '2026-09-10', 'UPI', 1499.00, 'Delivered'),
(1035, 130, 204, '2026-09-11', 'UPI', 590.00, 'Pending'),
(1036, 131, 203, '2026-09-12', 'COD', 1340.00, 'Delivered'),
(1037, 132, 205, '2026-09-13', 'UPI', 2790.00, 'Delivered'),
(1038, 133, 208, '2026-09-14', 'COD', 849.00, 'Returned'),
(1039, 134, 201, '2026-09-15', 'UPI', 3999.00, 'Delivered'),
(1040, 135, 202, '2026-09-16', 'UPI', 2199.00, 'Delivered'),
(1041, 136, 206, '2026-09-17', 'COD', 1199.00, 'Delivered'),
(1042, 137, 207, '2026-09-18', 'UPI', 1999.00, 'Delivered'),
(1043, 138, 203, '2026-09-19', 'UPI', 930.00, 'Delivered'),
(1044, 139, 204, '2026-09-20', 'COD', 520.00, 'Cancelled'),
(1045, 140, 205, '2026-09-21', 'UPI', 4290.00, 'Delivered'),
(1046, 121, 208, '2026-09-22', 'UPI', 699.00, 'Delivered'),
(1047, 123, 202, '2026-09-23', 'COD', 1699.00, 'Delivered'),
(1048, 134, 203, '2026-09-24', 'UPI', 810.00, 'Delivered'),
(1049, 135, 201, '2026-09-25', 'UPI', 6299.00, 'Pending'),
(1050, 103, 201, '2026-09-01', 'UPI', 12999.00, 'Delivered'),
(1051, 104, 202, '2026-09-02', 'UPI', 2499.00, 'Delivered'),
(1052, 105, 203, '2026-09-03', 'UPI', 1450.00, 'Delivered'),
(1053, 106, 201, '2026-09-04', 'UPI', 7999.00, 'Returned'),
(1054, 107, 204, '2026-09-05', 'UPI', 680.00, 'Delivered'),
(1055, 108, 205, '2026-09-06', 'UPI', 5490.00, 'Delivered'),
(1056, 109, 207, '2026-09-07', 'COD', 2999.00, 'Delivered'),
(1057, 110, 208, '2026-09-08', 'UPI', 1199.00, 'Delivered'),
(1058, 111, 201, '2026-09-09', 'UPI', 15999.00, 'Delivered'),
(1059, 112, 202, '2026-09-10', 'UPI', 1699.00, 'Cancelled'),
(1060, 113, 205, '2026-09-11', 'UPI', 3890.00, 'Delivered'),
(1061, 114, 203, '2026-09-12', 'UPI', 1280.00, 'Delivered'),
(1062, 115, 201, '2026-09-13', 'UPI', 9499.00, 'Pending'),
(1063, 116, 207, '2026-09-14', 'UPI', 1899.00, 'Delivered'),
(1064, 117, 202, '2026-09-15', 'COD', 2299.00, 'Returned'),
(1065, 118, 208, '2026-09-16', 'UPI', 999.00, 'Delivered'),
(1066, 119, 206, '2026-09-17', 'UPI', 790.00, 'Delivered'),
(1067, 120, 204, '2026-09-18', 'COD', 540.00, 'Delivered'),
(1068, 141, 201, '2026-09-19', 'UPI', 6999.00, 'Delivered'),
(1069, 142, 202, '2026-09-20', 'UPI', 2149.00, 'Delivered'),
(1070, 103, 203, '2026-09-21', 'UPI', 1560.00, 'Delivered'),
(1071, 104, 205, '2026-09-22', 'UPI', 4790.00, 'Delivered'),
(1072, 106, 208, '2026-09-23', 'UPI', 1349.00, 'Delivered'),
(1073, 113, 201, '2026-09-24', 'UPI', 11499.00, 'Delivered'),
(1074, 116, 202, '2026-09-25', 'UPI', 1999.00, 'Delivered'),
(1075, 141, 207, '2026-09-26', 'UPI', 2599.00, 'Pending'),
(1076, 142, 204, '2026-09-27', 'UPI', 720.00, 'Delivered'),
(1077, 105, 201, '2026-09-27', 'UPI', 8899.00, 'Delivered'),
(1078, 108, 202, '2026-09-28', 'UPI', 1599.00, 'Delivered'),
(1079, 111, 203, '2026-09-28', 'UPI', 1190.00, 'Delivered'),
(1080, 114, 206, '2026-09-28', 'COD', 849.00, 'Delivered'),
(1081, 121, 201, '2026-09-29', 'UPI', 5199.00, 'Delivered'),
(1082, 128, 202, '2026-09-29', 'UPI', 1849.00, 'Delivered');

Select*from orders;

INSERT INTO payment_failures (failure_id,trans_id,failure_reason,retry_count,logged_at) VALUES
(9001, 5001, 'Bank server timeout', 1, '2026-09-02 10:14:25'),
(9002, 5004, 'UPI PIN incorrect', 1, '2026-09-22 09:28:15'),
(9003, 5005, 'Insufficient balance', 0, NULL),
(9004, 5006, 'Issuer bank switch down', 1, '2026-09-06 17:58:46'),
(9005, 5010, 'Daily UPI limit exceeded', 1, '2026-09-16 16:28:05'),
(9006, 5016, 'Network gateway error', 1, '2026-09-03 15:13:56'),
(9007, 5024, 'Session expired by PSP', 1, NULL),
(9008, 5040, 'Beneficiary bank unavailable', 1, '2026-09-09 14:23:16'),
(9009, 5042, 'Transaction declined by bank', 0, '2026-09-10 10:05:08');

Select * from  payment_failures;

INSERT INTO returns_refunds (refund_id,order_id,trans_id,return_reason,refund_amount,refund_status,refund_date) VALUES
(7001, 1004, NULL, 'Wrong item delivered', 649.00, 'Pending', NULL),
(7002, 1005, 5005, 'Order cancelled before dispatch', 799.00, 'Failed', NULL),
(7003, 1007, NULL, 'Size mismatch', 1499.00, 'Processed', '2026-09-08'),
(7004, 1015, NULL, NULL, 2299.00, 'Processed', '2026-09-17'),
(7005, 1030, 5019, 'Damaged packaging', 949.00, 'Processed', '2026-09-09'),
(7006, 1038, NULL, 'Product not as described', 849.00, 'Pending', NULL),
(7007, 1044, NULL, 'Customer cancelled order', 520.00, 'Processed', '2026-09-21'),
(7008, 1053, 5036, 'Quality issue', 7999.00, 'Processed', '2026-09-08'),
(7009, 1059, 5042, 'Payment stuck / order cancelled', 0.00, 'Failed', NULL),
(7010, 1064, NULL, NULL, 2299.00, 'Pending', NULL);

Select * from returns_refunds ;