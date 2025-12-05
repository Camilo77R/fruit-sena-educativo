drop database if exists Bd_mysql_Rider;
create database Bd_mysql_Rider;

use Bd_mysql_Rider;

create table products (
	id int primary key auto_increment,
    name varchar(100) not null,
    price float not null,
    stock int not null,
    create_At datetime
);

INSERT INTO products (name, price, stock, create_at) VALUES
('Laptop Gamer Nitro 5', 4599000, 12, NOW()),
('Mouse Inalámbrico Logitech M185', 52000, 48, NOW()),
('Teclado Mecánico Redragon Kumara', 189000, 25, NOW()),
('Monitor LG 24” IPS', 689000, 15, NOW()),
('USB 3.0 64GB Kingston', 32000, 100, NOW()),
('Disco SSD 480GB Crucial', 210000, 30, NOW()),
('Audífonos JBL Tune 510BT', 199000, 20, NOW()),
('Silla Gamer Cougar Armor One', 980000, 5, NOW()),
('Tarjeta de Video RTX 4060 8GB', 1799000, 8, NOW()),
('Router TP-Link Archer C6', 159000, 14, NOW());