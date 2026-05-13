-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 13/05/2026 às 20:33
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
-- Banco de dados: `tecelagem_db`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `carrinho`
--

CREATE TABLE `carrinho` (
  `id` int(11) NOT NULL,
  `produto_id` int(11) DEFAULT NULL,
  `descricao` text DEFAULT NULL,
  `tamanho` varchar(2) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `logo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `carrinho`
--

INSERT INTO `carrinho` (`id`, `produto_id`, `descricao`, `tamanho`, `preco`, `quantidade`, `logo`) VALUES
(23, 6, 'Polo Vermelha Algodão para festas de Empresa', 'G', 60.00, 1, ''),
(24, 6, 'Polo Vermelha Algodão para festas de Empresa', 'G', 60.00, 1, '');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id` int(11) NOT NULL,
  `codigo` varchar(100) DEFAULT NULL,
  `tipo` varchar(30) NOT NULL,
  `descricao` text DEFAULT NULL,
  `tamanho` varchar(2) NOT NULL,
  `preco` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id`, `codigo`, `tipo`, `descricao`, `tamanho`, `preco`) VALUES
(5, 'POL_BCO_ALG_sem Logo', 'Polo', 'Polo branca Algodão ', 'P', 55.00),
(6, 'POL_VER_ALG', 'Polo Vermelha Algodão', 'Polo Vermelha Algodão para festas de Empresa', 'G', 60.00),
(7, 'CAM_SOC_AZL', 'Camisa Social Azul Claro', 'Serve para Motoristas e Porteiros', 'P', 65.00),
(8, 'CAM _SOC_AZL', 'Camisa Social Azul Claro', 'Camisa Social Morotista e Porteiro', 'M', 60.00),
(9, 'CAM_SOC_AZL', 'Camisa Social Azul Claro', 'Camisa Social Morotista e Porteiro', 'G', 60.00),
(10, 'CAM_SOC_VER', 'Camisa Social Vermelha', 'Camisa Social Segurança de festa', 'P', 70.00),
(11, 'CAM_SOC_VER', 'Camisa Social Vermelha', 'Camisa Social Segurança de festa', 'M', 75.00),
(12, 'CAMS_ROSA_VERDE', 'CAMISETA', 'Camiseta Cor Rosa para Eventos', 'P', 30.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `senha` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `usuario`, `senha`) VALUES
(1, 'admin', '$2y$10$fH6VNoxwSGWORFZIei3PweTvjwYb1NgJoZZrnZ54ki1f2j6RVeRUq'),
(2, 'Alexios', '$2y$10$ua0TgWMadxVZ44RxzFaSdewTZj6.smI85iRF.8lgDmbex.kl82Cxa'),
(3, 'Vitor', '$2y$10$38zC17VXPfR8RwCjD6Ii/u4DMnTk9dQAE18Lrhg8Vv0IQCDvVti7e');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `carrinho`
--
ALTER TABLE `carrinho`
  ADD PRIMARY KEY (`id`),
  ADD KEY `produto_id` (`produto_id`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario` (`usuario`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `carrinho`
--
ALTER TABLE `carrinho`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de tabela `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `carrinho`
--
ALTER TABLE `carrinho`
  ADD CONSTRAINT `carrinho_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
