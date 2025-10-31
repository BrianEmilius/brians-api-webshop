-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Vært: 127.0.0.1
-- Genereringstid: 31. 10 2025 kl. 12:09:11
-- Serverversion: 10.4.32-MariaDB
-- PHP-version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `webshop`
--

-- --------------------------------------------------------

--
-- Struktur-dump for tabellen `media`
--

CREATE TABLE `media` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `url` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Data dump for tabellen `media`
--

INSERT INTO `media` (`id`, `name`, `url`) VALUES
(1, 'Jørgen', 'https://www.zooplus.co.uk/magazine/wp-content/uploads/2021/01/striped-grey-kitten.webp'),
(2, 'Svend Erik', 'https://sw10261.sfstatic.io/upload_dir/shop/products/legler/animal-planet/MJ-387259/_thumbs/MJ-38725');

-- --------------------------------------------------------

--
-- Struktur-dump for tabellen `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(20) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(6,2) NOT NULL,
  `weight_in_grams` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Data dump for tabellen `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `weight_in_grams`) VALUES
(2, 'Titan Vandflaske 750', 'Letvægtsflaske i rustfrit stål med dobbeltvægget isolering.', 149.95, 320),
(3, 'Alpine Softshell Jak', 'Vindtæt og vandafvisende jakke med åndbart materiale.', 899.00, 780),
(4, 'TrailMix Energi Bar ', 'Energibar med nødder, honning og chokolade.', 129.00, 600),
(5, 'Aurora LED Lygte', 'Kraftig genopladelig LED-lygte med zoom og 5 lysindstillinger.', 299.00, 250),
(6, 'Summit Sovepose -5°C', 'Mumi-formet sovepose med syntetisk fyld til kolde nætter.', 1199.00, 2100),
(7, 'RidgeLine Rygsæk 45L', 'Slidstærk rygsæk med flere rum og polstrede skulderstropper.', 749.00, 1350),
(8, 'Carbon Trekking Stav', 'Justerbare letvægtsstave i kulfiber med ergonomiske håndtag.', 499.00, 460),
(9, 'Glacier Termokrus 50', 'Holder drikke varme i op til 6 timer – BPA-fri rustfri stål.', 179.00, 340),
(10, 'Horizon Powerbank 20', 'Hurtigopladende powerbank med USB-C og solcellepanel.', 329.00, 410),
(11, 'Ember Camping Komfur', 'Kompakt gasbrænder med piezotænder og foldbare ben.', 649.00, 980),
(12, 'Solace Liggeunderlag', 'Selvoppusteligt underlag med høj komfort og lav vægt.', 399.00, 820),
(13, 'TrailBlazer Pandelam', 'Vandtæt pandelampe med genopladeligt batteri og 4 lysniveauer.', 259.00, 180),
(14, 'AlpineTitan Bestiksæ', 'Tre-delt sæt i titanium – ske, gaffel og kniv.', 89.00, 90),
(15, 'Peak Performance Uld', 'Merinouldstrøje med høj isolering og fugtafledning.', 699.00, 420),
(16, 'Arctic Drikkesystem ', 'Hydreringsblære med isoleret slange og drypfri ventil.', 229.00, 270),
(17, 'Canyon Kogesæt (4 de', 'Letvægts kogesæt i anodiseret aluminium.', 349.00, 730),
(18, 'StormGuard Regnslag', 'Kompakt regnslag, der dækker både person og rygsæk.', 149.00, 240),
(19, 'Nova Campingstol', 'Sammenklappelig stol i aluminium med bæretaske.', 399.00, 1150),
(20, 'Aero Microfiber Hånd', 'Hurtigtørrende håndklæde i kompakt rejseformat.', 119.00, 180),
(21, 'Polar Kompas Pro', 'Præcist væskefyldt kompas med fluorescerende markeringer.', 179.00, 120);

-- --------------------------------------------------------

--
-- Struktur-dump for tabellen `product_media`
--

CREATE TABLE `product_media` (
  `product_id` int(11) NOT NULL,
  `media_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Data dump for tabellen `product_media`
--

INSERT INTO `product_media` (`product_id`, `media_id`) VALUES
(2, 1),
(2, 2);

--
-- Begrænsninger for dumpede tabeller
--

--
-- Indeks for tabel `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`);

--
-- Indeks for tabel `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indeks for tabel `product_media`
--
ALTER TABLE `product_media`
  ADD KEY `fk_product_id` (`product_id`),
  ADD KEY `fk_media_id` (`media_id`);

--
-- Brug ikke AUTO_INCREMENT for slettede tabeller
--

--
-- Tilføj AUTO_INCREMENT i tabel `media`
--
ALTER TABLE `media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Tilføj AUTO_INCREMENT i tabel `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Begrænsninger for dumpede tabeller
--

--
-- Begrænsninger for tabel `product_media`
--
ALTER TABLE `product_media`
  ADD CONSTRAINT `fk_media_id` FOREIGN KEY (`media_id`) REFERENCES `media` (`id`),
  ADD CONSTRAINT `fk_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
