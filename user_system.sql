-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 19, 2026 at 01:07 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `user_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` text DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `email`, `address`, `age`, `phone`, `created_at`) VALUES
(1, 'ali_rezaei', '123456', 'ali.rezaei@gmail.com', 'Tehran, Tajrish', 28, '09121234567', '2026-06-19 11:06:49'),
(2, 'sara_ahmadi', '123456', 'sara.ahmadi@yahoo.com', 'Shiraz, Zand', 24, '09122345678', '2026-06-19 11:06:49'),
(3, 'mohammad_karimi', '123456', 'm.karimi@outlook.com', 'Mashhad, Ahmadabad', 35, '09123456789', '2026-06-19 11:06:49'),
(4, 'fatemeh_hosseini', '123456', 'f.hosseini@gmail.com', 'Isfahan, Chaharbagh', 30, '09124567890', '2026-06-19 11:06:49'),
(5, 'reza_abbasi', '123456', 'reza.abbasi@gmail.com', 'Tabriz, El-Goli', 42, '09125678901', '2026-06-19 11:06:49'),
(6, 'mina_saedi', '123456', 'mina.saedi@yahoo.com', 'Karaj, Shahrak', 26, '09126789012', '2026-06-19 11:06:49'),
(7, 'amir_mohammadi', '123456', 'amir.m@gmail.com', 'Ahvaz, Naderi', 31, '09127890123', '2026-06-19 11:06:49'),
(8, 'zahra_rezaei', '123456', 'zahra.r@outlook.com', 'Yazd, Safaiyeh', 29, '09128901234', '2026-06-19 11:06:49'),
(9, 'hossein_nouri', '123456', 'h.nouri@gmail.com', 'Rasht, Golsar', 33, '09129012345', '2026-06-19 11:06:49'),
(10, 'neda_mousavi', '123456', 'neda.m@yahoo.com', 'Kerman, Azadi', 27, '09120123456', '2026-06-19 11:06:49'),
(11, 'arash_safari', '123456', 'arash.s@gmail.com', 'Qom, Basij', 38, '09121122334', '2026-06-19 11:06:49'),
(12, 'parisa_ebadi', '123456', 'parisa.e@outlook.com', 'Sari, Farahabad', 25, '09122233445', '2026-06-19 11:06:49'),
(13, 'saeed_akbari', '123456', 'saeed.a@gmail.com', 'Bandar Abbas, Saheli', 40, '09123344556', '2026-06-19 11:06:49'),
(14, 'maryam_rad', '123456', 'm.rad@yahoo.com', 'Arak, Abbas Abad', 22, '09124455667', '2026-06-19 11:06:49'),
(15, 'babak_kamali', '123456', 'b.kamali@gmail.com', 'Kermanshah, Kasra', 45, '09125566778', '2026-06-19 11:06:49'),
(16, 'leila_tavakoli', '123456', 'leila.t@outlook.com', 'Hamadan, Buali', 32, '09126677889', '2026-06-19 11:06:49'),
(17, 'hamid_rostami', '123456', 'h.rostami@gmail.com', 'Zanjan, Imam', 36, '09127788990', '2026-06-19 11:06:49'),
(18, 'somayeh_azizi', '123456', 's.azizi@yahoo.com', 'Urmia, Kosar', 29, '09128899001', '2026-06-19 11:06:49'),
(19, 'vahid_nikoo', '123456', 'vahid.n@gmail.com', 'Sanandaj, Ferdowsi', 34, '09129900112', '2026-06-19 11:06:49'),
(20, 'mahsa_beigi', '123456', 'mahsa.b@outlook.com', 'Ilam, Taleghani', 23, '09120011223', '2026-06-19 11:06:49'),
(21, 'mehran_salehi', '123456', 'mehran.s@gmail.com', 'Tabriz, Meydan', 29, '09351112233', '2026-06-19 11:06:49'),
(22, 'sahar_moradi', '123456', 'sahar.m@yahoo.com', 'Tehran, Jordan', 31, '09352223344', '2026-06-19 11:06:49'),
(23, 'pedar_shirazi', '123456', 'pedar.s@gmail.com', 'Shiraz, Shiraz', 40, '09353334455', '2026-06-19 11:06:49'),
(24, 'gelin_tehrani', '123456', 'gelin.t@outlook.com', 'Tehran, Saadat Abad', 27, '09354445566', '2026-06-19 11:06:49'),
(25, 'sina_emami', '123456', 'sina.e@gmail.com', 'Isfahan, Jolfa', 33, '09355556677', '2026-06-19 11:06:49'),
(26, 'donya_fani', '123456', 'donya.f@yahoo.com', 'Mashhad, Vakilabad', 25, '09356667788', '2026-06-19 11:06:49'),
(27, 'oman_shafiei', '123456', 'oman.s@gmail.com', 'Ahvaz, Kianpars', 38, '09357778899', '2026-06-19 11:06:49'),
(28, 'raya_khani', '123456', 'raya.k@outlook.com', 'Tabriz, Daneshgah', 22, '09358889900', '2026-06-19 11:06:49'),
(29, 'kian_parvin', '123456', 'kian.p@gmail.com', 'Karaj, Metri 6', 35, '09359990011', '2026-06-19 11:06:49'),
(30, 'roya_mansouri', '123456', 'roya.m@yahoo.com', 'Shiraz, Afif Abad', 30, '09350001122', '2026-06-19 11:06:49'),
(31, 'omid_ghaderi', '123456', 'omid.g@gmail.com', 'Tehran, Punak', 44, '09361112233', '2026-06-19 11:06:49'),
(32, 'nazanin_faramarzi', '123456', 'n.far@outlook.com', 'Isfahan, Najafabad', 28, '09362223344', '2026-06-19 11:06:49'),
(33, 'milad_bagheri', '123456', 'milad.b@gmail.com', 'Rasht, Gilan', 32, '09363334455', '2026-06-19 11:06:49'),
(34, 'setareh_naji', '123456', 's.naji@yahoo.com', 'Tabriz, Maragheh', 26, '09364445566', '2026-06-19 11:06:49'),
(35, 'pouya_reza', '123456', 'pouya.r@gmail.com', 'Tehran, Ekbatan', 37, '09365556677', '2026-06-19 11:06:49'),
(36, 'taraneh_shariati', '123456', 't.shariati@outlook.com', 'Mashhad, Torghabeh', 29, '09366677889', '2026-06-19 11:06:49'),
(37, 'baran_afshar', '123456', 'baran.a@gmail.com', 'Shiraz, Shiraz', 24, '09367778890', '2026-06-19 11:06:49'),
(38, 'sina_golshani', '123456', 'sina.g@yahoo.com', 'Tehran, Vanak', 36, '09368889901', '2026-06-19 11:06:49'),
(39, 'niloufar_heidari', '123456', 'n.heidari@gmail.com', 'Isfahan, Ardestan', 31, '09369990012', '2026-06-19 11:06:49'),
(40, 'arman_darvish', '123456', 'arman.d@outlook.com', 'Tabriz, Jolfa', 41, '09360001123', '2026-06-19 11:06:49'),
(41, 'saman_pazok', '123456', 'saman.p@gmail.com', 'Karaj, Hashimieh', 28, '09371112234', '2026-06-19 11:06:49'),
(42, 'darya_salehi', '123456', 'darya.s@yahoo.com', 'Tehran, Niavaran', 25, '09372223345', '2026-06-19 11:06:49'),
(43, 'kaveh_ahmadi', '123456', 'kaveh.a@gmail.com', 'Mashhad, Razavi', 39, '09373334456', '2026-06-19 11:06:49'),
(44, 'ehsan_mardan', '123456', 'ehsan.m@outlook.com', 'Shiraz, Shiraz', 33, '09374445567', '2026-06-19 11:06:49'),
(45, 'mahtab_saidi', '123456', 'mahtab.s@gmail.com', 'Isfahan, Shahin', 27, '09375556678', '2026-06-19 11:06:49'),
(46, 'rezvan_motaleb', '123456', 'r.motaleb@yahoo.com', 'Tabriz, Tabriz', 30, '09376667789', '2026-06-19 11:06:49'),
(47, 'samira_hashemi', '123456', 'samira.h@gmail.com', 'Tehran, Saadat', 26, '09377788990', '2026-06-19 11:06:49'),
(48, 'farhad_shariati', '123456', 'f.shariati@outlook.com', 'Karaj, Karaj', 43, '09378889901', '2026-06-19 11:06:49'),
(49, 'monika_jafari', '123456', 'm.jafari@gmail.com', 'Shiraz, Shiraz', 29, '09379990012', '2026-06-19 11:06:49'),
(50, 'javad_khadem', '123456', 'javad.k@yahoo.com', 'Mashhad, Mashhad', 34, '09370001123', '2026-06-19 11:06:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
