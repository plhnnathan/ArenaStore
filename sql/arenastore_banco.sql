-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 24/11/2025 às 00:03
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `arenastore`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `parent_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categorias`
--

INSERT INTO `categorias` (`id`, `nome`, `slug`, `parent_id`) VALUES
(1, 'Campeonatos', 'campeonatos', NULL),
(2, 'Brasileirão', 'brasileirao', 1),
(3, 'Minas Gerais', 'mg', 2),
(4, 'Atlético Mineiro', 'galo', 3),
(5, 'Cruzeiro', 'cruzeiro', 3),
(6, 'Rio de Janeiro', 'rj', 2),
(7, 'Botafogo', 'botafogo', 6),
(8, 'Flamengo', 'flamengo', 6),
(9, 'Fluminense', 'fluminense', 6),
(10, 'Vasco da Gama', 'vasco', 6),
(11, 'São Paulo', 'sp', 2),
(12, 'Corinthians', 'corinthians', 11),
(13, 'Palmeiras', 'palmerias', 11),
(14, 'São Paulo FC', 'sao paulo', 11),
(15, 'Santos', 'santos', 11),
(16, 'Nordeste', 'nordeste', 2),
(17, 'Bahia', 'bahia', 16),
(18, 'Ceará', 'ceara', 16),
(19, 'E.C. Vitória', 'vitoria', 16),
(20, 'Fortaleza', 'fortaleza', 16),
(21, 'Sport Recife', 'sport', 16),
(22, 'Sul', 'sul', 2),
(23, 'Grêmio', 'gremio', 22),
(24, 'Internacional', 'internacional', 22),
(25, 'Internacionais', 'internacionais', 1),
(26, 'Bundesliga', 'bundesliga', 25),
(27, 'Bayern de Munique', 'bayern', 26),
(28, 'Borussia Dortmund', 'borussia', 26),
(29, 'La Liga', 'la liga', 25),
(30, 'Atlético de Madrid', 'atletico de madrid', 29),
(31, 'Barcelona', 'barcelona', 29),
(32, 'Real Madrid', 'real', 29),
(33, 'Série A', 'serie a', 25),
(34, 'Inter de Milão', 'inter', 33),
(35, 'Juventus', 'juventus', 33),
(36, 'Milan', 'milan', 33),
(37, 'Napoli', 'napoli', 33),
(38, 'Ligue 1', 'ligue 1', 25),
(39, 'Olympique de Marseille', 'marseille', 38),
(40, 'Paris Saint-Germain', 'psg', 38),
(41, 'Premier League', 'premier league', 25),
(42, 'Arsenal', 'arsenal', 41),
(43, 'Chelsea', 'chelsea', 41),
(44, 'Manchester City', 'city', 41),
(45, 'Manchester United', 'united', 41),
(46, 'Liverpool', 'liverpool', 41),
(47, 'Tottenham', 'tottenham', 41),
(48, 'Outras Ligas', 'outras ligas', 1),
(49, 'Seleções', 'selecoes', NULL),
(50, 'África', 'africa', 49),
(51, 'Egito', 'egito', 50),
(52, 'Marrocos', 'marrocos', 50),
(53, 'Nigéria', 'nigeria', 50),
(54, 'América', 'america', 49),
(55, 'Argentina', 'argentina', 54),
(56, 'Brasil', 'brasil', 54),
(57, 'Uruguai', 'uruguai', 54),
(58, 'Ásia', 'asia', 49),
(59, 'Coreia do Sul', 'coreia', 58),
(60, 'Japão', 'japao', 58),
(61, 'Europa', 'europa', 49),
(62, 'Alemanha', 'alemanha', 61),
(63, 'Espanha', 'espanha', 61),
(64, 'França', 'franca', 61),
(65, 'Holanda', 'holanda', 61),
(66, 'Inglaterra', 'inglaterra', 61),
(67, 'Itália', 'italia', 61),
(68, 'Masculina', 'masculina', NULL),
(69, 'Feminina', 'feminina', NULL),
(70, 'Retrô', 'retro', NULL),
(71, 'Agasalhos', 'agasalhos', NULL),
(72, 'Infantil', 'infantil', NULL),
(73, 'Mais vendidas', 'mais vendidas', NULL),
(74, 'Diferenciadas', 'diferenciadas', NULL),
(75, '25-26', '25-26', NULL),
(76, '24-25', '24-25', NULL),
(77, '23-24', '23-24', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `estoque`
--

CREATE TABLE `estoque` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `tamanho` varchar(10) NOT NULL,
  `quantidade` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `estoque`
--

INSERT INTO `estoque` (`id`, `produto_id`, `tamanho`, `quantidade`) VALUES
(1, 1, 'PP', 100),
(2, 1, 'P', 100),
(3, 1, 'M', 100),
(4, 1, 'G', 100),
(5, 1, 'GG', 100),
(6, 1, 'GGG', 100),
(7, 2, 'PP', 100),
(8, 2, 'P', 100),
(9, 2, 'M', 100),
(10, 2, 'G', 100),
(11, 2, 'GG', 100),
(12, 2, 'GGG', 100),
(13, 3, 'PP', 100),
(14, 3, 'P', 100),
(15, 3, 'M', 100),
(16, 3, 'G', 100),
(17, 3, 'GG', 100),
(18, 3, 'GGG', 100),
(19, 4, 'PP', 100),
(20, 4, 'P', 100),
(21, 4, 'M', 100),
(22, 4, 'G', 100),
(23, 4, 'GG', 100),
(24, 4, 'GGG', 100),
(25, 5, 'PP', 100),
(26, 5, 'P', 100),
(27, 5, 'M', 100),
(28, 5, 'G', 100),
(29, 5, 'GG', 100),
(30, 5, 'GGG', 100),
(31, 6, 'PP', 100),
(32, 6, 'P', 100),
(33, 6, 'M', 100),
(34, 6, 'G', 100),
(35, 6, 'GG', 100),
(36, 6, 'GGG', 100),
(37, 7, 'PP', 100),
(38, 7, 'P', 100),
(39, 7, 'M', 100),
(40, 7, 'G', 100),
(41, 7, 'GG', 100),
(42, 7, 'GGG', 100),
(43, 8, 'PP', 100),
(44, 8, 'P', 100),
(45, 8, 'M', 100),
(46, 8, 'G', 100),
(47, 8, 'GG', 100),
(48, 8, 'GGG', 100),
(49, 9, 'PP', 100),
(50, 9, 'P', 100),
(51, 9, 'M', 100),
(52, 9, 'G', 100),
(53, 9, 'GG', 100),
(54, 9, 'GGG', 100),
(55, 10, 'PP', 100),
(56, 10, 'P', 100),
(57, 10, 'M', 100),
(58, 10, 'G', 100),
(59, 10, 'GG', 100),
(60, 10, 'GGG', 100),
(61, 11, 'PP', 100),
(62, 11, 'P', 100),
(63, 11, 'M', 100),
(64, 11, 'G', 100),
(65, 11, 'GG', 100),
(66, 11, 'GGG', 100),
(67, 12, 'PP', 100),
(68, 12, 'P', 100),
(69, 12, 'M', 100),
(70, 12, 'G', 100),
(71, 12, 'GG', 100),
(72, 12, 'GGG', 100),
(73, 13, 'PP', 100),
(74, 13, 'P', 100),
(75, 13, 'M', 100),
(76, 13, 'G', 100),
(77, 13, 'GG', 100),
(78, 13, 'GGG', 100),
(79, 14, 'PP', 100),
(80, 14, 'P', 100),
(81, 14, 'M', 100),
(82, 14, 'G', 100),
(83, 14, 'GG', 100),
(84, 14, 'GGG', 100),
(85, 15, 'PP', 100),
(86, 15, 'P', 100),
(87, 15, 'M', 100),
(88, 15, 'G', 100),
(89, 15, 'GG', 100),
(90, 15, 'GGG', 100),
(91, 16, 'PP', 100),
(92, 16, 'P', 100),
(93, 16, 'M', 100),
(94, 16, 'G', 100),
(95, 16, 'GG', 100),
(96, 16, 'GGG', 100),
(97, 17, 'PP', 100),
(98, 17, 'P', 100),
(99, 17, 'M', 100),
(100, 17, 'G', 100),
(101, 17, 'GG', 100),
(102, 17, 'GGG', 100),
(103, 18, 'PP', 100),
(104, 18, 'P', 100),
(105, 18, 'M', 100),
(106, 18, 'G', 100),
(107, 18, 'GG', 100),
(108, 18, 'GGG', 100),
(109, 19, 'PP', 100),
(110, 19, 'P', 100),
(111, 19, 'M', 100),
(112, 19, 'G', 100),
(113, 19, 'GG', 100),
(114, 19, 'GGG', 100),
(115, 20, 'PP', 100),
(116, 20, 'P', 100),
(117, 20, 'M', 100),
(118, 20, 'G', 100),
(119, 20, 'GG', 100),
(120, 20, 'GGG', 100),
(121, 21, 'PP', 100),
(122, 21, 'P', 100),
(123, 21, 'M', 100),
(124, 21, 'G', 100),
(125, 21, 'GG', 100),
(126, 21, 'GGG', 100),
(127, 22, 'PP', 100),
(128, 22, 'P', 100),
(129, 22, 'M', 100),
(130, 22, 'G', 100),
(131, 22, 'GG', 100),
(132, 22, 'GGG', 100),
(133, 23, 'PP', 100),
(134, 23, 'P', 100),
(135, 23, 'M', 100),
(136, 23, 'G', 100),
(137, 23, 'GG', 100),
(138, 23, 'GGG', 100),
(139, 24, 'PP', 100),
(140, 24, 'P', 100),
(141, 24, 'M', 100),
(142, 24, 'G', 100),
(143, 24, 'GG', 100),
(144, 24, 'GGG', 100),
(145, 25, 'PP', 100),
(146, 25, 'P', 100),
(147, 25, 'M', 100),
(148, 25, 'G', 100),
(149, 25, 'GG', 100),
(150, 25, 'GGG', 100),
(151, 26, 'PP', 100),
(152, 26, 'P', 100),
(153, 26, 'M', 100),
(154, 26, 'G', 100),
(155, 26, 'GG', 100),
(156, 26, 'GGG', 100),
(163, 27, 'PP', 100),
(164, 27, 'P', 100),
(165, 27, 'M', 100),
(166, 27, 'G', 100),
(167, 27, 'GG', 100),
(168, 27, 'GGG', 100),
(169, 28, 'PP', 100),
(170, 28, 'P', 100),
(171, 28, 'M', 100),
(172, 28, 'G', 100),
(173, 28, 'GG', 100),
(174, 28, 'GGG', 100),
(175, 29, 'PP', 100),
(176, 29, 'P', 100),
(177, 29, 'M', 100),
(178, 29, 'G', 100),
(179, 29, 'GG', 100),
(180, 29, 'GGG', 100),
(181, 30, 'PP', 100),
(182, 30, 'P', 100),
(183, 30, 'M', 100),
(184, 30, 'G', 100),
(185, 30, 'GG', 100),
(186, 30, 'GGG', 100),
(187, 31, 'PP', 100),
(188, 31, 'P', 100),
(189, 31, 'M', 100),
(190, 31, 'G', 100),
(191, 31, 'GG', 100),
(192, 31, 'GGG', 100),
(193, 32, 'PP', 100),
(194, 32, 'P', 100),
(195, 32, 'M', 100),
(196, 32, 'G', 100),
(197, 32, 'GG', 100),
(198, 32, 'GGG', 100),
(199, 33, 'PP', 100),
(200, 33, 'P', 100),
(201, 33, 'M', 100),
(202, 33, 'G', 100),
(203, 33, 'GG', 100),
(204, 33, 'GGG', 100),
(205, 34, 'PP', 100),
(206, 34, 'P', 100),
(207, 34, 'M', 100),
(208, 34, 'G', 100),
(209, 34, 'GG', 100),
(210, 34, 'GGG', 100),
(211, 35, 'PP', 100),
(212, 35, 'P', 100),
(213, 35, 'M', 100),
(214, 35, 'G', 100),
(215, 35, 'GG', 100),
(216, 35, 'GGG', 100),
(217, 36, 'PP', 100),
(218, 36, 'P', 100),
(219, 36, 'M', 100),
(220, 36, 'G', 100),
(221, 36, 'GG', 100),
(222, 36, 'GGG', 100),
(223, 37, 'PP', 100),
(224, 37, 'P', 100),
(225, 37, 'M', 100),
(226, 37, 'G', 100),
(227, 37, 'GG', 100),
(228, 37, 'GGG', 100),
(229, 38, 'PP', 100),
(230, 38, 'P', 100),
(231, 38, 'M', 100),
(232, 38, 'G', 100),
(233, 38, 'GG', 100),
(234, 38, 'GGG', 100),
(235, 39, 'PP', 100),
(236, 39, 'P', 100),
(237, 39, 'M', 100),
(238, 39, 'G', 100),
(239, 39, 'GG', 100),
(240, 39, 'GGG', 100),
(241, 40, 'PP', 100),
(242, 40, 'P', 100),
(243, 40, 'M', 100),
(244, 40, 'G', 100),
(245, 40, 'GG', 100),
(246, 40, 'GGG', 100),
(247, 41, 'PP', 100),
(248, 41, 'P', 100),
(249, 41, 'M', 100),
(250, 41, 'G', 100),
(251, 41, 'GG', 100),
(252, 41, 'GGG', 100),
(253, 42, 'PP', 100),
(254, 42, 'P', 100),
(255, 42, 'M', 100),
(256, 42, 'G', 100),
(257, 42, 'GG', 100),
(258, 42, 'GGG', 100),
(259, 43, 'PP', 100),
(260, 43, 'P', 100),
(261, 43, 'M', 100),
(262, 43, 'G', 100),
(263, 43, 'GG', 100),
(264, 43, 'GGG', 100),
(265, 44, 'PP', 100),
(266, 44, 'P', 100),
(267, 44, 'M', 100),
(268, 44, 'G', 100),
(269, 44, 'GG', 100),
(270, 44, 'GGG', 100),
(271, 45, 'PP', 100),
(272, 45, 'P', 100),
(273, 45, 'M', 100),
(274, 45, 'G', 100),
(275, 45, 'GG', 100),
(276, 45, 'GGG', 100),
(277, 46, 'PP', 100),
(278, 46, 'P', 100),
(279, 46, 'M', 100),
(280, 46, 'G', 100),
(281, 46, 'GG', 100),
(282, 46, 'GGG', 100),
(283, 47, 'PP', 100),
(284, 47, 'P', 100),
(285, 47, 'M', 100),
(286, 47, 'G', 100),
(287, 47, 'GG', 100),
(288, 47, 'GGG', 100),
(289, 48, 'PP', 100),
(290, 48, 'P', 100),
(291, 48, 'M', 100),
(292, 48, 'G', 100),
(293, 48, 'GG', 100),
(294, 48, 'GGG', 100),
(295, 49, 'PP', 100),
(296, 49, 'P', 100),
(297, 49, 'M', 100),
(298, 49, 'G', 100),
(299, 49, 'GG', 100),
(300, 49, 'GGG', 100),
(301, 50, 'PP', 100),
(302, 50, 'P', 100),
(303, 50, 'M', 100),
(304, 50, 'G', 100),
(305, 50, 'GG', 100),
(306, 50, 'GGG', 100),
(307, 51, 'PP', 100),
(308, 51, 'P', 100),
(309, 51, 'M', 100),
(310, 51, 'G', 100),
(311, 51, 'GG', 100),
(312, 51, 'GGG', 100),
(313, 52, 'PP', 100),
(314, 52, 'P', 100),
(315, 52, 'M', 100),
(316, 52, 'G', 100),
(317, 52, 'GG', 100),
(318, 52, 'GGG', 100),
(319, 53, 'PP', 100),
(320, 53, 'P', 100),
(321, 53, 'M', 100),
(322, 53, 'G', 100),
(323, 53, 'GG', 100),
(324, 53, 'GGG', 100),
(325, 54, 'PP', 100),
(326, 54, 'P', 100),
(327, 54, 'M', 100),
(328, 54, 'G', 100),
(329, 54, 'GG', 100),
(330, 54, 'GGG', 100),
(331, 55, 'PP', 100),
(332, 55, 'P', 100),
(333, 55, 'M', 100),
(334, 55, 'G', 100),
(335, 55, 'GG', 100),
(336, 55, 'GGG', 100),
(337, 56, 'PP', 100),
(338, 56, 'P', 100),
(339, 56, 'M', 100),
(340, 56, 'G', 100),
(341, 56, 'GG', 100),
(342, 56, 'GGG', 100);

-- --------------------------------------------------------

--
-- Estrutura para tabela `imagens_produtos`
--

CREATE TABLE `imagens_produtos` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `caminho` varchar(255) NOT NULL,
  `principal` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `imagens_produtos`
--

INSERT INTO `imagens_produtos` (`id`, `produto_id`, `caminho`, `principal`) VALUES
(1, 1, 'img/Camisas/Internacionais/21bc0248_600x.jpg', 1),
(2, 1, 'img/Camisas/Internacionais/1d5033e7_600x.jpg', 0),
(3, 1, 'img/Camisas/Internacionais/ba573743_600x.jpg', 0),
(4, 1, 'img/Camisas/Internacionais/e6ad1521_600x.jpg', 0),
(5, 2, 'img/Camisas/Internacionais/Tottenham12025_600x.jpg', 1),
(6, 2, 'img/Camisas/Internacionais/d2342a97_600x.jpg', 0),
(7, 2, 'img/Camisas/Internacionais/8c7c9d01_600x.jpg', 0),
(8, 2, 'img/Camisas/Internacionais/49281a6d_600x.jpg', 0),
(9, 3, 'img/Camisas/Internacionais/Barcelona12025_600x.jpg', 1),
(10, 3, 'img/Camisas/Internacionais/f2677c12_600x.jpg', 0),
(11, 3, 'img/Camisas/Internacionais/d1edc42a_600x.jpg', 0),
(12, 3, 'img/Camisas/Internacionais/628f8e7a_600x.jpg', 0),
(13, 4, 'img/Camisas/Nacionais/2526-Corinthians-Second-Away-Jersey-S-XXXXL-7_600x.jpg', 1),
(14, 4, 'img/Camisas/Nacionais/2526-Corinthians-Second-Away-Jersey-S-XXXXL-4_600x.jpg', 0),
(15, 4, 'img/Camisas/Nacionais/2526-Corinthians-Second-Away-Jersey-S-XXXXL-4_600x.jpg', 0),
(16, 4, 'img/Camisas/Nacionais/2526-Corinthians-Second-Away-Jersey-S-XXXXL-4_600x.jpg', 0),
(17, 5, 'img/Camisas/Nacionais/AtleticoMineiro12025_600x.jpg', 1),
(18, 5, 'img/Camisas/Nacionais/af0dbb62_600x.jpg', 0),
(19, 5, 'img/Camisas/Nacionais/f227bd1b_600x.jpg', 0),
(20, 5, 'img/Camisas/Nacionais/e108c6c6_600x.jpg', 0),
(21, 6, 'img/Camisas/Nacionais/Santos32025_600x.jpg', 1),
(22, 6, 'img/Camisas/Nacionais/01602490_600x.jpg', 0),
(23, 6, 'img/Camisas/Nacionais/dbcca6c2_600x.jpg', 0),
(24, 6, 'img/Camisas/Nacionais/dbcca6c2_600x.jpg', 0),
(25, 7, 'img/Camisas/Internacionais/00293950_600x.jpg', 1),
(26, 7, 'img/Camisas/Internacionais/56e747f1_600x.jpg', 0),
(27, 7, 'img/Camisas/Internacionais/682560f0_600x.jpg', 0),
(28, 7, 'img/Camisas/Nacionais/00293950_600x.jpg', 0),
(29, 8, 'img/Camisas/Internacionais/a6c36b83_600x.jpg', 1),
(30, 8, 'img/Camisas/Internacionais/3464fd5c_600x_600x.jpg', 0),
(31, 8, 'img/Camisas/Internacionais/0accbd96_600x.jpg', 0),
(32, 8, 'img/Camisas/Nacionais/951d3c5c_1_600x.jpg', 0),
(33, 9, 'img/Camisas/Nacionais/d3c44982_600x.jpg', 1),
(34, 9, 'img/Camisas/Nacionais/cc2bb53d_600x.jpg', 0),
(35, 9, 'img/Camisas/Nacionais/2fe2d357_600x.jpg', 0),
(36, 9, 'img/Camisas/Nacionais/042936d7_600x.jpg', 0),
(37, 10, 'img/Camisas/Nacionais/64653BC2-2DBB-4CFA-80BB-CED449E239FB_600x.jpg', 1),
(38, 10, 'img/Camisas/Nacionais/6B2BFC9D-09CE-4DE1-93BA-85A846E3C541_600x.jpg', 0),
(39, 10, 'img/Camisas/Nacionais/766E356E-0F4D-4FEB-8EFB-9F88C320447A_600x.jpg', 0),
(40, 10, 'img/Camisas/Nacionais/D29A012A-2849-48D4-B264-D859B2EA7D34_600x.jpg', 0),
(41, 11, 'img/Camisas/Nacionais/Flamengo12025_600x.jpg', 1),
(42, 11, 'img/Camisas/Nacionais/23f64329_600x.jpg', 0),
(43, 11, 'img/Camisas/Nacionais/5adaaeca_600x.jpg', 0),
(44, 11, 'img/Camisas/Nacionais/1023d771_600x.jpg', 0),
(45, 12, 'img/Camisas/Internacionais/7fb57a7e_600x.jpg', 1),
(46, 12, 'img/Camisas/Internacionais/c375eeb3_600x.jpg', 0),
(47, 12, 'img/Camisas/Internacionais/cdd85959_600x.jpg', 0),
(48, 12, 'img/Camisas/Internacionais/cdea4692_600x.jpg', 0),
(49, 13, 'img/Camisas/Internacionais/22dc7ada_600x.jpg', 1),
(50, 13, 'img/Camisas/Internacionais/66a1547b_600x.jpg', 0),
(51, 13, 'img/Camisas/Internacionais/f7cd8c41_600x.jpg', 0),
(52, 13, 'img/Camisas/Internacionais/0e830a7d_600x.jpg', 0),
(53, 14, 'img/Camisas/Internacionais/Realmadrid32024_600x.jpg', 1),
(54, 14, 'img/Camisas/Internacionais/1c0ae19b_600x.jpg', 0),
(55, 14, 'img/Camisas/Internacionais/87d22fe0_600x.jpg', 0),
(56, 14, 'img/Camisas/Internacionais/1a19b653_600x.jpg', 0),
(57, 15, 'img/Infantil/cee613ab_600x.jpg', 1),
(58, 15, 'img/Infantil/978ba33e_600x.jpg', 0),
(59, 15, 'img/Infantil/77453fb0_600x.jpg', 0),
(60, 15, 'img/Infantil/bdb617df_600x.jpg', 0),
(61, 16, 'img/Infantil/ba09cfd9_600x.jpg', 1),
(62, 16, 'img/Infantil/8b75b3e1_600x.jpg', 0),
(63, 16, 'img/Infantil/69b60a6b_600x.jpg', 0),
(64, 16, 'img/Infantil/aa9bb6b6_600x.jpg', 0),
(65, 17, 'img/Infantil/56cec867_600x.jpg', 1),
(66, 17, 'img/Infantil/3b0ff1b8_600x.jpg', 0),
(67, 17, 'img/Infantil/df698e62_600x.jpg', 0),
(68, 17, 'img/Infantil/df698e62_600x.jpg', 0),
(69, 18, 'img/Infantil/fc7d98c8_600x.jpg', 1),
(70, 18, 'img/Infantil/2d5429da_600x.jpg', 0),
(71, 18, 'img/Infantil/36ff8ce3_600x.jpg', 0),
(72, 18, 'img/Infantil/ecc66a74_600x.jpg', 0),
(73, 19, 'img/Infantil/c5742d6b_600x.jpg', 1),
(74, 19, 'img/Infantil/2ec3d013_600x.jpg', 0),
(75, 19, 'img/Infantil/416eca5a_600x.jpg', 0),
(76, 19, 'img/Infantil/416eca5a_600x.jpg', 0),
(77, 20, 'img/Infantil/8bc0708f_600x.jpg', 1),
(78, 20, 'img/Infantil/e73ad8a4_600x.jpg', 0),
(79, 20, 'img/Infantil/744ed161_600x.jpg', 0),
(80, 20, 'img/Infantil/fab7f9df_600x.jpg', 0),
(81, 21, 'img/Infantil/181ec3fe_600x.jpg', 1),
(82, 21, 'img/Infantil/abe31521_600x.jpg', 0),
(83, 21, 'img/Infantil/d978471e_600x.jpg', 0),
(84, 21, 'img/Infantil/8dc54e47_600x.jpg', 0),
(85, 22, 'img/Infantil/1343f4dd_1_600x.jpg', 1),
(86, 22, 'img/Infantil/d7244f99_600x.jpg', 0),
(87, 22, 'img/Infantil/f7b78b37_600x.jpg', 0),
(88, 22, 'img/Infantil/7fcebcda_600x.jpg', 0),
(89, 23, 'img/Camisas/Diferentes/fb55f199_600x.jpg', 1),
(90, 23, 'img/Camisas/Diferentes/749c0479_600x.jpg', 0),
(91, 23, 'img/Camisas/Diferentes/89ba25ae_600x.jpg', 0),
(92, 23, 'img/Camisas/Diferentes/63dff1aa_600x.jpg', 0),
(93, 24, 'img/Camisas/Diferentes/fc27a613_600x.jpg', 1),
(94, 24, 'img/Camisas/Diferentes/a9da661f_600x.jpg', 0),
(95, 24, 'img/Camisas/Diferentes/b862c9cb_600x.jpg', 0),
(96, 24, 'img/Camisas/Diferentes/ba133c87_600x.jpg', 0),
(97, 25, 'img/Camisas/Diferentes/db4af493_600x.jpg', 1),
(98, 25, 'img/Camisas/Diferentes/5670dd64_600x.jpg', 0),
(99, 25, 'img/Camisas/Diferentes/9cdcb9bc_600x.jpg', 0),
(100, 25, 'img/Camisas/Diferentes/d2b73a17_600x.jpg', 0),
(101, 26, 'img/Camisas/Diferentes/0ca4f3eb_600x.jpg', 1),
(102, 26, 'img/Camisas/Diferentes/d2e30ff4_600x.jpg', 0),
(103, 26, 'img/Camisas/Diferentes/95d00fd5_600x.jpg', 0),
(104, 26, 'img/Camisas/Diferentes/361a4369_600x.jpg', 0),
(109, 27, 'img/Camisas/Femininas/dc983d2f_600x.png', 1),
(110, 27, 'img/Camisas/Femininas/c2c6046d_600x.jpg', 0),
(111, 27, 'img/Camisas/Femininas/8d9b793b_600x.jpg', 0),
(112, 27, 'img/Camisas/Femininas/0eb405b1_600x.jpg', 0),
(113, 28, 'img/Camisas/Femininas/realf1.jpg', 1),
(114, 28, 'img/Camisas/Femininas/realf2.jpg', 0),
(115, 28, 'img/Camisas/Femininas/realf3.jpg', 0),
(116, 28, 'img/Camisas/Femininas/realf4.jpg', 0),
(117, 29, 'img/Camisas/Femininas/galof1.jpg', 1),
(118, 29, 'img/Camisas/Femininas/galof2.jpg', 0),
(119, 29, 'img/Camisas/Femininas/galof3.jpg', 0),
(120, 29, 'img/Camisas/Femininas/galof4.jpg', 0),
(121, 30, 'img/Camisas/Femininas/flaf1.jpg', 1),
(122, 30, 'img/Camisas/Femininas/flaf2.jpg', 0),
(123, 30, 'img/Camisas/Femininas/flaf3.jpg', 0),
(124, 30, 'img/Camisas/Femininas/flaf4.jpg', 0),
(125, 31, 'img/Camisas/Femininas/palf1.jpg', 1),
(126, 31, 'img/Camisas/Femininas/palf2.jpg', 0),
(127, 31, 'img/Camisas/Femininas/palf3.jpg', 0),
(128, 31, 'img/Camisas/Femininas/palf4.jpg', 0),
(129, 32, 'img/Camisas/Femininas/vasf1.jpg', 1),
(130, 32, 'img/Camisas/Femininas/vasf2.jpg', 0),
(131, 32, 'img/Camisas/Femininas/vasf3.jpg', 0),
(132, 32, 'img/Camisas/Femininas/vasf4.jpg', 0),
(133, 33, 'img/Camisas/Femininas/barcaf1.jpg', 1),
(134, 33, 'img/Camisas/Femininas/barcaf2.jpg', 0),
(135, 33, 'img/Camisas/Femininas/barcaf4.jpg', 0),
(136, 33, 'img/Camisas/Femininas/barcaf5.jpg', 0),
(137, 34, 'img/Camisas/Femininas/corf1.jpg', 1),
(138, 34, 'img/Camisas/Femininas/corf2.jpg', 0),
(139, 34, 'img/Camisas/Femininas/corf3.jpg', 0),
(140, 34, 'img/Camisas/Femininas/corf4.jpg', 0),
(141, 35, 'img/Camisas/Nacionais/cru1.jpg', 1),
(142, 35, 'img/Camisas/Nacionais/cru2.jpg', 0),
(143, 35, 'img/Camisas/Nacionais/cru3.jpg', 0),
(144, 35, 'img/Camisas/Nacionais/cru4.jpg', 0),
(145, 36, 'img/Camisas/Nacionais/bot1.jpg', 1),
(146, 36, 'img/Camisas/Nacionais/bot2.jpg', 0),
(147, 36, 'img/Camisas/Nacionais/bot3.jpg', 0),
(148, 36, 'img/Camisas/Nacionais/bot4.jpg', 0),
(149, 37, 'img/Camisas/Nacionais/flu1.jpg', 1),
(150, 37, 'img/Camisas/Nacionais/flu2.jpg', 0),
(151, 37, 'img/Camisas/Nacionais/flu3.jpg', 0),
(152, 37, 'img/Camisas/Nacionais/flu4.jpg', 0),
(153, 38, 'img/Camisas/Nacionais/vasc1.jpg', 1),
(154, 38, 'img/Camisas/Nacionais/vasc2.jpg', 0),
(155, 38, 'img/Camisas/Nacionais/vasc3.jpg', 0),
(156, 38, 'img/Camisas/Nacionais/vasc4.jpg', 0),
(157, 39, 'img/Camisas/Nacionais/ba1.jpg', 1),
(158, 39, 'img/Camisas/Nacionais/ba2.jpg', 0),
(159, 39, 'img/Camisas/Nacionais/ba3.jpg', 0),
(160, 39, 'img/Camisas/Nacionais/ba4.jpg', 0),
(161, 40, 'img/Camisas/Nacionais/cr1.jpg', 1),
(162, 40, 'img/Camisas/Nacionais/cr2.jpg', 0),
(163, 40, 'img/Camisas/Nacionais/cr3.jpg', 0),
(164, 40, 'img/Camisas/Nacionais/cr4.jpg', 0),
(165, 41, 'img/Camisas/Nacionais/vt1.jpg', 1),
(166, 41, 'img/Camisas/Nacionais/vt2.jpg', 0),
(167, 41, 'img/Camisas/Nacionais/vt3.jpg', 0),
(168, 41, 'img/Camisas/Nacionais/vt4.jpg', 0),
(169, 42, 'img/Camisas/Nacionais/ft1.jpg', 1),
(170, 42, 'img/Camisas/Nacionais/ft2.jpg', 0),
(171, 42, 'img/Camisas/Nacionais/ft3.jpg', 0),
(172, 42, 'img/Camisas/Nacionais/ft4.jpg', 0),
(173, 43, 'img/Camisas/Nacionais/st1.jpg', 1),
(174, 43, 'img/Camisas/Nacionais/st2.jpg', 0),
(175, 43, 'img/Camisas/Nacionais/st3.jpg', 0),
(176, 43, 'img/Camisas/Nacionais/st4.jpg', 0),
(177, 44, 'img/Camisas/Nacionais/gr1.jpg', 1),
(178, 44, 'img/Camisas/Nacionais/gr2.jpg', 0),
(179, 44, 'img/Camisas/Nacionais/gr3.jpg', 0),
(180, 44, 'img/Camisas/Nacionais/gr4.jpg', 0),
(181, 45, 'img/Camisas/Nacionais/ir1.jpg', 1),
(182, 45, 'img/Camisas/Nacionais/ir2.jpg', 0),
(183, 45, 'img/Camisas/Nacionais/ir3.jpg', 0),
(184, 45, 'img/Camisas/Nacionais/ir4.jpg', 0),
(185, 46, 'img/Camisas/Internacionais/ba1.jpg', 1),
(186, 46, 'img/Camisas/Internacionais/ba2.jpg', 0),
(187, 46, 'img/Camisas/Internacionais/ba3.jpg', 0),
(188, 46, 'img/Camisas/Internacionais/ba4.jpg', 0),
(189, 47, 'img/Camisas/Internacionais/at1.jpg', 1),
(190, 47, 'img/Camisas/Internacionais/at2.jpg', 0),
(191, 47, 'img/Camisas/Internacionais/at3.jpg', 0),
(192, 47, 'img/Camisas/Internacionais/at4.jpg', 0),
(193, 48, 'img/Camisas/Internacionais/j1.jpg', 1),
(194, 48, 'img/Camisas/Internacionais/j2.jpg', 0),
(195, 48, 'img/Camisas/Internacionais/j3.jpg', 0),
(196, 48, 'img/Camisas/Internacionais/j4.jpg', 0),
(197, 49, 'img/Camisas/Internacionais/m1.jpg', 1),
(198, 49, 'img/Camisas/Internacionais/m2.jpg', 0),
(199, 49, 'img/Camisas/Internacionais/m3.jpg', 0),
(200, 49, 'img/Camisas/Internacionais/m4.jpg', 0),
(201, 50, 'img/Camisas/Internacionais/n1.jpg', 1),
(202, 50, 'img/Camisas/Internacionais/n2.jpg', 0),
(203, 50, 'img/Camisas/Internacionais/n3.jpg', 0),
(204, 50, 'img/Camisas/Internacionais/n4.jpg', 0),
(205, 51, 'img/Camisas/Internacionais/o1.jpg', 1),
(206, 51, 'img/Camisas/Internacionais/o2.jpg', 0),
(207, 51, 'img/Camisas/Internacionais/o3.jpg', 0),
(208, 51, 'img/Camisas/Internacionais/o4.jpg', 0),
(209, 52, 'img/Camisas/Internacionais/p1.jpg', 1),
(210, 52, 'img/Camisas/Internacionais/p2.jpg', 0),
(211, 52, 'img/Camisas/Internacionais/p3.jpg', 0),
(212, 52, 'img/Camisas/Internacionais/p4.jpg', 0),
(213, 53, 'img/Camisas/Internacionais/a1.jpg', 1),
(214, 53, 'img/Camisas/Internacionais/a2.jpg', 0),
(215, 53, 'img/Camisas/Internacionais/a3.jpg', 0),
(216, 53, 'img/Camisas/Internacionais/a4.jpg', 0),
(217, 54, 'img/Camisas/Internacionais/c1.jpg', 1),
(218, 54, 'img/Camisas/Internacionais/c2.jpg', 0),
(219, 54, 'img/Camisas/Internacionais/c3.jpg', 0),
(220, 54, 'img/Camisas/Internacionais/c4.jpg', 0),
(221, 55, 'img/Camisas/Internacionais/mu1.jpg', 1),
(222, 55, 'img/Camisas/Internacionais/mu2.jpg', 0),
(223, 55, 'img/Camisas/Internacionais/mu3.jpg', 0),
(224, 55, 'img/Camisas/Internacionais/mu4.jpg', 0),
(225, 56, 'img/Camisas/Agasalhos/b1.jpg', 1),
(226, 56, 'img/Camisas/Agasalhos/b2.jpg', 0),
(227, 56, 'img/Camisas/Agasalhos/b3.jpg', 0),
(228, 56, 'img/Camisas/Agasalhos/b4.jpg', 0);

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_pedido`
--

CREATE TABLE `itens_pedido` (
  `id` int(11) NOT NULL,
  `pedido_id` int(11) NOT NULL,
  `produto_id` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `tamanho` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `cpf` varchar(20) DEFAULT NULL,
  `total` decimal(10,2) NOT NULL,
  `endereco` text NOT NULL,
  `forma_pagamento` varchar(50) NOT NULL,
  `status` varchar(50) DEFAULT 'Pendente',
  `data_pedido` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `preco_promocional` decimal(10,2) DEFAULT NULL,
  `destaque` tinyint(1) DEFAULT 0,
  `descricao` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `nome`, `preco`, `preco_promocional`, `destaque`, `descricao`) VALUES
(1, 'Camisa Liverpool 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Liverpool 2025/26'),
(2, 'Camisa Tottenham 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Tottenham 2025/26'),
(3, 'Camisa Barcelona 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Barcelona 2025/26'),
(4, 'Camisa Corinthians 2025/26 Third', 279.99, 189.90, 0, 'Camisa III, Corinthians 2025/26'),
(5, 'Camisa Atlético Mineiro 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Atlético Mineiro 2025/26'),
(6, 'Camisa Santos 2025/26 Third', 279.99, 189.90, 0, 'Camisa III, Santos 2025/26'),
(7, 'Camisa Inter de Milão 2025/26 Away', 279.99, 189.90, 0, 'Camisa II, Inter de Milão 2025/26'),
(8, 'Camisa Manchester City 2025/26 Away', 279.99, 189.90, 0, 'Camisa II, Manchester City 2025/26'),
(9, 'Camisa Retrô Corinthians Centenário', 209.90, NULL, 0, 'Camisa Retrô, Corinthians Centenário'),
(10, 'Camisa SE Palmeiras 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Palmeiras 2025/26'),
(11, 'Camisa Flamengo 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Flamengo 2025/26'),
(12, 'Camisa Borussia Dortmund 2023/24 Black Edition', 279.99, 189.90, 0, 'Camisa Black Edition, Borussia Dortmund 2023/24'),
(13, 'Camisa Real Madrid 2025/25 Home', 279.99, 189.90, 0, 'Camisa I, Real Madrid 2024/25'),
(14, 'Camisa Real Madrid 2025/25 Third', 279.99, 189.90, 0, 'Camisa III, Real Madrid 2024/25'),
(15, 'Conjunto Infantil Barcelona 2024/25 Away', 209.90, NULL, 0, 'Conjunto Infantil, Barcelona II 2024/25'),
(16, 'Conjunto Infantil Chelsea 2024/25 Home', 209.90, NULL, 0, 'Conjunto Infantil, Chelsea I 2024/25'),
(17, 'Conjunto Infantil Seleção Portugal 2025 Home', 209.90, NULL, 0, 'Conjunto Infantil, Portugal I 2025'),
(18, 'Conjunto Infantil Barcelona 2025/26 Home', 209.90, NULL, 0, 'Conjunto Infantil, Barcelona I 2025/26'),
(19, 'Conjunto Infantil Manchester City 2024/25 Third', 209.90, NULL, 0, 'Conjunto Infantil, Manchester City III 2024/25'),
(20, 'Conjunto Infantil Arsenal 2024/25 Third', 209.90, NULL, 0, 'Conjunto Infantil, Arsenal III 2024/25'),
(21, 'Conjunto Infantil Ajax 2023/24 Away', 209.90, NULL, 0, 'Conjunto Infantil, Ajaz II 2023/24'),
(22, 'Conjunto Infantil Santos 2023/24 Away', 209.90, NULL, 0, 'Conjunto Infantil, Santos II 2023/24'),
(23, 'Camisa Celta de Vigo 2025/26 100th Especial', 279.99, 189.90, 0, 'Camisa 100th Especial, Celta de Vigo 2025/26'),
(24, 'Camisa Al Nassr 2024/25 Third', 279.99, 189.90, 0, 'Camisa III, Al Nassr 2024/25'),
(25, 'Camisa Sporting CP 2025/26 Third', 279.99, 189.90, 0, 'Camisa III, Sporting CP 2025/26'),
(26, 'Camisa Retrô Barcelona 1999 Home Manga Longa', 229.90, 0.00, 0, 'Camisa Retrô, Barcelona 1999'),
(27, 'Camisa Feminina Seleção Brasileira 2022/23 Home', 279.99, 189.90, 0, 'Camisa I, Feminina Seleção Brasileira 2022/23'),
(28, 'Camisa Feminina Real Madrid 2023/24 Home', 279.99, 189.90, 0, 'Camisa I, Feminina Real Madrid 2023/24'),
(29, 'Camisa Feminina Atlético Mineiro 2023/24 Home', 279.99, 189.90, 0, 'Camisa I, Feminina Atlético Mineiro 2023/24'),
(30, 'Camisa Feminina Flamego 2024/25 Home', 279.99, 189.90, 0, 'Camisa I, Feminina Flamengo 2024/25'),
(31, 'Camisa Feminina SE Palmeiras 2024/25 Home', 279.99, 189.90, 0, 'Camisa I, Feminina SE Palmeiras 2024/25'),
(32, 'Camisa Feminina Vasco da Gama 2023/24 Away', 279.99, 189.90, 0, 'Camisa II, Feminina Vasco da Gama 2023/24'),
(33, 'Camisa Feminina Barcelona 2022/23 Home', 279.99, 189.90, 0, 'Camisa I, Feminina Barcelona 2022/23'),
(34, 'Camisa Feminina Corinthians 2025/26 Away', 279.99, 189.90, 0, 'Camisa II, Feminina Corinthians 2025/26'),
(35, 'Camisa Cruzeiro 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Cruzeiro 2025/26'),
(36, 'Camisa Botafogo 2024/25 Home', 279.99, 189.90, 0, 'Camisa I, Botafogo 2024/25'),
(37, 'Camisa Fluminense 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Fluminense 2025/26'),
(38, 'Camisa Vasco da Gama 2024/25 Home', 279.99, 189.90, 0, 'Camisa I, Vasco da Gama 2024/25'),
(39, 'Camisa Bahia 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Bahia 2025/26'),
(40, 'Camisa Ceará 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Ceará 2025/26'),
(41, 'Camisa E.C. Vitória 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, E.C. Vitória 2025/26'),
(42, 'Camisa Fortaleza 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Fortaleza 2025/26'),
(43, 'Camisa Sport Recife 2023/24 Home', 279.99, 189.90, 0, 'Camisa I, Sport Recife 2023/24'),
(44, 'Camisa Grêmio 2025/26 Away', 279.99, 189.90, 0, 'Camisa II, Grêmio 2025/26'),
(45, 'Camisa SC Internacional 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, SC Internacional 2025/26'),
(46, 'Camisa Bayern de Munique 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Bayern de Munique 2025/26'),
(47, 'Camisa Retrô Atlético de Madrid 2004/05 Home', 209.90, 0.00, 0, 'Camisa I, Retrô Atlético de Madrid 2004/05'),
(48, 'Camisa Juventus 2025/25 Third', 279.99, 189.90, 0, 'Camisa II, Juventus 2024/25'),
(49, 'Camisa Retrô AC Milan 2006/07 Home', 209.90, NULL, 0, 'Camisa I, Retrô AC Milan 2006/07'),
(50, 'Camisa Napoli 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Napoli 2025/26'),
(51, 'Camisa Olympique de Marseille 2024/25 Home', 279.99, 189.90, 0, 'Camisa I, Olympique de Marseille 2024/25'),
(52, 'Camisa Paris Saint-Germain 2025/26 Home - PSG', 279.99, 189.90, 0, 'Camisa I, PSG 2025/26'),
(53, 'Camisa Arsenal 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Arsenal 2025/26'),
(54, 'Camisa Chelsea FC 2025/26 Home', 279.99, 189.90, 0, 'Camisa I, Chelsea FC 2025/26'),
(55, 'Camisa Manchester United 2024/25 Away', 279.99, 189.90, 0, 'Camisa II, Chelsea 2024/25'),
(56, 'Agasalho Bobojaco Brasil 2023/24 Viagem', 425.00, NULL, 0, 'Agasalho Bobojaco, Viagem Seleção Brasileira 2023/24');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produto_categorias`
--

CREATE TABLE `produto_categorias` (
  `produto_id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produto_categorias`
--

INSERT INTO `produto_categorias` (`produto_id`, `categoria_id`) VALUES
(1, 1),
(1, 25),
(1, 41),
(1, 46),
(1, 68),
(1, 75),
(2, 1),
(2, 25),
(2, 41),
(2, 47),
(2, 68),
(2, 75),
(3, 1),
(3, 25),
(3, 29),
(3, 31),
(3, 68),
(3, 75),
(4, 1),
(4, 2),
(4, 11),
(4, 12),
(4, 68),
(4, 75),
(5, 1),
(5, 2),
(5, 3),
(5, 4),
(5, 68),
(5, 73),
(5, 75),
(6, 1),
(6, 2),
(6, 11),
(6, 15),
(6, 68),
(6, 75),
(7, 1),
(7, 25),
(7, 33),
(7, 34),
(7, 68),
(7, 75),
(8, 1),
(8, 25),
(8, 41),
(8, 44),
(8, 68),
(8, 73),
(8, 75),
(9, 1),
(9, 2),
(9, 11),
(9, 12),
(9, 68),
(9, 70),
(9, 73),
(10, 1),
(10, 2),
(10, 11),
(10, 13),
(10, 68),
(10, 73),
(10, 75),
(11, 1),
(11, 2),
(11, 6),
(11, 8),
(11, 68),
(11, 73),
(11, 75),
(12, 1),
(12, 25),
(12, 26),
(12, 28),
(12, 68),
(12, 73),
(12, 77),
(13, 1),
(13, 25),
(13, 29),
(13, 32),
(13, 68),
(13, 73),
(13, 76),
(14, 1),
(14, 25),
(14, 29),
(14, 32),
(14, 68),
(14, 73),
(14, 76),
(15, 1),
(15, 25),
(15, 29),
(15, 31),
(15, 72),
(15, 76),
(16, 1),
(16, 25),
(16, 41),
(16, 72),
(16, 73),
(16, 76),
(17, 1),
(17, 49),
(17, 61),
(17, 72),
(17, 75),
(18, 1),
(18, 25),
(18, 29),
(18, 31),
(18, 72),
(18, 75),
(19, 1),
(19, 25),
(19, 41),
(19, 44),
(19, 72),
(19, 76),
(20, 1),
(20, 25),
(20, 41),
(20, 42),
(20, 72),
(20, 76),
(21, 1),
(21, 25),
(21, 48),
(21, 72),
(21, 77),
(22, 1),
(22, 2),
(22, 11),
(22, 15),
(22, 72),
(22, 77),
(23, 1),
(23, 25),
(23, 29),
(23, 74),
(23, 75),
(24, 1),
(24, 25),
(24, 48),
(24, 68),
(24, 74),
(24, 76),
(25, 1),
(25, 25),
(25, 48),
(25, 56),
(25, 68),
(25, 74),
(25, 75),
(26, 1),
(26, 29),
(26, 31),
(26, 68),
(26, 70),
(26, 74),
(27, 49),
(27, 54),
(27, 56),
(27, 69),
(28, 1),
(28, 25),
(28, 29),
(28, 32),
(28, 69),
(28, 77),
(29, 1),
(29, 2),
(29, 3),
(29, 4),
(29, 69),
(29, 77),
(30, 1),
(30, 2),
(30, 6),
(30, 8),
(30, 69),
(30, 76),
(31, 1),
(31, 2),
(31, 11),
(31, 13),
(31, 69),
(31, 76),
(32, 1),
(32, 2),
(32, 6),
(32, 10),
(32, 69),
(32, 77),
(33, 1),
(33, 25),
(33, 29),
(33, 31),
(33, 69),
(34, 1),
(34, 25),
(34, 29),
(34, 31),
(34, 69),
(35, 1),
(35, 2),
(35, 3),
(35, 5),
(35, 42),
(35, 68),
(35, 75),
(36, 1),
(36, 2),
(36, 6),
(36, 7),
(36, 68),
(36, 76),
(37, 1),
(37, 2),
(37, 6),
(37, 9),
(37, 68),
(37, 75),
(38, 1),
(38, 2),
(38, 6),
(38, 10),
(38, 68),
(38, 76),
(39, 1),
(39, 2),
(39, 16),
(39, 17),
(39, 68),
(39, 75),
(40, 1),
(40, 2),
(40, 16),
(40, 18),
(40, 68),
(40, 75),
(41, 1),
(41, 2),
(41, 16),
(41, 19),
(41, 68),
(41, 75),
(42, 1),
(42, 2),
(42, 16),
(42, 20),
(42, 68),
(42, 75),
(43, 1),
(43, 2),
(43, 16),
(43, 21),
(43, 68),
(43, 75),
(44, 1),
(44, 2),
(44, 22),
(44, 23),
(44, 68),
(44, 75),
(45, 1),
(45, 2),
(45, 22),
(45, 24),
(45, 68),
(45, 75),
(46, 1),
(46, 25),
(46, 26),
(46, 27),
(46, 68),
(46, 75),
(47, 1),
(47, 25),
(47, 29),
(47, 30),
(47, 68),
(47, 70),
(48, 1),
(48, 25),
(48, 33),
(48, 35),
(48, 68),
(48, 76),
(49, 1),
(49, 25),
(49, 33),
(49, 36),
(49, 68),
(49, 70),
(50, 1),
(50, 25),
(50, 33),
(50, 37),
(50, 68),
(50, 75),
(51, 1),
(51, 25),
(51, 38),
(51, 39),
(51, 68),
(51, 76),
(52, 1),
(52, 25),
(52, 38),
(52, 40),
(52, 68),
(52, 75),
(53, 1),
(53, 25),
(53, 41),
(53, 68),
(53, 75),
(54, 1),
(54, 25),
(54, 41),
(54, 43),
(54, 68),
(54, 75),
(55, 1),
(55, 25),
(55, 41),
(55, 45),
(55, 68),
(55, 76),
(56, 49),
(56, 54),
(56, 56),
(56, 71),
(56, 77);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `data_cadastro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `data_cadastro`) VALUES
(1, 'Nathan Chaia Diola Palhano', 'plhn.nathan@gmail.com', '$2y$10$sIK6B3sTezFZhC4MnVtVm.tzblC21UXYXU0JiBYd79Igu9dNxwLWe', '2025-11-21 19:34:24');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Índices de tabela `estoque`
--
ALTER TABLE `estoque`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `imagens_produtos`
--
ALTER TABLE `imagens_produtos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pedido_id` (`pedido_id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `produto_categorias`
--
ALTER TABLE `produto_categorias`
  ADD PRIMARY KEY (`produto_id`,`categoria_id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT de tabela `estoque`
--
ALTER TABLE `estoque`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=343;

--
-- AUTO_INCREMENT de tabela `imagens_produtos`
--
ALTER TABLE `imagens_produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=229;

--
-- AUTO_INCREMENT de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `categorias`
--
ALTER TABLE `categorias`
  ADD CONSTRAINT `categorias_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `categorias` (`id`) ON DELETE SET NULL;

--
-- Restrições para tabelas `estoque`
--
ALTER TABLE `estoque`
  ADD CONSTRAINT `estoque_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `imagens_produtos`
--
ALTER TABLE `imagens_produtos`
  ADD CONSTRAINT `imagens_produtos_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE;

--
-- Restrições para tabelas `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD CONSTRAINT `itens_pedido_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`),
  ADD CONSTRAINT `itens_pedido_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);

--
-- Restrições para tabelas `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`);

--
-- Restrições para tabelas `produto_categorias`
--
ALTER TABLE `produto_categorias`
  ADD CONSTRAINT `produto_categorias_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `produto_categorias_ibfk_2` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
