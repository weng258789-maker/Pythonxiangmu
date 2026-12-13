-- 在空的本地练习库执行一次。商品图片列为示例路径。
CREATE TABLE milktea (
    mid VARCHAR(20) PRIMARY KEY,
    mname VARCHAR(80) NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    image VARCHAR(255)
) DEFAULT CHARSET=utf8mb4;

CREATE TABLE demo_users (
    tel VARCHAR(30) NOT NULL,
    username VARCHAR(60) PRIMARY KEY,
    password_hash VARCHAR(160) NOT NULL
) DEFAULT CHARSET=utf8mb4;

INSERT INTO milktea (mid, mname, price, image) VALUES
('M01', '茉莉奶绿', 12.00, 'jasmine.png'),
('M02', '红茶拿铁', 15.50, 'latte.png');
