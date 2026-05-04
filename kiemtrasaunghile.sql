-- Mã đề 001
-- Phần 1: Tạo CSDL và các bảng
drop database if exists Baikiemtrasaunghile;
create database if not exists Baikiemtrasaunghile;
use Baikiemtrasaunghile;

-- Bảng Books
create table Books(
	book_id varchar(5) primary key,
    title varchar(150) unique not null,
    author varchar(100) not null,
    category varchar(50) not null,
    price decimal(10,2) not null,
    status varchar(20) not null
);
-- Bảng Members
create table members(
	member_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    membership_type varchar(50) not null
);

-- Bảng Loans
create table loans(
	loan_id int primary key auto_increment,
    book_id varchar(5) not null,
    member_id varchar(5) not null,
    loan_date date not null,
    return_date date,
    foreign key (book_id) references books(book_id),
    foreign key (member_id) references members(member_id)
);
-- Bảng Fines
create table fines(
	fine_id int primary key auto_increment,
    loan_id int not null,
    fine_amount decimal(10,2) not null,
    fine_reason varchar(255) not null,
    foreign key (loan_id) references loans(loan_id)
);

-- Thêm ràng buộc cho cột price: giá sách phải lớn hơn 0
alter table books
add constraint chk_price check (price > 0) ;

-- Thêm cột published_year (INT) vào bảng Books
alter table books
add column published_year int;

-- PHẦN 2: Chèn dữ liệu và Thao tác
-- bảng books
insert into books(book_id, title, author, category, price, status, published_year)
values
	('B01', 'Đất rừng phương Nam', 'Đoàn Giỏi', 'Tiểu thuyết', 120000.00, 'Available', 2020),
    ('B02', 'Lập trình Python', 'Nguyễn Anh', 'Công nghệ', 250000.00, 'Borrowed', 2022),
	('B03', 'Kỹ thuật lập trình C', 'Lê Nam', 'Công nghệ', 180000.00, 'Available', 2021),
	('B04', 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 85000.00, 'Borrowed', 2019),
	('B05', 'Tư duy logic', 'Phạm Minh', 'Kỹ năng', 150000.00, 'Available', 2023);

-- bảng members
insert into members(member_id, full_name, email, phone, membership_type)
values
	('M01', 'Trần Văn An', 'an.tv@gmail.com', '0912345678', 'Student'),
	('M02', 'Nguyễn Thị Bình', 'binh.nt@gmail.com', '0987654321', 'Teacher'),
	('M03', 'Nguyễn Minh Hiếu', 'hieu.nm@gmail.com', '0911223344', 'Student'),
	('M04', 'Phạm Bảo Ngọc', 'ngoc.pb@gmail.com', '0922334455', 'Guest'),
	('M05', 'Lê Hồng Anh', 'anh.lh@gmail.com', '0933445566', 'Student');

-- bảng loans
insert into loans(loan_id, book_id, member_id, loan_date, return_date)
values
	(1, 'B02', 'M01', '2025-11-10', '2025-11-20'),
	(2, 'B04', 'M03', '2025-11-12', NULL),
	(3, 'B01', 'M02', '2025-11-15', '2025-11-25'),
	(4, 'B02', 'M05', '2025-12-01', NULL),
	(5, 'B03', 'M01', '2025-12-05', '2025-12-15'),
	(6, 'B05', 'M03', '2025-12-10', NULL);

-- bảng fines
insert into fines(fine_id, loan_id, fine_amount, fine_reason)
values
	(1, 1, 15000.00, 'Quá hạn 5 ngày'),
	(2, 3, 5000.00, 'Làm rách trang sách'),
	(3, 5, 20000.00, 'Quá hạn 7 ngày');

-- Cập nhật membership_type của độc giả 'M01' thành 'Teacher'.
update members
set membership_type = 'Teacher'
where member_id = 'M01';

-- Tăng giá sách (price) thêm 5% cho các sách thuộc thể loại 'Công nghệ'
update books
set price = price * 1.05 
where category = 'Công nghệ';

-- Xóa các khoản phạt (Fines) có số tiền (fine_amount) nhỏ hơn 10,000.
delete from Fines
where fine_amount < 10000;

-- Cập nhật status của tất cả các cuốn sách có năm xuất bản (published_year) trước năm 2020 thành 'Lost'
update books
set status = 'Lost'
where published_year < '2020';

-- Cập nhật return_date thành ngày hiện tại cho tất cả các đơn mượn (Loans) của độc giả có mã 'M01' mà chưa trả sách (đang có return_date là NULL)
update Loans
set return_date = current_date()
where member_id = 'M01' and return_date is null;

-- Phần 3 : Truy vấn dữ liệu
-- Liệt kê tất cả sách có giá từ 100,000 đến 500,000.
select * from books 
where price between 100000 and 500000;

-- Lấy thông tin full_name, email của độc giả có họ 'Nguyễn'.
select full_name, email from members
where full_name like 'Nguyễn%';

-- Hiển thị danh sách sách gồm title, author, sắp xếp theo price giảm dần.
select title, author from books
order by price desc;

-- Lấy ra 3 cuốn sách mới nhất (dựa trên published_year).
select * from books
order by published_year desc
limit 3;

-- Hiển thị thông tin mượn sách (Loans) diễn ra trong tháng 11/2025.
select * from loans
where year(loan_date) = 2025 and month(loan_date) = 11;

-- Hiển thị danh sách các cuốn sách có tên (title) bắt đầu bằng chữ 'L' hoặc kết thúc bằng chữ 'n'
select * from books
where title like 'L%' or title like '%n';

-- Lấy thông tin các đơn mượn sách có ngày mượn (loan_date) nằm trong khoảng từ '2025-11-01' đến '2025-12-15' 
select * from loans
where loan_date < '2025-12-15' and loan_date > '2025-11-01';

-- Hiển thị danh sách độc giả gồm member_id, full_name, phone và sắp xếp theo tên độc giả (full_name) theo bảng chữ cái (A-Z) 
select member_id, full_name, phone from members
order by full_name asc;

-- Nâng cao
-- Hiển thị loan_id, full_name (độc giả), title (sách), loan_date của các độc giả loại 'Student'.
select loan_id, m.full_name , b.title, loan_date from loans as l
join members as m on m.member_id = l.member_id
join books as b on b.book_id = l.book_id
where m.membership_type = 'Student';

-- Thống kê mỗi thể loại (category) có bao nhiêu cuốn sách
select category, count(category) as 'Số lượng'
from books
group by category;

-- Liệt kê danh sách độc giả và tổng số lần họ đã mượn sách. Hiển thị cả người chưa mượn lần nào.
select m.full_name, count(l.member_id) as 'Số lượng'
from loans as l
join members as m on m.member_id = l.member_id
group by m.full_name;

-- Tìm các cuốn sách chưa từng được ai mượn

-- Tính tổng số tiền phạt mà mỗi độc giả phải trả (Hiển thị: full_name, total_fine).

-- Hiển thị tên các độc giả đã mượn trên 2 cuốn sách khác nhau.
select m.full_name, count(l.member_id) as 'Số lượng'
from loans as l
join members as m on m.member_id = l.member_id
group by m.full_name
having count(l.member_id) >= 2;

-- Tìm độc giả đã mượn cuốn sách có giá cao nhất trong thư viện (Hiển thị: full_name, title, price).
select m.full_name, b.title, b.price 
from loans as l
join members as m on m.member_id = l.member_id
join books as b on b.book_id = l.book_id
where b.price = (select max(price) from books);

-- Liệt kê thông tin các cuốn sách thuộc thể loại 'Tiểu thuyết' đã được mượn ít nhất một lần  
select b.title, b.author, b.category, b.price, b.published_year from books as b
join loans as l on l.book_id = b.book_id
where b.category = 'Tiểu thuyết' and b.book_id in (select l.book_id from loans);



