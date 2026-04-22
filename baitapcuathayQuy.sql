create database ss6;
use ss6;

create table categories(
	cat_id int primary key auto_increment,
    cat_name varchar(100) not null unique,
    cat_description text
);
create table products(
	pro_id int primary key auto_increment,
    pro_name varchar(100) not null unique,
    pro_price decimal(10,2) not null,
    cat_id int
);
insert into categories(cat_name, cat_description) 
values  ('Trang sức', 'Danh mục 1'),
		('Điện thoại', 'Danh mục 2'),
		('Phụ kiện điện tử', 'Danh mục 3'),
		('Đồ gốm sứ', 'Danh mục 4'),
		('Thời trang nam', 'Danh mục 5'),
        ('Đồ dùng học tập', 'Danh mục 6');
        
insert into products(pro_name,pro_price,cat_id)
values ('Nhẫn PNJ',12000,1),
		('Nhẫn GOLD',10000,1),
        ('Iphone 14 Pro',16000,2),
        ('Bình hoa sữa',5000,4),
        ('Ấm dâu',3000,4),
        ('Samsung Lỏ của Tài',4000,2),
        ('Bút chì',100,6);
        
-- Hàm tổng hợp: SUM, COUNT, MIN, MAX, AVG
-- SUM: tính tổng tiền của toàn bộ sản phẩm trong bảng products
select SUM(pro_price) as total_price
from products;

-- COUNT: đếm trong bảng products xem tổng cộng có bao nhiêu bản ghi
select COUNT(pro_id) as total_record
from products;

-- MIN và MAX: lấy ra sản phẩm có giá bé nhất và lớn nhấtable
select MIN(pro_price)
from products; 

select MAX(pro_price)
from products; 

-- AVG: tính trung bình giá của tất cả sản phẩm trong bảng products
select AVG(pro_price)
from products; 

-- GROUP BY: lấy tổng số tiền của các sản phẩm có cùng danh mục
select cat_id, sum(pro_price)
from products
group by cat_id;

-- HAVING: lọc ra những danh mục có tổng số tiền sản phẩm > 30000
select cat_id , sum(pro_price)
from products
group by cat_id
having sum(pro_price) > 5000
order by sum(pro_price) ASC;

-- INNER JOIN: chỉ trả về những bản ghi có sự xuất hiện ở cả hai bảng
select
	 pro_id,
	 pro_name,
	 pro_price,
	 c.cat_id,
	 cat_name,
	 cat_description
from products p
inner join categories c -- xác định bảng cần JOIN
on p.cat_id = c.cat_id; -- xác định điều kiện, điểm chung giữa hai bảng

-- LEFT JOIN: lấy toàn bộ dữ liệu từ bảng bên trái và các bản ghi khớp từ bảng bên phải.
-- nếu bảng bên phải không có dữ liệu khớp, các cột tương ứng sẽ hiển thị là NULL.
-- bảng bên trái (là bảng đứng sau FROM)
select
	 pro_id,
	 pro_name,
	 pro_price,
	 c.cat_id,
	 cat_name,
	 cat_description
from products p
left join categories c
on p.cat_id = c.cat_id;

-- RIGHT JOIN: ngược lại với left join 
select
	 pro_id,
	 pro_name,
	 pro_price,
	 c.cat_id,
	 cat_name,
	 cat_description
from products p
right join categories c
on p.cat_id = c.cat_id;


-- Bài tập tổng hợp "
-- Tạo bảng Danh mục
CREATE TABLE post_categories (
    post_cat_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    pcat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO post_categories (name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi	
 
 
 -- câu 1: liệt kê danh sách các bài viết kèm theo tên danh mục của chúng.
 -- chỉ hiển thị những bài viết nào đã được phân loại vào một danh mục cụ thể.
 select
	p.post_id,
    p.title,
    p.content,
    p.cat_id,
    p.cat_name
 from posts p
 inner join post_categories pc
 on p.pcat_id = pc.cat_id;
 
 -- câu 2: hiển thị ra tất cả các bài viết có trong cơ sở dữ liệu.
 -- với những bài viết chưa được gán danh mục, cột "tên danh mục" phải hiển thị giá trị NULL.
  select
	p.post_id,
    p.title,
    p.content,
    p.cat_id,
    p.cat_name
 from posts p
 left join post_categories pc
 on p.pcat_id = pc.cat_id;
 
 -- câu 3: liệt kê tất cả các danh mục có trong hệ thống ,
 -- kèm theo tiêu đề các bài viết thuộc danh mục đó (nếu có).
   select
	p.post_id,
    p.title,
    p.content,
    p.cat_id,
    p.cat_name
 from posts p
 right join post_categories pc
 on p.pcat_id = pc.cat_id;
 
-- câu 4: bài viết mồ côi (không có danh mục)
select 
    p.post_id,
    p.title,
    p.content,
    p.pcat_id
from posts p
left join post_categories pc
on p.pcat_id = pc.post_cat_id
where p.pcat_id is null;


-- câu 5: danh mục trống (không có bài viết)
select 
    pc.post_cat_id,
    pc.name
from post_categories pc
left join posts p
on pc.post_cat_id = p.pcat_id
where p.post_id is null;

-- câu 6: thống kê số bài viết theo từng danh mục (có cả 0)
select 
    pc.post_cat_id,
    pc.name,
    count(p.post_id) as total_posts
from post_categories pc
left join posts p
on pc.post_cat_id = p.pcat_id
group by pc.post_cat_id, pc.name;

-- câu 7: bài viết thuộc danh mục chứa "công nghệ"
select 
    p.post_id,
    p.title,
    pc.name as category_name
from posts p
inner join post_categories pc
on p.pcat_id = pc.post_cat_id
where pc.name like '%công nghệ%';

-- câu 8: gộp danh mục + bài viết (full outer join giả lập)
select 
    pc.name as category_name,
    p.title
from post_categories pc
left join posts p
on pc.post_cat_id = p.pcat_id

union

select 
    pc.name as category_name,
    p.title
from posts p
left join post_categories pc
on p.pcat_id = pc.post_cat_id;

-- câu 9: danh mục có nhiều bài viết nhất
select 
    pc.name,
    count(p.post_id) as total_posts
from post_categories pc
left join posts p
on pc.post_cat_id = p.pcat_id
group by pc.post_cat_id, pc.name
order by total_posts desc
limit 1;

-- câu 10: sắp xếp bài viết theo danh mục a-z, cùng danh mục thì mới nhất trước
select 
    p.post_id,
    p.title,
    pc.name as category_name,
    p.created_at
from posts p
left join post_categories pc
on p.pcat_id = pc.post_cat_id
order by 
    pc.name asc,
    p.created_at desc;