/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 8.0.43 : Database - dbthethao
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`dbthethao` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `dbthethao`;

/*Table structure for table `tblchitietdonhang` */

DROP TABLE IF EXISTS `tblchitietdonhang`;

CREATE TABLE `tblchitietdonhang` (
  `MaChiTiet` int NOT NULL AUTO_INCREMENT,
  `MaDonHang` int NOT NULL,
  `MaSanPham` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `TenSanPham` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `GiaBan` double NOT NULL COMMENT 'Giá tại thời điểm đặt hàng',
  `SoLuong` int NOT NULL,
  `ThanhTien` double NOT NULL,
  PRIMARY KEY (`MaChiTiet`),
  KEY `fk_order_detail` (`MaDonHang`),
  KEY `fk_product_detail` (`MaSanPham`),
  CONSTRAINT `fk_order_detail` FOREIGN KEY (`MaDonHang`) REFERENCES `tbldonhang` (`MaDonHang`),
  CONSTRAINT `fk_product_detail` FOREIGN KEY (`MaSanPham`) REFERENCES `tblsanpham` (`maSP`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Data for the table `tblchitietdonhang` */

insert  into `tblchitietdonhang`(`MaChiTiet`,`MaDonHang`,`MaSanPham`,`TenSanPham`,`GiaBan`,`SoLuong`,`ThanhTien`) values 
(6,5,'DG001','Dây giày ',200000,1,200000),
(7,5,'GB001','Găng bắt bóng',200000,1,200000);

/*Table structure for table `tbldonhang` */

DROP TABLE IF EXISTS `tbldonhang`;

CREATE TABLE `tbldonhang` (
  `MaDonHang` int NOT NULL AUTO_INCREMENT,
  `MaNguoiDung` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Liên kết với email trong tbluser',
  `NgayDatHang` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `TongTien` double NOT NULL,
  `TrangThai` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING' COMMENT 'PENDING, CONFIRMED, SHIPPED, COMPLETED, CANCELLED',
  `TenNguoiNhan` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `SDTNguoiNhan` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `DiaChiGiaoHang` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `PhuongThucTT` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'COD hoặc BANK',
  `GhiChu` varchar(500) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  PRIMARY KEY (`MaDonHang`),
  KEY `fk_user_order` (`MaNguoiDung`),
  CONSTRAINT `fk_user_order` FOREIGN KEY (`MaNguoiDung`) REFERENCES `tbluser` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Data for the table `tbldonhang` */

insert  into `tbldonhang`(`MaDonHang`,`MaNguoiDung`,`NgayDatHang`,`TongTien`,`TrangThai`,`TenNguoiNhan`,`SDTNguoiNhan`,`DiaChiGiaoHang`,`PhuongThucTT`,`GhiChu`) values 
(1,'chuvantai@gmail.com','2025-11-03 09:56:01',999999,'COMPLETED','Chu Văn Tài','0912345678','Số 10 Nguyễn Trãi, Hà Nội','COD','Giao trước 5h chiều'),
(2,'chuvantai@gmail.com','2025-11-03 09:56:01',5000000,'CONFIRMED','Nguyễn Thị A','0987654321','22/5 Láng Hạ, Đống Đa, Hà Nội','BANK',NULL),
(3,'chuvantai2005@gmail.com','2025-11-03 09:56:01',45354350,'PENDING','Trần Văn B','0334455667','123 Lê Duẩn, TP.HCM','COD','Liên hệ trước khi giao'),
(4,'chuvantai2005@gmail.com','2025-11-03 09:56:01',4543540,'SHIPPED','Nguyễn Văn C','0900112233','Khu công nghệ cao, Đà Nẵng','BANK',NULL),
(5,'admin@gmail.com','2025-11-04 22:04:52',430000,'PENDING','Lê Mạnh Quân','0123456789','KTX b4','COD','');

/*Table structure for table `tblsanpham` */

DROP TABLE IF EXISTS `tblsanpham`;

CREATE TABLE `tblsanpham` (
  `maSP` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tenSP` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `soluong` int NOT NULL,
  `gia` double NOT NULL,
  `chitiet` varchar(10000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `anh` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`maSP`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Data for the table `tblsanpham` */

insert  into `tblsanpham`(`maSP`,`tenSP`,`soluong`,`gia`,`chitiet`,`anh`) values 
('DG001','Dây giày ',100,200000,'Dây giày thay thế','img/p11.jpg'),
('GB001','Găng bắt bóng',10,200000,'Găng bắt bóng','img/p12.jpg'),
('GB002','Găng bắt bóng 2',15,300000,'Găng bắt bóng 2 giá đắt hơn','img/p30.jpg'),
('GC001','Giaỳ chạy bộ',20,500000,'Giaỳ chạy bộ siêu nhẹ','img/giaychay.jpg'),
('GC002','Giaỳ nike',10,850000,'Giaỳ nike chính hãng','img/giaynike.jpg'),
('KB001','Kính bơi',101,80000,'Kính bơi siêu bền','img/p29.jpg'),
('QA001','Quần áo bóng đá',100,100000,'Quần áo bóng đá hình cờ đỏ sao vàng','img/aovn.jpg'),
('QA002','Aó bóng đá màu hồng',10,200000,'Aó bóng đá màu hồng ','img/aolotso.jpg'),
('QA003','Quần áo chạy bộ',100,350000,'Quần áo chạy bộ siêu thoáng','img/chaybo.jpg'),
('QA004','Aó chạy bộ',20,100000,'Aó chạy bộ chống uv','img/p15.jpg'),
('QA005','Quần đùi thể thao',100,100000,'','img/p16.jpg'),
('QB001','Bóng đá',15,99000,'Bóng đá da','img/quabong.jpg'),
('TY001','Thảm yoga',50,200000,'Thảm yoga chống thấm mồ hôi','img/YOGA.jpg'),
('VCL001','Vợt cầu lông',50,150000,'Vợt cầu lông cacbon','img/caulong.jpg'),
('VCL002','Combo 4 vợt cầu lông',5,1199999.99,'Combo 4 vợt cầu lông chính hãng','img/votcaulong.jpg');

/*Table structure for table `tbluser` */

DROP TABLE IF EXISTS `tbluser`;

CREATE TABLE `tbluser` (
  `email` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fullname` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Data for the table `tbluser` */

insert  into `tbluser`(`email`,`fullname`,`password`,`role`) values 
('admin@gmail.com','Quản Trị Viên','12345677',1),
('chuvantai@gmail.com','Chu Văn Tài','1234567',0),
('chuvantai2005@gmail.com','Chu Văn Tài','Chuvantai26082005@#',0);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
