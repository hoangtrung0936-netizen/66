CREATE DATABASE QuanLyThuVien;
USE QuanLyThuVien;
CREATE TABLE TacGia (
    MaTacGia INT AUTO_INCREMENT PRIMARY KEY,
    TenTacGia VARCHAR(100) NOT NULL,
    QuocTich VARCHAR(50)
);
CREATE TABLE DocGia (
    MaDocGia INT AUTO_INCREMENT PRIMARY KEY,
    TenDocGia VARCHAR(100) NOT NULL,
    DiaChi VARCHAR(255),
    SoDienThoai VARCHAR(15) UNIQUE
    );
    insert into TacGia(tentacgia,quoctich)
    values('Nguyễn Nhật Ánh', 'Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
insert into DocGia(tendocgia,diachi,sodienthoai)
values('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
SELECT *
FROM TacGia
WHERE QuocTich = 'Việt Nam';
SELECT *
FROM DocGia
WHERE DiaChi LIKE '%Hà Nội%';
select tendocgia,sodienthoai
from docgia;
update docgia
set diachi='200 đường xyz, tp thủ đức'
where madocgia=2;
delete from docgia
where madocgia=3;
create table sach(
masach int primary key auto_increment,
tensach varchar(200) not null,
namxuatban int,
matacgia int,
foreign key (matacgia) references tacgia(matacgia)
);
insert into sach(tensach,namxuatban,matacgia)
values('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);
select *
from sach
where namxuatban between 1990 and 2000;
select *
from sach
where tensach in ('Harry Potter và Hòn đá Phù thủy' , 'Harry Potter và Phòng chứa Bí mật');
select *
from sach
where matacgia=1 And Namxuatban >2000;
select *
from sach
order by namxuatban desc;
select *
from sach 
order by tendocgia;
create table phieumuon(
maphieumuon int AUTO_INCREMENT PRIMARY KEY,
ngaymuon date,
ngaytra date null,
madocgia int,
foreign key(madocgia) references(docgia),
masach int,
foreign key(masach) references(sach)
);

