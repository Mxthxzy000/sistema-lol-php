-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 29/01/2026 às 04:59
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
-- Banco de dados: `sistema_login`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `campeoes`
--

CREATE TABLE `campeoes` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `role` varchar(50) NOT NULL,
  `dificuldade` enum('Fácil','Médio','Difícil') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `campeoes`
--

INSERT INTO `campeoes` (`id`, `nome`, `role`, `dificuldade`) VALUES
(235, 'Ahri', 'Mago Assassino', 'Médio'),
(236, 'Akali', 'Assassina', 'Difícil'),
(237, 'Alistar', 'Suporte Tanque', 'Médio'),
(238, 'Amumu', 'Tanque', 'Fácil'),
(239, 'Anivia', 'Maga', 'Difícil'),
(240, 'Annie', 'Maga', 'Fácil'),
(241, 'Aphelios', 'Atirador', 'Difícil'),
(242, 'Ashe', 'Atiradora', 'Fácil'),
(243, 'Aurelion Sol', 'Mago', 'Difícil'),
(244, 'Azir', 'Mago', 'Difícil'),
(245, 'Bard', 'Suporte', 'Difícil'),
(246, 'Bel\'Veth', 'Lutador', 'Médio'),
(247, 'Blitzcrank', 'Suporte Tanque', 'Médio'),
(248, 'Brand', 'Mago', 'Médio'),
(249, 'Braum', 'Suporte Tanque', 'Fácil'),
(250, 'Caitlyn', 'Atiradora', 'Fácil'),
(251, 'Camille', 'Lutadora', 'Difícil'),
(252, 'Cassiopeia', 'Maga', 'Difícil'),
(253, 'Cho\'Gath', 'Tanque Mago', 'Fácil'),
(254, 'Darius', 'Lutador', 'Fácil'),
(255, 'Diana', 'Maga Lutadora', 'Médio'),
(256, 'Draven', 'Atirador', 'Difícil'),
(257, 'Ekko', 'Assassino', 'Difícil'),
(258, 'Elise', 'Maga', 'Difícil'),
(259, 'Evelynn', 'Assassina', 'Difícil'),
(260, 'Ezreal', 'Atirador', 'Médio'),
(261, 'Fiora', 'Lutadora', 'Difícil'),
(262, 'Fizz', 'Assassino', 'Médio'),
(263, 'Galio', 'Tanque Mago', 'Médio'),
(264, 'Gangplank', 'Lutador', 'Difícil'),
(265, 'Garen', 'Lutador Tanque', 'Fácil'),
(266, 'Gnar', 'Lutador', 'Difícil'),
(267, 'Gragas', 'Lutador', 'Médio'),
(268, 'Hecarim', 'Lutador', 'Médio'),
(269, 'Heimerdinger', 'Mago', 'Médio'),
(270, 'Illaoi', 'Lutadora', 'Médio'),
(271, 'Irelia', 'Lutadora', 'Difícil'),
(272, 'Ivern', 'Suporte', 'Médio'),
(273, 'Janna', 'Suporte', 'Fácil'),
(274, 'Jarvan IV', 'Lutador', 'Médio'),
(275, 'Jax', 'Lutador', 'Médio'),
(276, 'Jhin', 'Atirador', 'Médio'),
(277, 'Jinx', 'Atiradora', 'Médio'),
(278, 'Kai\'Sa', 'Atiradora', 'Difícil'),
(279, 'Katarina', 'Assassina', 'Difícil'),
(280, 'Kayle', 'Lutadora', 'Difícil'),
(281, 'Kayn', 'Lutador', 'Médio'),
(282, 'Kennen', 'Mago', 'Médio'),
(283, 'Kha\'Zix', 'Assassino', 'Difícil'),
(284, 'Kindred', 'Atirador', 'Difícil'),
(285, 'LeBlanc', 'Assassina', 'Difícil'),
(286, 'Lee Sin', 'Lutador', 'Difícil'),
(287, 'Leona', 'Suporte Tanque', 'Médio'),
(288, 'Lillia', 'Maga', 'Médio'),
(289, 'Lucian', 'Atirador', 'Médio'),
(290, 'Lux', 'Maga', 'Fácil'),
(291, 'Malphite', 'Tanque', 'Fácil'),
(292, 'Malzahar', 'Mago', 'Fácil'),
(293, 'Maokai', 'Tanque', 'Fácil'),
(294, 'Miss Fortune', 'Atiradora', 'Fácil'),
(295, 'Mordekaiser', 'Lutador', 'Fácil'),
(296, 'Morgana', 'Suporte Maga', 'Fácil'),
(297, 'Nami', 'Suporte', 'Médio'),
(298, 'Nasus', 'Lutador', 'Fácil'),
(299, 'Nautilus', 'Suporte Tanque', 'Fácil'),
(300, 'Neeko', 'Maga', 'Médio'),
(301, 'Nocturne', 'Assassino', 'Médio'),
(302, 'Olaf', 'Lutador', 'Fácil'),
(303, 'Orianna', 'Maga', 'Difícil'),
(304, 'Ornn', 'Tanque', 'Médio'),
(305, 'Pantheon', 'Lutador', 'Fácil'),
(306, 'Pyke', 'Assassino Suporte', 'Difícil'),
(307, 'Rakan', 'Suporte', 'Difícil'),
(308, 'Rammus', 'Tanque', 'Fácil'),
(309, 'Renekton', 'Lutador', 'Fácil'),
(310, 'Rengar', 'Assassino', 'Difícil'),
(311, 'Riven', 'Lutadora', 'Difícil'),
(312, 'Samira', 'Atiradora', 'Difícil'),
(313, 'Sejuani', 'Tanque', 'Médio'),
(314, 'Senna', 'Atiradora Suporte', 'Médio'),
(315, 'Sett', 'Lutador', 'Fácil'),
(316, 'Shaco', 'Assassino', 'Difícil'),
(317, 'Shen', 'Tanque', 'Médio'),
(318, 'Sona', 'Suporte', 'Fácil'),
(319, 'Soraka', 'Suporte', 'Fácil'),
(320, 'Swain', 'Mago', 'Médio'),
(321, 'Tahm Kench', 'Tanque', 'Fácil'),
(322, 'Talon', 'Assassino', 'Médio'),
(323, 'Thresh', 'Suporte', 'Difícil'),
(324, 'Tristana', 'Atiradora', 'Fácil'),
(325, 'Tryndamere', 'Lutador', 'Fácil'),
(326, 'Twisted Fate', 'Mago', 'Médio'),
(327, 'Udyr', 'Lutador', 'Fácil'),
(328, 'Vayne', 'Atiradora', 'Difícil'),
(329, 'Veigar', 'Mago', 'Fácil'),
(330, 'Vel\'Koz', 'Mago', 'Médio'),
(331, 'Vi', 'Lutadora', 'Fácil'),
(332, 'Viktor', 'Mago', 'Difícil'),
(333, 'Vladimir', 'Mago', 'Médio'),
(334, 'Warwick', 'Lutador', 'Fácil'),
(335, 'Wukong', 'Lutador', 'Médio'),
(336, 'Xayah', 'Atiradora', 'Difícil'),
(337, 'Xerath', 'Mago', 'Difícil'),
(338, 'Xin Zhao', 'Lutador', 'Fácil'),
(339, 'Yasuo', 'Lutador', 'Difícil'),
(340, 'Yone', 'Assassino', 'Difícil'),
(341, 'Yorick', 'Lutador', 'Fácil'),
(342, 'Zed', 'Assassino', 'Difícil'),
(343, 'Zeri', 'Atiradora', 'Difícil'),
(344, 'Ziggs', 'Mago', 'Fácil'),
(345, 'Zoe', 'Maga', 'Difícil'),
(346, 'Zyra', 'Maga', 'Médio');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `email`, `senha`, `created_at`) VALUES
(1, 'Matheus Quirino', 'emailteste@gmail.com', '$2y$10$eqio3FQ2cYgGLz8herCEbexGnNUkd3hF6ir7dkCcz5QmZac/1lS8i', '2026-01-29 02:43:11'),
(2, 'Greggori Bossolan', 'greggori@gmail.com', '$2y$10$Gydd4Rj1rGnkF4LLfj.11OfUb6LQJnn/mDkgZrgocZbl/p1K1wupG', '2026-01-29 02:57:07');

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario_campeoes`
--

CREATE TABLE `usuario_campeoes` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `campeao_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuario_campeoes`
--

INSERT INTO `usuario_campeoes` (`id`, `usuario_id`, `campeao_id`, `created_at`) VALUES
(9, 1, 52, '2026-01-29 02:55:55'),
(10, 1, 53, '2026-01-29 02:56:05'),
(33, 1, 296, '2026-01-29 03:57:47'),
(34, 1, 235, '2026-01-29 03:57:52'),
(35, 1, 284, '2026-01-29 03:58:05'),
(36, 2, 296, '2026-01-29 03:59:28'),
(37, 2, 290, '2026-01-29 03:59:36');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `campeoes`
--
ALTER TABLE `campeoes`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `usuario_campeoes`
--
ALTER TABLE `usuario_campeoes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_champion` (`usuario_id`,`campeao_id`),
  ADD KEY `campeao_id` (`campeao_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `campeoes`
--
ALTER TABLE `campeoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=347;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `usuario_campeoes`
--
ALTER TABLE `usuario_campeoes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `usuario_campeoes`
--
ALTER TABLE `usuario_campeoes`
  ADD CONSTRAINT `usuario_campeoes_ibfk_1` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `usuario_campeoes_ibfk_2` FOREIGN KEY (`campeao_id`) REFERENCES `campeoes` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
