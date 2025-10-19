-- ===================================================================================
-- FILE: CSDL_Tim_viec_lam.sql
-- DESCRIPTION: Script SQL để tạo cơ sở dữ liệu và các bảng cho Hệ thống Tìm việc làm,
--              chèn dữ liệu mẫu và minh họa các thao tác UPDATE, DELETE.
-- DATABASE: MySQL / MariaDB
-- ===================================================================================

-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- PHẦN 1: TẠO CƠ SỞ DỮ LIỆU VÀ CÁC BẢNG (DDL - DATA DEFINITION LANGUAGE)
-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

-- Xóa CSDL nếu đã tồn tại để tránh lỗi
DROP DATABASE IF EXISTS `db_timvieclam_sv`;

-- Tạo CSDL mới với bảng mã utf8mb4 để hỗ trợ tiếng Việt
CREATE DATABASE `db_timvieclam_sv` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Sử dụng CSDL vừa tạo
USE `db_timvieclam_sv`;

-- 1. Bảng TRUONGHOC
CREATE TABLE TRUONGHOC (
    maTruong INT PRIMARY KEY AUTO_INCREMENT,
    tenTruong VARCHAR(255) NOT NULL,
    diaChi VARCHAR(255)
);

-- 2. Bảng NGANHNGHE
CREATE TABLE NGANHNGHE (
    maNganh INT PRIMARY KEY AUTO_INCREMENT,
    tenNganh VARCHAR(255) NOT NULL UNIQUE
);

-- 3. Bảng QUANTRIVIEN
CREATE TABLE QUANTRIVIEN (
    maQTV INT PRIMARY KEY AUTO_INCREMENT,
    hoTen VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    matKhau VARCHAR(255) NOT NULL
);

-- 4. Bảng NHATUYENDUNG
CREATE TABLE NHATUYENDUNG (
    maNTD INT PRIMARY KEY AUTO_INCREMENT,
    tenCongTy VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    matKhau VARCHAR(255) NOT NULL,
    diaChi VARCHAR(255),
    soDienThoai VARCHAR(15),
    website VARCHAR(255),
    logo VARCHAR(255),
    moTa TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Bảng SINHVIEN
CREATE TABLE SINHVIEN (
    maSV INT PRIMARY KEY AUTO_INCREMENT,
    hoTen VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    matKhau VARCHAR(255) NOT NULL,
    soDienThoai VARCHAR(15),
    ngaySinh DATE,
    gioiTinh VARCHAR(10),
    diaChi VARCHAR(255),
    anhDaiDien VARCHAR(255),
    linkCV VARCHAR(255),
    maTruong INT NOT NULL,
    maNganh INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (maTruong) REFERENCES TRUONGHOC(maTruong),
    FOREIGN KEY (maNganh) REFERENCES NGANHNGHE(maNganh)
);

-- 6. Bảng VIECLAM
CREATE TABLE VIECLAM (
    maViecLam INT PRIMARY KEY AUTO_INCREMENT,
    tenViecLam VARCHAR(255) NOT NULL,
    moTaCongViec TEXT NOT NULL,
    yeuCauUngVien TEXT,
    mucLuong VARCHAR(100),
    soLuongTuyen INT,
    diaDiemLamViec VARCHAR(255),
    hanNopHoSo DATETIME NOT NULL,
    ngayDang DATETIME DEFAULT CURRENT_TIMESTAMP,
    trangThai VARCHAR(50) DEFAULT 'Chờ duyệt',
    maNTD INT NOT NULL,
    FOREIGN KEY (maNTD) REFERENCES NHATUYENDUNG(maNTD)
    ON DELETE CASCADE -- Nếu nhà tuyển dụng bị xóa, các việc làm cũng sẽ bị xóa
);

-- 7. Bảng UNGTUYEN
CREATE TABLE UNGTUYEN (
    maUngTuyen INT PRIMARY KEY AUTO_INCREMENT,
    ngayUngTuyen DATETIME DEFAULT CURRENT_TIMESTAMP,
    trangThai VARCHAR(50) DEFAULT 'Đã ứng tuyển',
    CVdaNop VARCHAR(255),
    maSV INT NOT NULL,
    maViecLam INT NOT NULL,
    FOREIGN KEY (maSV) REFERENCES SINHVIEN(maSV) ON DELETE CASCADE,
    FOREIGN KEY (maViecLam) REFERENCES VIECLAM(maViecLam) ON DELETE CASCADE,
    UNIQUE KEY uk_sv_vieclam (maSV, maViecLam) -- Ràng buộc một sinh viên chỉ ứng tuyển 1 lần vào 1 việc
);


-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- PHẦN 2: THÊM DỮ LIỆU MẪU (DML - DATA MANIPULATION LANGUAGE)
-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

-- 1. Thêm dữ liệu cho TRUONGHOC
INSERT INTO TRUONGHOC (tenTruong, diaChi) VALUES
('Đại học Bách khoa Hà Nội', 'Số 1 Đại Cồ Việt, Hai Bà Trưng, Hà Nội'),
('Trường Đại học Kinh tế Quốc dân', '207 Giải Phóng, Đồng Tâm, Hai Bà Trưng, Hà Nội'),
('Trường Đại học Công nghệ - ĐHQGHN', '144 Xuân Thủy, Cầu Giấy, Hà Nội'),
('Học viện Công nghệ Bưu chính Viễn thông', 'Km10, Đường Nguyễn Trãi, Q. Hà Đông, Hà Nội'),
('Đại học FPT', 'Khu CNC Hòa Lạc, Km29, ĐCT08, Thạch Hoà, Thạch Thất, Hà Nội');

-- 2. Thêm dữ liệu cho NGANHNGHE
INSERT INTO NGANHNGHE (tenNganh) VALUES
('Công nghệ Thông tin'), ('Khoa học Máy tính'), ('Kỹ thuật Phần mềm'),
('Hệ thống Thông tin'), ('An toàn Thông tin'), ('Marketing'),
('Quản trị Kinh doanh'), ('Kế toán'), ('Tài chính - Ngân hàng'), ('Thiết kế Đồ họa');

-- 3. Thêm dữ liệu cho QUANTRIVIEN
INSERT INTO QUANTRIVIEN (hoTen, email, matKhau) VALUES
('Admin Quản Trị', 'admin@web.com', 'hashed_password_123'); -- Mật khẩu nên được mã hóa trong thực tế

-- 4. Thêm dữ liệu cho NHATUYENDUNG (20 bản ghi)
INSERT INTO NHATUYENDUNG (tenCongTy, email, matKhau, diaChi, soDienThoai, website) VALUES
('Công ty Cổ phần FPT', 'tuyendung@fpt.com.vn', 'pass123', 'Tòa nhà FPT, 17 Duy Tân, Cầu Giấy, Hà Nội', '02473007300', 'https://fpt.com.vn'),
('Tập đoàn Vingroup', 'tuyendung@vingroup.net', 'pass123', 'Số 7, Đường Bằng Lăng 1, KĐT Vinhomes Riverside, Long Biên, Hà Nội', '02439749999', 'https://vingroup.net'),
('Viettel Group', 'tuyendung@viettel.com.vn', 'pass123', 'Lô D26, KĐT Mới Cầu Giấy, Yên Hòa, Cầu Giấy, Hà Nội', '02462556789', 'https://viettel.com.vn'),
('Công ty VNG', 'tuyendung@vng.com.vn', 'pass123', 'Khu chế xuất Tân Thuận, Quận 7, TP.HCM', '02839623888', 'https://vng.com.vn'),
('Công ty TNHH Shopee', 'hr@shopee.vn', 'pass123', 'Tầng 28, Saigon Centre Tower 2, 67 Lê Lợi, P. Bến Nghé, Quận 1, TPHCM', '02873038888', 'https://shopee.vn'),
('Tiki Corporation', 'hr@tiki.vn', 'pass123', '52 Út Tịch, Phường 4, Tân Bình, TPHCM', '19006035', 'https://tiki.vn'),
('Momo (M_Service)', 'hr@momo.vn', 'pass123', 'Tòa nhà Empress, 138-142 Hai Bà Trưng, P. Đa Kao, Q.1, TPHCM', '02873055556', 'https://momo.vn'),
('Suntory PepsiCo Vietnam', 'hr@suntorypepsico.vn', 'pass123', 'Tầng 5, Sheraton Saigon Hotel, 88 Đồng Khởi, Q.1, TPHCM', '02838219437', 'https://suntorypepsico.vn'),
('NashTech Vietnam', 'career@nashtechglobal.com', 'pass123', 'Tầng 5, Tòa nhà HITC, 239 Xuân Thủy, Cầu Giấy, Hà Nội', '02437555880', 'https://nashtechglobal.com'),
('Grab Vietnam', 'careers.vn@grab.com', 'pass123', 'Tầng 2, 268 Tô Hiến Thành, P.15, Q.10, TPHCM', '0902347321', 'https://grab.com/vn'),
('KMS Technology', 'info@kms-technology.com', 'pass123', '123 Cộng Hòa, P.12, Tân Bình, TPHCM', '02838119977', 'https://kms-technology.com'),
('Axon Active Vietnam', 'hr@axon.vn', 'pass123', '39B Trường Sơn, P.4, Tân Bình, TPHCM', '02873099888', 'https://axon.vn'),
('BOSCH Vietnam', 'career.hcm@vn.bosch.com', 'pass123', '364 Cộng Hòa, P.13, Tân Bình, TPHCM', '02862583690', 'https://bosch.com.vn'),
('DEK Technologies Vietnam', 'hr@dektech.vn', 'pass123', '121/137 Le Loi, P. Ben Thanh, Q.1, TPHCM', '02838219901', 'https://dektech.vn'),
('Gameloft Vietnam', 'recruitment.hcmc@gameloft.com', 'pass123', '7-9-11-13, 7th Floor, Etown 2, 364 Cong Hoa, Tan Binh, TPHCM', '02862971158', 'https://gameloft.com'),
('Lazada Vietnam', 'hr@lazada.vn', 'pass123', 'Tầng 19-20, Saigon Centre, 65 Lê Lợi, Bến Nghé, Q.1, TPHCM', '19001077', 'https://lazada.vn'),
('PYCOGroup', 'hr@pycogroup.com', 'pass123', 'Etown 3, 364 Cong Hoa, P.13, Tan Binh, TPHCM', '02838123000', 'https://pycogroup.com'),
('Be Group', 'tuyendung@be.com.vn', 'pass123', 'Tầng 16, Sai Gon Tower, 29 Lê Duẩn, Bến Nghé, Q.1, TPHCM', '1900232345', 'https://be.com.vn'),
('Vinamilk', 'tuyendung@vinamilk.com.vn', 'pass123', 'Số 10, Tân Trào, P. Tân Phú, Q.7, TPHCM', '02854155555', 'https://vinamilk.com.vn'),
('The Coffee House', 'hr@thecoffeehouse.vn', 'pass123', '86-88 Cao Thắng, P.4, Q.3, TPHCM', '18006936', 'https://thecoffeehouse.com');

-- 5. Thêm dữ liệu cho SINHVIEN (20 bản ghi)
INSERT INTO SINHVIEN (hoTen, email, matKhau, soDienThoai, ngaySinh, gioiTinh, diaChi, maTruong, maNganh) VALUES
('Nguyễn Văn An', 'an.nv@student.com', 'pass123', '0912345678', '2003-05-10', 'Nam', 'Hoàng Mai, Hà Nội', 1, 1),
('Trần Thị Bình', 'binh.tt@student.com', 'pass123', '0987654321', '2003-08-15', 'Nữ', 'Cầu Giấy, Hà Nội', 2, 6),
('Lê Minh Cường', 'cuong.lm@student.com', 'pass123', '0912345679', '2002-01-20', 'Nam', 'Ba Đình, Hà Nội', 3, 2),
('Phạm Thị Dung', 'dung.pt@student.com', 'pass123', '0987654322', '2003-11-30', 'Nữ', 'Đống Đa, Hà Nội', 4, 3),
('Hoàng Văn Em', 'em.hv@student.com', 'pass123', '0912345680', '2002-07-25', 'Nam', 'Thanh Xuân, Hà Nội', 5, 4),
('Vũ Thị Giang', 'giang.vt@student.com', 'pass123', '0987654323', '2003-02-18', 'Nữ', 'Hà Đông, Hà Nội', 1, 5),
('Đỗ Minh Hải', 'hai.dm@student.com', 'pass123', '0912345681', '2002-09-05', 'Nam', 'Long Biên, Hà Nội', 2, 7),
('Nguyễn Thị Hằng', 'hang.nt@student.com', 'pass123', '0987654324', '2003-04-12', 'Nữ', 'Tây Hồ, Hà Nội', 3, 8),
('Trần Văn Kiên', 'kien.tv@student.com', 'pass123', '0912345682', '2002-12-01', 'Nam', 'Hai Bà Trưng, Hà Nội', 4, 9),
('Lê Thị Lan', 'lan.lt@student.com', 'pass123', '0987654325', '2003-06-22', 'Nữ', 'Hoàn Kiếm, Hà Nội', 5, 10),
('Phan Văn Mạnh', 'manh.pv@student.com', 'pass123', '0905123456', '2003-01-11', 'Nam', 'Gia Lâm, Hà Nội', 1, 1),
('Bùi Thị Ngọc', 'ngoc.bt@student.com', 'pass123', '0905654321', '2002-10-10', 'Nữ', 'Từ Liêm, Hà Nội', 2, 6),
('Đặng Văn Quang', 'quang.dv@student.com', 'pass123', '0905111222', '2003-03-03', 'Nam', 'Thanh Trì, Hà Nội', 3, 2),
('Võ Thị Rinh', 'rinh.vt@student.com', 'pass123', '0905333444', '2002-08-08', 'Nữ', 'Hoài Đức, Hà Nội', 4, 3),
('Lý Văn Sáng', 'sang.lv@student.com', 'pass123', '0905555666', '2003-07-07', 'Nam', 'Mê Linh, Hà Nội', 5, 4),
('Mai Thị Tâm', 'tam.mt@student.com', 'pass123', '0905777888', '2002-04-04', 'Nữ', 'Sóc Sơn, Hà Nội', 1, 5),
('Hồ Văn Toàn', 'toan.hv@student.com', 'pass123', '0905999000', '2003-09-09', 'Nam', 'Đông Anh, Hà Nội', 2, 7),
('Ngô Thị Uyên', 'uyen.nt@student.com', 'pass123', '0905121212', '2002-06-06', 'Nữ', 'Ba Vì, Hà Nội', 3, 8),
('Dương Văn Việt', 'viet.dv@student.com', 'pass123', '0905343434', '2003-12-12', 'Nam', 'Phúc Thọ, Hà Nội', 4, 9),
('Chu Thị Xuân', 'xuan.ct@student.com', 'pass123', '0905565656', '2002-02-02', 'Nữ', 'Thạch Thất, Hà Nội', 5, 10);

-- 6. Thêm dữ liệu cho VIECLAM (20 bản ghi)
INSERT INTO VIECLAM (tenViecLam, moTaCongViec, yeuCauUngVien, mucLuong, soLuongTuyen, diaDiemLamViec, hanNopHoSo, trangThai, maNTD) VALUES
('Thực tập sinh Java Developer', 'Tham gia phát triển các dự án phần mềm của công ty bằng ngôn ngữ Java.', 'Sinh viên năm 3, 4 chuyên ngành CNTT, có kiến thức về Java Core, Spring Boot là lợi thế.', '3-5 triệu', 5, 'Cầu Giấy, Hà Nội', '2025-11-30 23:59:59', 'Đã duyệt', 1),
('Content Marketing Intern', 'Lên kế hoạch, viết và đăng tải nội dung trên các kênh social media của công ty.', 'Sinh viên chuyên ngành Marketing, Kinh tế. Sáng tạo, có khả năng viết tốt.', 'Thỏa thuận', 3, 'Quận 1, TPHCM', '2025-11-20 23:59:59', 'Đã duyệt', 2),
('Frontend Developer (ReactJS)', 'Phát triển giao diện người dùng cho các sản phẩm web.', 'Ít nhất 1 năm kinh nghiệm với ReactJS, Redux. Thành thạo HTML, CSS, JS.', '15-20 triệu', 2, 'Cầu Giấy, Hà Nội', '2025-12-15 23:59:59', 'Đã duyệt', 3),
('Data Analyst Intern', 'Thu thập, xử lý và phân tích dữ liệu để đưa ra các báo cáo kinh doanh.', 'Sinh viên năm cuối các ngành liên quan. Biết sử dụng SQL, Python (Pandas).', '4-6 triệu', 4, 'Quận 7, TPHCM', '2025-11-25 23:59:59', 'Đã duyệt', 4),
('Nhân viên kinh doanh', 'Tìm kiếm, tư vấn và chăm sóc khách hàng cho các sản phẩm của công ty.', 'Nhanh nhẹn, giao tiếp tốt. Ưu tiên sinh viên mới ra trường.', 'Lương cứng + hoa hồng', 10, 'Toàn quốc', '2025-12-31 23:59:59', 'Đã duyệt', 5),
('Tester (Manual/Automation)', 'Thực hiện kiểm thử phần mềm để đảm bảo chất lượng sản phẩm.', 'Hiểu biết về quy trình test, có kinh nghiệm là một lợi thế.', '8-12 triệu', 3, 'Tân Bình, TPHCM', '2025-12-10 23:59:59', 'Đã duyệt', 11),
('UI/UX Designer Intern', 'Thiết kế giao diện, trải nghiệm người dùng cho ứng dụng mobile và website.', 'Sử dụng thành thạo Figma, Sketch. Có tư duy thẩm mỹ tốt.', '5-7 triệu', 2, 'Quận 1, TPHCM', '2025-11-28 23:59:59', 'Đã duyệt', 7),
('Thực tập sinh Nhân sự', 'Hỗ trợ công tác tuyển dụng, đào tạo và các công việc hành chính nhân sự.', 'Sinh viên ngành Quản trị Nhân lực, Quản trị Kinh doanh.', '3 triệu', 2, 'Hà Đông, Hà Nội', '2025-12-05 23:59:59', 'Đã duyệt', 9),
('Backend Developer (NodeJS)', 'Xây dựng và phát triển các API cho hệ thống.', 'Có kinh nghiệm với NodeJS, ExpressJS. Biết về MongoDB, MySQL.', '18-25 triệu', 3, 'Quận 10, TPHCM', '2025-12-20 23:59:59', 'Đã duyệt', 10),
('Digital Marketing Executive', 'Lên kế hoạch và triển khai các chiến dịch quảng cáo trên Google, Facebook.', 'Có kinh nghiệm chạy ads, tối ưu hóa chiến dịch.', '10-15 triệu', 1, 'Tân Bình, TPHCM', '2025-12-01 23:59:59', 'Đã duyệt', 6),
('Lập trình viên Flutter', 'Phát triển ứng dụng di động đa nền tảng.', 'Sinh viên năm cuối hoặc mới ra trường, đã có sản phẩm demo.', 'Thỏa thuận', 4, 'Cầu Giấy, Hà Nội', '2025-11-15 23:59:59', 'Hết hạn', 1),
('Chuyên viên Phân tích nghiệp vụ (BA)', 'Làm việc với khách hàng để lấy yêu cầu, viết tài liệu và chuyển giao cho team dev.', 'Kỹ năng giao tiếp tốt, logic, có kiến thức về CNTT.', '12-18 triệu', 2, 'Quận 1, TPHCM', '2025-11-22 23:59:59', 'Đã duyệt', 12),
('Nhân viên Kế toán tổng hợp', 'Thực hiện các công việc kế toán theo quy định.', 'Tốt nghiệp chuyên ngành Kế toán, có ít nhất 6 tháng kinh nghiệm.', '9-12 triệu', 1, 'Quận 7, TPHCM', '2025-11-18 23:59:59', 'Đã duyệt', 19),
('Video Editor Intern', 'Dựng và chỉnh sửa video cho các kênh truyền thông.', 'Biết sử dụng Adobe Premiere, After Effects. Sáng tạo.', '4-5 triệu', 2, 'Quận 3, TPHCM', '2025-12-08 23:59:59', 'Chờ duyệt', 20),
('AI Engineer', 'Nghiên cứu và phát triển các mô hình trí tuệ nhân tạo.', 'Thạc sĩ hoặc kỹ sư chuyên ngành Khoa học Máy tính. Có kinh nghiệm với Pytorch/Tensorflow.', '> 1000 USD', 2, 'Hà Nội', '2025-12-25 23:59:59', 'Đã duyệt', 2),
('DevOps Engineer', 'Xây dựng và quản lý hệ thống CI/CD, hạ tầng cloud.', 'Có kinh nghiệm với Docker, Kubernetes, AWS/GCP.', '20-30 triệu', 3, 'Tân Bình, TPHCM', '2025-12-18 23:59:59', 'Đã duyệt', 13),
('Thực tập sinh An toàn thông tin', 'Theo dõi, giám sát và phân tích các vấn đề về an ninh mạng.', 'Sinh viên chuyên ngành An toàn thông tin.', 'Hỗ trợ', 5, 'Cầu Giấy, Hà Nội', '2025-12-12 23:59:59', 'Đã duyệt', 3),
('Project Manager', 'Quản lý, điều phối dự án phần mềm.', 'Có ít nhất 2 năm kinh nghiệm ở vị trí tương đương.', '25-40 triệu', 1, 'Tân Bình, TPHCM', '2025-12-01 23:59:59', 'Đã duyệt', 17),
('Game Developer (Unity)', 'Phát triển game 2D/3D trên nền tảng Unity.', 'Đam mê game, thành thạo C#, Unity.', '15-25 triệu', 4, 'Tân Bình, TPHCM', '2025-12-28 23:59:59', 'Đã duyệt', 15),
('Product Owner', 'Định hướng và quản lý vòng đời sản phẩm.', 'Có kinh nghiệm làm sản phẩm, am hiểu thị trường.', 'Thỏa thuận', 1, 'Quận 1, TPHCM', '2025-12-10 23:59:59', 'Đã duyệt', 16);

-- 7. Thêm dữ liệu cho UNGTUYEN (20 bản ghi)
INSERT INTO UNGTUYEN (maSV, maViecLam, trangThai) VALUES
(1, 1, 'Đã ứng tuyển'), (1, 3, 'NTD đã xem'), (2, 2, 'Phù hợp'), (3, 1, 'Đã ứng tuyển'),
(4, 4, 'Từ chối'), (5, 5, 'NTD đã xem'), (6, 17, 'Đã ứng tuyển'), (7, 5, 'Đã ứng tuyển'),
(8, 2, 'NTD đã xem'), (9, 9, 'Phù hợp'), (10, 7, 'Đã ứng tuyển'), (11, 1, 'Từ chối'),
(12, 6, 'NTD đã xem'), (13, 3, 'Đã ứng tuyển'), (14, 4, 'Đã ứng tuyển'), (15, 12, 'NTD đã xem'),
(16, 17, 'Phù hợp'), (17, 15, 'Đã ứng tuyển'), (18, 13, 'Từ chối'), (19, 9, 'Đã ứng tuyển'),
(20, 7, 'NTD đã xem'), (1, 10, 'Đã ứng tuyển');


-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-- PHẦN 3: MINH HỌA CẬP NHẬT VÀ XÓA DỮ LIỆU (UPDATE & DELETE)
-- >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

-- 1. MINH HỌA LỆNH UPDATE

-- Ví dụ 1: Cập nhật số điện thoại và địa chỉ cho sinh viên có mã '1'
SELECT * FROM SINHVIEN WHERE maSV = 1; -- Xem trước khi cập nhật
UPDATE SINHVIEN
SET soDienThoai = '0988889999', diaChi = 'Quận Cầu Giấy, Hà Nội'
WHERE maSV = 1;
SELECT * FROM SINHVIEN WHERE maSV = 1; -- Xem sau khi cập nhật

-- Ví dụ 2: Nhà tuyển dụng duyệt một hồ sơ ứng tuyển
-- Chuyển trạng thái của đơn ứng tuyển có mã '1' thành 'NTD đã xem'
SELECT * FROM UNGTUYEN WHERE maUngTuyen = 1;
UPDATE UNGTUYEN
SET trangThai = 'NTD đã xem'
WHERE maUngTuyen = 1;
SELECT * FROM UNGTUYEN WHERE maUngTuyen = 1;

-- Ví dụ 3: Đóng một tin tuyển dụng khi đã hết hạn
-- Thay đổi trạng thái của việc làm có mã '11' thành 'Hết hạn'
SELECT * FROM VIECLAM WHERE maViecLam = 11;
UPDATE VIECLAM
SET trangThai = 'Hết hạn'
WHERE maViecLam = 11;
SELECT * FROM VIECLAM WHERE maViecLam = 11;

-- 2. MINH HỌA LỆNH DELETE

-- Ví dụ 1: Sinh viên rút một đơn ứng tuyển (xóa một bản ghi trong bảng UNGTUYEN)
-- Xóa đơn ứng tuyển có mã '5'
SELECT * FROM UNGTUYEN WHERE maUngTuyen = 5;
DELETE FROM UNGTUYEN WHERE maUngTuyen = 5;
SELECT * FROM UNGTUYEN WHERE maUngTuyen = 5; -- Sẽ không còn kết quả

-- Ví dụ 2: Xóa một tin tuyển dụng không còn nhu cầu
-- Xóa tin tuyển dụng có mã '14' (Video Editor Intern)
-- LƯU Ý: Do có ràng buộc khóa ngoại ON DELETE CASCADE trong bảng UNGTUYEN,
-- khi xóa một việc làm, tất cả các đơn ứng tuyển liên quan đến việc làm đó cũng sẽ tự động bị xóa.
SELECT * FROM VIECLAM WHERE maViecLam = 14;
SELECT * FROM UNGTUYEN WHERE maViecLam = 14; -- Kiểm tra các đơn ứng tuyển liên quan (nếu có)
DELETE FROM VIECLAM WHERE maViecLam = 14;
SELECT * FROM VIECLAM WHERE maViecLam = 14; -- Sẽ không còn kết quả
SELECT * FROM UNGTUYEN WHERE maViecLam = 14; -- Cũng sẽ không còn kết quả

-- ===================================================================================
-- KẾT THÚC SCRIPT
-- ===================================================================================
