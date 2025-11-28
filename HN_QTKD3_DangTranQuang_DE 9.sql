create database quanly1;
use quanly1;
create table Customers(
customer_id INT AUTO_INCREMENT  primary key,
customer_name VARCHAR(100) not null,
phone VARCHAR(15),
email VARCHAR(100) unique,
loyalty_level VARCHAR(20)
);
create table Dishes(
dish_id INT primary key AUTO_INCREMENT,
dish_name VARCHAR(100) not null,
price DECIMAL(10, 2),
category VARCHAR(50)

);
CREATE TABLE orders (
    order_id INT primary key,
    order_date DATETIME,
   table_number int,
    quantity INT,
    customer_id int,
    dish_id int,
    FOREIGN KEY (customer_id ) REFERENCES Customers(customer_id),
    FOREIGN KEY (dish_id) REFERENCES dishes(dish_id)
    );
insert into customers ( customer_name,phone,email,loyalty_level) values
('Nguyen Van An', '0901111111', 'an.nguyen@email.com', 'Gold'),
('Tran Thi Binh', '0902222222', 'binh.tran@email.com', 'Silver'),
('Le Van Cuong', '0903333333', 'cuong.le@email.com', 'New'),
('Pham Thi Dung', '0904444444', 'dung.pham@email.com', 'Gold'),
('Hoang Van Em', '0905555555', 'em.hoang@email.com', 'New'),
('Do Thi Hoa', '0906666666', 'hoa.do@email.com', 'Silver'),
('Vu Van Giang', '0907777777', 'giang.vu@email.com', 'Gold'),
('Bui Thi Hang', '0908888888', 'hang.bui@email.com', 'New'),
('Ngo Van Hung', '0909999999', 'hung.ngo@email.com', 'Silver'),
('Trinh Thi Khoi', '0910000000', 'khoi.trinh@email.com', 'New');
insert into dishes(dish_name,price,category)values
('Nem Ran', 50000, 'Khai vi'),
('Salad Nga', 45000, 'Khai vi'),
('Pho Bo', 60000, 'Mon chinh'),
('Bun Cha', 65000, 'Mon chinh'),
('Com Rang Dua Bo', 70000, 'Mon chinh'),
('Bo Bit Tet', 150000, 'Mon chinh'),
('My Y Sot Kem', 120000, 'Mon chinh'),
('Banh Flan', 25000, 'Trang mieng'),
('Che Hat Sen', 30000, 'Trang mieng'),
('Canh Cua Ca Phao', 40000, 'Mon phu');
insert into orders(order_id,customer_id,dish_id,order_date,table_number)values
(1, 1, 10, '2024-03-01 12:00:00', 2),
(2, 2, 5, '2024-03-01 12:15:00', 1),
(3, 3, 2, '2024-03-01 12:30:00', 3),
(4, 4, 8, '2024-03-02 18:00:00', 2),
(5, 5, 4, '2024-03-02 18:30:00', 1),
(6, 6, 1, '2024-03-02 19:00:00', 2),
(7, 7, 3, '2024-03-03 12:00:00', 1),
(8, 8, 6, '2024-03-03 13:00:00', 5),
(9, 9, 7, '2024-03-04 19:30:00', 2),
(10, 10, 9, '2023-12-20 20:00:00', 1);
-- Cập nhật giá (price) của món "Bo Bit Tet" thành 180000.
update dishes
set price = 180000
where dish_id=6;
-- Cập nhật số bàn (table_number) của đơn hàng có order_id = 1 thành 12.
update orders
set table_number = 12
where order_id = 1;
-- Xóa các đơn hàng trong bảng Orders có năm gọi món (order_date) là 2023.
delete from orders 
where order_id=1 and customer_id=10 ;
-- Xóa món ăn có tên "Canh Cua Ca Phao" khỏi bảng Dishes.
delete from dishes
 where dish_name= 'canh cua ca phao';
-- Lấy ra danh sách các món ăn thuộc danh mục (category) là "Mon chinh".
SELECT dish_id,dish_name,price,category
FROM dishes
WHERE category = 'mon chinh';
-- Lấy ra danh sách các khách hàng có hạng thành viên (loyalty_level) là "Gold".
SELECT customer_id,Customer_Name,phone,email,loyalty_level
FROM customers
WHERE loyalty_level = 'gold';
-- Lấy ra các món ăn có giá (price) lớn hơn 100,000.
SELECT dish_id,dish_name,category,price
FROM dishes
WHERE price > 100000;

-- Tìm kiếm các khách hàng có email chứa chữ "gmail" hoặc "email".
SELECT customer_id,Customer_Name,phone, loyalty_level,email
FROM customers
WHERE email like '%email%' and '%gamil%'; 
-- Lấy ra thông tin của 3 đơn hàng mới nhất
SELECT order_id,customer_id,dish_id,order_date,table_number
FROM orders
order by Order_Date asc
limit 3;
-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên món ăn (dish_name), Số lượng (quantity) và Ngày gọi (order_date).
SELECT Orders.quantity, Customers.CustomerName, dishes.dish_name, orders.OrderDate
FROM dishes
JOIN Customers ON dishes.Customerid = Customers.Customerid;
join dishes on 

-- Lấy ra tên món ăn và giá tiền của các đơn hàng mà khách hàng "Nguyen Van An" đã gọi.
select dishes.dishname ,dishes.price 
from orders
join 
-- Hiển thị tên khách hàng và tổng tiền phải trả cho đơn hàng đó (Công thức: price * quantity, đặt tên cột là TotalBill).
-- Hiển thị danh sách các món ăn thuộc loại "Khai vi" và tên khách hàng đã gọi chúng.

