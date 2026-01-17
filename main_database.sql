-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th1 17, 2026 lúc 02:00 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `main_database`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `ID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Status` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`ID`, `Name`, `Status`) VALUES
(1, 'Smartphone Android', 1),
(2, 'iPhone (iOS)', 1),
(3, 'Gaming Phone', 1),
(4, 'Camera Phone', 1),
(5, 'Pin trâu - Hiệu năng cao', 1),
(6, 'Điện thoại giá rẻ', 1),
(7, 'Điện thoại gập', 1),
(8, 'Flagship cao cấp', 1),
(9, 'Điện thoại selfie', 1),
(10, 'Điện thoại 5G', 1),
(11, 'Smartphone Android', 1),
(12, 'iPhone (iOS)', 1),
(13, 'Gaming Phone', 1),
(14, 'Camera Phone', 1),
(15, 'Pin trâu - Hiệu năng cao', 1),
(16, 'Điện thoại giá rẻ', 1),
(17, 'Điện thoại gập', 1),
(18, 'Flagship cao cấp', 1),
(19, 'Điện thoại selfie', 1),
(20, 'Điện thoại 5G', 1),
(21, 'hihi', 1),
(22, 'haha', 1),
(23, 'hiiii', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `comments`
--

CREATE TABLE `comments` (
  `ID` int(11) NOT NULL,
  `Content` text NOT NULL,
  `ID_User` int(11) NOT NULL,
  `ID_Product` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `contacts`
--

CREATE TABLE `contacts` (
  `ID` int(11) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(150) NOT NULL,
  `Phone` varchar(15) NOT NULL,
  `Content` text NOT NULL,
  `Status` tinyint(4) NOT NULL DEFAULT 1,
  `ID_User_Create` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `detail_orders`
--

CREATE TABLE `detail_orders` (
  `ID` int(11) NOT NULL,
  `Price` decimal(12,2) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `ID_Order` int(11) NOT NULL,
  `ID_Product` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `ID` int(11) NOT NULL,
  `Date` date NOT NULL,
  `Status` tinyint(4) NOT NULL,
  `ID_User` int(11) NOT NULL,
  `ID_User_Sale` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `ID` int(11) NOT NULL,
  `Name` varchar(200) DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `Price` decimal(12,2) DEFAULT NULL,
  `Sale` decimal(12,2) DEFAULT 0.00,
  `Image` text DEFAULT NULL,
  `Latest` tinyint(1) DEFAULT 0,
  `Tags` varchar(255) DEFAULT NULL,
  `Status` tinyint(4) DEFAULT 1,
  `ID_Cate` int(11) DEFAULT NULL,
  `ID_User` int(11) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`ID`, `Name`, `Description`, `Price`, `Sale`, `Image`, `Latest`, `Tags`, `Status`, `ID_Cate`, `ID_User`, `created_at`, `updated_at`) VALUES
(111, 'Smartphone 1', 'Điện thoại hiệu năng ổn định, màn hình sắc nét.', 8500000.00, 12.00, 'product-1.jpg', 1, 'smartphone,android,display', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(112, 'Smartphone 2', 'Thiết kế tinh tế, camera rõ nét.', 12700000.00, 25.00, 'product-2.jpg', 1, 'smartphone,camera,design', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(113, 'Smartphone 3', 'Pin dung lượng cao, hỗ trợ sạc nhanh.', 10200000.00, 18.00, 'product-3.jpg', 1, 'smartphone,battery,fastcharge', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(114, 'Smartphone 4', 'Cấu hình mạnh mẽ cho nhu cầu giải trí.', 15000000.00, 10.00, 'product-4.jpg', 1, 'smartphone,gaming,performance', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(115, 'Smartphone 5', 'Giá rẻ, hiệu năng vượt trội.', 6000000.00, 30.00, 'product-5.jpg', 1, 'smartphone,budget,value', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(116, 'Smartphone 6', 'Trang bị chip xử lý tiên tiến.', 17600000.00, 22.00, 'product-6.jpg', 1, 'smartphone,chipset,android', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(117, 'Smartphone 7', 'Thiết kế mỏng nhẹ, cầm nắm thoải mái.', 11200000.00, 15.00, 'product-1.jpg', 1, 'smartphone,thin,design', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(118, 'Smartphone 8', 'Camera kép cho trải nghiệm chuyên nghiệp.', 22000000.00, 28.00, 'product-2.jpg', 1, 'smartphone,camera,photo', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(119, 'Smartphone 9', 'Pin bền bỉ, thoải mái cả ngày dài.', 9500000.00, 20.00, 'product-3.jpg', 1, 'smartphone,battery,longlife', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(120, 'Smartphone 10', 'Âm thanh sống động, loa kép chất lượng.', 11800000.00, 17.00, 'product-4.jpg', 1, 'smartphone,sound,media', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(121, 'Smartphone 11', 'Công nghệ sạc nhanh, tiết kiệm thời gian.', 12800000.00, 13.00, 'product-5.jpg', 1, 'smartphone,fastcharge,battery', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(122, 'Smartphone 12', 'Chống nước, bụi bẩn đạt chuẩn IP68.', 25500000.00, 27.00, 'product-6.jpg', 1, 'smartphone,waterproof,durable', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(123, 'Smartphone 13', 'Tích hợp AI tối ưu camera và pin.', 16400000.00, 24.00, 'product-1.jpg', 1, 'smartphone,ai,android', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(124, 'Smartphone 14', 'Phiên bản mặt lưng kính sang trọng.', 20500000.00, 8.00, 'product-2.jpg', 1, 'smartphone,glass,design', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(125, 'Smartphone 15', 'Màn hình 120Hz cho trải nghiệm mượt mà.', 18300000.00, 26.00, 'product-3.jpg', 1, 'smartphone,display,120hz', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(126, 'Smartphone 16', 'Phù hợp cho game thủ chuyên nghiệp.', 24000000.00, 19.00, 'product-4.jpg', 1, 'smartphone,gaming,performance', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(127, 'Smartphone 17', 'Thiết kế gập độc đáo, công nghệ tiên phong.', 29500000.00, 30.00, 'product-5.jpg', 1, 'smartphone,foldable,innovation', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(128, 'Smartphone 18', 'Bảo mật vân tay dưới màn hình.', 17900000.00, 21.00, 'product-6.jpg', 1, 'smartphone,fingerprint,security', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(129, 'Smartphone 19', 'Camera siêu rộng, chụp ảnh toàn cảnh.', 13600000.00, 9.00, 'product-1.jpg', 1, 'smartphone,camera,wide', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(130, 'Smartphone 20', 'Pin 6000mAh, sạc ngược thiết bị khác.', 21000000.00, 16.00, 'product-2.jpg', 1, 'smartphone,battery,powerbank', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(131, 'Smartphone 21', 'Hiệu năng ổn định cho công việc.', 13300000.00, 14.00, 'product-3.jpg', 1, 'smartphone,work,productivity', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(132, 'Smartphone 22', 'Chụp đêm siêu sáng với camera AI.', 24000000.00, 19.00, 'product-4.jpg', 1, 'smartphone,nightmode,camera', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(133, 'Smartphone 23', 'Kết nối 5G siêu tốc.', 25600000.00, 29.00, 'product-5.jpg', 1, 'smartphone,5g,network', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(134, 'Smartphone 24', 'Màu sắc trẻ trung, năng động.', 12700000.00, 7.00, 'product-6.jpg', 1, 'smartphone,color,design', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(135, 'Smartphone 25', 'Phiên bản mini nhỏ gọn.', 8900000.00, 11.00, 'product-1.jpg', 1, 'smartphone,mini,compact', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(136, 'Smartphone 26', 'Selfie rõ nét với camera 32MP.', 17800000.00, 23.00, 'product-2.jpg', 1, 'smartphone,selfie,camera', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(137, 'Smartphone 27', 'Âm thanh Dolby Atmos sống động.', 21500000.00, 20.00, 'product-3.jpg', 1, 'smartphone,sound,entertainment', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(138, 'Smartphone 28', 'Tiết kiệm pin thông minh.', 10400000.00, 8.00, 'product-4.jpg', 1, 'smartphone,battery,ai', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(139, 'Smartphone 29', 'Cảm biến ánh sáng tự động.', 12500000.00, 17.00, 'product-5.jpg', 1, 'smartphone,display,sensor', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(140, 'Smartphone 30', 'Hệ điều hành mới nhất.', 19100000.00, 25.00, 'product-6.jpg', 1, 'smartphone,android,update', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(141, 'Smartphone 31', 'Lưu trữ lớn, thoải mái lưu ảnh.', 22000000.00, 18.00, 'product-1.jpg', 1, 'smartphone,storage,memory', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(142, 'Smartphone 32', 'Camera 108MP siêu chi tiết.', 28300000.00, 28.00, 'product-2.jpg', 1, 'smartphone,camera,hd', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(143, 'Smartphone 33', 'Trải nghiệm game mượt mà.', 17900000.00, 21.00, 'product-3.jpg', 1, 'smartphone,gaming,screen', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(144, 'Smartphone 34', 'Chip tiết kiệm năng lượng.', 14600000.00, 13.00, 'product-4.jpg', 1, 'smartphone,chipset,energy', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(145, 'Smartphone 35', 'Hỗ trợ NFC, thanh toán nhanh.', 19500000.00, 19.00, 'product-5.jpg', 1, 'smartphone,nfc,payment', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(146, 'Smartphone 36', 'Giao diện thân thiện dễ dùng.', 8800000.00, 6.00, 'product-6.jpg', 1, 'smartphone,ui,userfriendly', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(147, 'Smartphone 37', 'Bluetooth 5.3 ổn định.', 15600000.00, 14.00, 'product-1.jpg', 1, 'smartphone,bluetooth,connectivity', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(148, 'Smartphone 38', 'Hỗ trợ 2 SIM tiện lợi.', 12000000.00, 12.00, 'product-2.jpg', 1, 'smartphone,dualsim,connectivity', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(149, 'Smartphone 39', 'Thiết kế bo cong sang trọng.', 13800000.00, 9.00, 'product-3.jpg', 1, 'smartphone,design,style', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(150, 'Smartphone 40', 'Cảm biến hồng ngoại tiện ích.', 13400000.00, 11.00, 'product-4.jpg', 1, 'smartphone,infrared,tools', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(151, 'Smartphone 41', 'Kết nối Wi-Fi 6 siêu tốc.', 24300000.00, 24.00, 'product-5.jpg', 1, 'smartphone,wifi,network', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(152, 'Smartphone 42', 'Tối ưu năng lượng thông minh.', 10900000.00, 8.00, 'product-6.jpg', 1, 'smartphone,energy,ai', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(153, 'Smartphone 43', 'Hỗ trợ USB-C chuẩn mới.', 11800000.00, 13.00, 'product-1.jpg', 1, 'smartphone,usb,connectivity', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(154, 'Smartphone 44', 'Tích hợp trợ lý ảo thông minh.', 15400000.00, 17.00, 'product-2.jpg', 1, 'smartphone,assistant,ai', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(155, 'Smartphone 45', 'Phiên bản đặc biệt giới hạn.', 29900000.00, 27.00, 'product-3.jpg', 1, 'smartphone,limited,edition', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(156, 'Smartphone 46', 'Hiển thị HDR10+, hình ảnh sống động.', 21100000.00, 23.00, 'product-4.jpg', 1, 'smartphone,display,hdr', 1, 2, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(157, 'Smartphone 47', 'Cấu hình cực mạnh, RAM 12GB.', 27500000.00, 22.00, 'product-5.jpg', 1, 'smartphone,ram,performance', 1, 3, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(158, 'Smartphone 48', 'Thiết kế tối giản, tinh tế.', 9600000.00, 10.00, 'product-6.jpg', 1, 'smartphone,design,minimal', 1, 4, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(159, 'Smartphone 49', 'Hiển thị siêu sáng ngoài trời.', 16200000.00, 15.00, 'product-1.jpg', 1, 'smartphone,brightness,display', 1, 5, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(160, 'Smartphone 50', 'Âm thanh Hi-Res cho trải nghiệm cao cấp.', 23200000.00, 18.00, 'product-2.jpg', 1, 'smartphone,sound,highres', 1, 1, 1, '2025-10-01 11:04:10.000000', '2025-10-01 11:04:10.000000'),
(161, '1', '<p>1</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(97px, 173px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761553860_Screenshot 2024-03-17 142130.png', 1, '1', 1, 3, 1, '2025-10-27 08:31:00.000000', '2025-10-27 08:31:00.000000'),
(162, 'dang1', '<p>1</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(96px, 199px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761553946_Screenshot 2024-03-17 143021.png', 1, '1', 1, 1, 1, '2025-10-27 08:32:26.000000', '2025-10-27 08:32:26.000000'),
(163, 'haidangene', '<p>1234</p>\n\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(540px, 148px);\" title=\"\">&nbsp;</div>', 123.00, 123.00, '1761554830_Screenshot 2024-03-07 173304 - Copy.png', 1, '1', 1, 21, 1, '2025-10-27 08:47:10.000000', '2025-10-27 08:47:10.000000'),
(164, 'Hải Đăng', '<p>1</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(70px, 195px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761556057_Screenshot 2024-03-17 142130.png|1761556057_Screenshot 2024-03-17 143021.png', 1, '1', 1, 1, 1, '2025-10-27 09:07:37.000000', '2025-10-27 09:07:37.000000'),
(165, 'hi11', '<p>11</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(108px, 193px);\" title=\"\">&nbsp;</div>', 11.00, 11.00, '1761722673_Screenshot 2024-03-07 173304 - Copy.png', 1, '1', 1, 1, 1, '2025-10-29 07:24:33.000000', '2025-10-29 07:24:33.000000'),
(166, 'moi', '<p>moi</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(98px, 198px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761723211_images.jpeg', 1, '1', 0, 1, 1, '2025-10-29 07:33:31.000000', '2025-10-29 07:33:31.000000'),
(167, 'hahhaah', '<p>1</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(115px, 190px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761723811_images.jpeg', 1, '1', 1, 1, 1, '2025-10-29 07:43:31.000000', '2025-10-29 07:43:31.000000'),
(168, 'dang111', '<p>1</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(131px, 197px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761725664_UseCaseDiagram_TongQuat.jpg', 0, '1', 0, 1, 1, '2025-10-29 08:14:24.000000', '2025-10-29 08:14:24.000000'),
(169, 'Hải Đăng111', '<p>111</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(298px, 197px);\" title=\"\">&nbsp;</div>', 111.00, 1.00, '1761726541_Screenshot 2025-05-08 204646.png', 0, '1', 0, 1, 1, '2025-10-29 08:29:01.000000', '2025-10-29 08:29:01.000000'),
(170, 'dang111111', '<p>1</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(138px, 187px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761728602_Screenshot 2025-05-09 102145.png', 1, '1', 1, 1, 1, '2025-10-29 09:03:22.000000', '2025-10-29 09:03:22.000000'),
(171, '1123', '<p>123</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(71px, 196px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761728675_Screenshot 2025-05-29 201601.png', 1, '1', 1, 1, 1, '2025-10-29 09:04:35.000000', '2025-10-29 09:04:35.000000'),
(172, '12232', '<p>123</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(106px, 186px);\" title=\"\">&nbsp;</div>', 123.00, 23.00, '1761728703_Screenshot 2025-05-09 161544.png', 1, '1', 1, 1, 1, '2025-10-29 09:05:03.000000', '2025-10-29 09:05:03.000000'),
(173, '113323', '<p>11</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(208px, 178px);\" title=\"\">&nbsp;</div>', 11.00, 1.00, '1761728741_Screenshot 2025-06-05 221050.png', 1, '1', 1, 1, 1, '2025-10-29 09:05:41.000000', '2025-10-29 09:05:41.000000'),
(174, '122111', '<p>1</p>\r\n\r\n<div class=\"bootstrapiso notranslate\" data-original-title=\"\" id=\"mttContainer\" style=\"transform: translate(131px, 100px);\" title=\"\">&nbsp;</div>', 1.00, 1.00, '1761728986_Screenshot 2024-03-07 173304.png', 1, '1', 1, 1, 1, '2025-10-29 09:09:46.000000', '2025-10-29 09:09:46.000000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `profiles`
--

CREATE TABLE `profiles` (
  `ID` int(11) NOT NULL,
  `Name` varchar(150) NOT NULL,
  `Birthday` date NOT NULL,
  `Address` varchar(255) NOT NULL,
  `ID_User` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('AJf7VOZPwcaVMWQQgB7fgfqJ0q5VmHwQXKdp95Kd', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidFJaOHd3N0E2VVBKUVRYclQ0M0pEYkZ1U01Jc1phWG9YZmFBbVFlbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbmQvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768654155),
('EMetRcrLX8LvzA5RGo8lqIfpW1O42p1jCZEkw81x', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDB6Y1NpZDdpZ0F6NFI0N1hUcDRwRktjYTBSR1REMWNIQ1dBdXBxayI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbmQvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1761793205),
('rl483moYbE95jMPJ8uuYf5XYfil0ykDRVHdxCi3N', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHZJSjNEWXFnNjlYa2ZXVkdUd3J6dDc1UGwwbkZsblVuSVR0cHFzaSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbjEvZm9ybXMvcHJvZHVjdCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1761786149),
('VaCqoA7hjXF5tzqBSC0Zr3zp4l4VQD6oTyNqwxUy', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaUd2V29TM0hHMkM4dnZrcmthVDdVSUh2YmdSU0hmWHJ6R01tQjA0TCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768574432),
('VegFgYF3tqHD4fGhA969otuMnjxdXjFlbpVupW3I', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTJzaUlUMWxic1ZNRGI1NGRSREI2N3oxUkVCRU5GcEpGY25NdGd4MSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDI6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbjEvZm9ybXMvcHJvZHVjdCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1761728986);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `ID` int(11) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `Email` varchar(150) NOT NULL,
  `Phone` varchar(15) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Role` tinyint(4) NOT NULL DEFAULT 0,
  `Status` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`ID`, `Username`, `Email`, `Phone`, `Password`, `Role`, `Status`) VALUES
(1, 'nguyenvana', 'nguyenvana@example.com', '0912345678', '123456', 0, 1),
(2, 'tranthib', 'tranthib@example.com', '0987654321', 'abcdef', 0, 1),
(3, 'admin', 'admin@example.com', '0909090909', 'admin123', 1, 1),
(4, 'manager1', 'manager1@example.com', '0911222333', 'managerpass', 2, 1),
(5, 'lequangc', 'lequangc@example.com', '0977888999', 'quang@2025', 0, 2),
(6, 'hoangminh', 'hoangminh@example.com', '0933444555', 'minh#pass', 0, 1),
(7, 'phamtuan', 'phamtuan@example.com', '0901122334', 'tuan@pass', 2, 1),
(8, 'doanthu', 'doanthu@example.com', '0988111222', 'thu1234', 0, 0),
(9, 'vuongson', 'vuongson@example.com', '0909988776', 'son999', 1, 1),
(10, 'phamhoa', 'phamhoa@example.com', '0944556677', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 0, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `websettings`
--

CREATE TABLE `websettings` (
  `ID` int(11) NOT NULL,
  `LogoWeb` varchar(255) NOT NULL,
  `NameWeb` varchar(150) NOT NULL,
  `Description` text NOT NULL,
  `Facebook` varchar(255) DEFAULT NULL,
  `Youtube` varchar(255) DEFAULT NULL,
  `LinkedIn` varchar(255) DEFAULT NULL,
  `Address` varchar(255) NOT NULL,
  `Map` text DEFAULT NULL,
  `Status` tinyint(4) NOT NULL DEFAULT 1,
  `ID_User_Create` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_comments_user` (`ID_User`),
  ADD KEY `fk_comments_product` (`ID_Product`);

--
-- Chỉ mục cho bảng `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_contacts_user_create` (`ID_User_Create`);

--
-- Chỉ mục cho bảng `detail_orders`
--
ALTER TABLE `detail_orders`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_detailorders_order` (`ID_Order`),
  ADD KEY `fk_detailorders_product` (`ID_Product`);

--
-- Chỉ mục cho bảng `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_orders_user` (`ID_User`),
  ADD KEY `fk_orders_user_sale` (`ID_User_Sale`);

--
-- Chỉ mục cho bảng `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_products_category` (`ID_Cate`),
  ADD KEY `fk_products_user` (`ID_User`);

--
-- Chỉ mục cho bảng `profiles`
--
ALTER TABLE `profiles`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_profiles_user` (`ID_User`);

--
-- Chỉ mục cho bảng `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`ID`);

--
-- Chỉ mục cho bảng `websettings`
--
ALTER TABLE `websettings`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_websettings_user_create` (`ID_User_Create`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT cho bảng `comments`
--
ALTER TABLE `comments`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `contacts`
--
ALTER TABLE `contacts`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `detail_orders`
--
ALTER TABLE `detail_orders`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=175;

--
-- AUTO_INCREMENT cho bảng `profiles`
--
ALTER TABLE `profiles`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `websettings`
--
ALTER TABLE `websettings`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `fk_comments_product` FOREIGN KEY (`ID_Product`) REFERENCES `products` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_comments_user` FOREIGN KEY (`ID_User`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `contacts`
--
ALTER TABLE `contacts`
  ADD CONSTRAINT `fk_contacts_user_create` FOREIGN KEY (`ID_User_Create`) REFERENCES `users` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `detail_orders`
--
ALTER TABLE `detail_orders`
  ADD CONSTRAINT `fk_detailorders_order` FOREIGN KEY (`ID_Order`) REFERENCES `orders` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detailorders_product` FOREIGN KEY (`ID_Product`) REFERENCES `products` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`ID_User`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_orders_user_sale` FOREIGN KEY (`ID_User_Sale`) REFERENCES `users` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`ID_Cate`) REFERENCES `categories` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_products_user` FOREIGN KEY (`ID_User`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `profiles`
--
ALTER TABLE `profiles`
  ADD CONSTRAINT `fk_profiles_user` FOREIGN KEY (`ID_User`) REFERENCES `users` (`ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `websettings`
--
ALTER TABLE `websettings`
  ADD CONSTRAINT `fk_websettings_user_create` FOREIGN KEY (`ID_User_Create`) REFERENCES `users` (`ID`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
