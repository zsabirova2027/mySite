-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Май 31 2026 г., 11:07
-- Версия сервера: 10.4.32-MariaDB
-- Версия PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `biology`
--

-- --------------------------------------------------------

--
-- Структура таблицы `terms`
--

CREATE TABLE `terms` (
  `ID` int(11) NOT NULL,
  `termName` varchar(255) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `terms`
--

INSERT INTO `terms` (`ID`, `termName`, `description`) VALUES
(1, 'Cell Membrane', 'A protective layer around the cell, like a security gate controlling what enters and exits.'),
(2, 'Nucleus', 'The control center of the cell, housing DNA and managing cell activities.'),
(3, 'Mitochondria', 'The “powerhouse” of the cell, generating energy through cellular respiration.'),
(4, 'Ribosome', 'Tiny structures producing proteins, often called the cell’s factories.'),
(5, 'Endoplasmic Reticulum', 'A network for transporting proteins and lipids; think of it as the cell’s highway system.'),
(6, 'Golgi Apparatus', 'Modifies, packages, and ships proteins like a post office.'),
(7, 'Lysosome', 'The cell’s recycling center, breaking down waste and damaged organelles.'),
(8, 'Cytoplasm', 'Gel-like fluid filling the cell, supporting organelles.'),
(9, 'Chloroplast', 'Found in plant cells; converts sunlight into energy via photosynthesis.'),
(10, 'Centriole', 'Helps organize cell division.'),
(11, 'Neuron', 'Nerve cells that transmit electrical signals throughout the body.\r\n'),
(12, 'Synapse', 'Junction between neurons where signals are transmitted.'),
(13, 'Hypothalamus', 'Brain region controlling hormones, hunger, and temperature.'),
(14, 'Pancreas', 'Organ that produces insulin and digestive enzymes.'),
(15, 'Glomerulus', 'Tiny blood-filtering unit in the kidneys.'),
(16, 'Myocardium', 'Heart muscle responsible for pumping blood.'),
(17, 'Dermis', 'Middle layer of skin containing nerves and blood vessels.'),
(18, 'Tendon', 'Connective tissue attaching muscles to bones.'),
(19, 'Ligament', 'Connective tissue that links bones together.'),
(20, 'Alveoli', 'Tiny air sacs in the lungs where oxygen and carbon dioxide exchange occurs.'),
(21, 'terminology', 'set of special words, expressions, or terms used within a particular subject, profession, or field of study. It provides a standardised language that allows people in that area to communicate concepts accurately and efficiently.'),
(22, 'Adaptation', 'Characteristic that improves an organism’s chance of survival.');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `terms`
--
ALTER TABLE `terms`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `terms`
--
ALTER TABLE `terms`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
