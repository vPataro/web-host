-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Tempo de geração: 22-Nov-2023 às 22:43
-- Versão do servidor: 8.0.31
-- versão do PHP: 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `bd_prova`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `fornecedores`
--

DROP TABLE IF EXISTS `fornecedores`;
CREATE TABLE IF NOT EXISTS `fornecedores` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `cnpj` varchar(14) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(30) NOT NULL,
  `cep` varchar(8) NOT NULL,
  `num_barracao` varchar(6) NOT NULL,
  `tipo_prod` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;

--
-- Extraindo dados da tabela `fornecedores`
--

INSERT INTO `fornecedores` (`id`, `nome`, `cnpj`, `phone`, `email`, `cep`, `num_barracao`, `tipo_prod`) VALUES
(1, 'Jau Serve', '03640467000194', '14991243279', 'juraquilemihawk@gmail.com', '17209524', '90', 'alimenticio'),
(2, 'Jau Serve', '03.640.467/000', '1436251092', 'vitor_pa_taro@hotmail.com', '17209525', '90', 'alimenticio'),
(3, 'Jau Serve', '03.640.467/000', '1436251092', 'vitor_pa_taro@hotmail.com', '17209525', '90', 'alimenticio'),
(4, 'Jau Serve', '03.640.467/000', '1436251092', 'vitor_pa_taro@hotmail.com', '17209525', '90', 'alimenticio');

-- --------------------------------------------------------

--
-- Estrutura da tabela `produtos`
--

DROP TABLE IF EXISTS `produtos`;
CREATE TABLE IF NOT EXISTS `produtos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo` int NOT NULL,
  `produto` varchar(80) NOT NULL,
  `descricao` varchar(250) NOT NULL,
  `data` date NOT NULL,
  `valor` decimal(10,2) NOT NULL,
  `imagem` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb3;

--
-- Extraindo dados da tabela `produtos`
--

INSERT INTO `produtos` (`id`, `codigo`, `produto`, `descricao`, `data`, `valor`, `imagem`) VALUES
(1, 102031, 'Horizon - Zero Dawn - PS4', '', '2017-05-01', '199.29', ''),
(2, 112233, 'Assassin\'s Creed - Unity - PS4', 'Paris, 1789. A Revolução Francesa transforma a antes magnifica cidade em um lugar de terror e caos. Suas ruas de paralelepípedos estão vermelhas com o sangue de pessoas comuns que se atreveram a levantar-se contra a aristocracia opressiva ...', '2017-05-01', '129.00', 'AssassinCreed.png'),
(3, 302010, 'God Of War III - Remasterizado - PS4', 'Originalmente desenvolvido pelo Santa Monica Studio da Sony Computer Entertainment, exclusivamente para o sistema PLAYSTATION®3, God of War® III foi remasterizado para o sistema PLAYSTATION®4, com compatibilidade de 1080p em 60fps para suas ...', '2017-05-01', '99.49', 'GodOfWar.png'),
(4, 332211, 'Yooka-Laylee - PS4', '\'Yooka-Laylee é uma nova plataforma de mundo aberto do principal criador por trás dos Banjo-Kazooie e Donkey Kong Country. Renovada na Playtonic Games, a equipe está construindo um sucessor espiritual para seu trabalho mais estimado do passado ...', '2017-05-01', '169.90', 'YookaLaylee.png'),
(5, 123456, 'The Last Guardian - PS4', 'The Last Guardian – PS4 é um dos games mais aguardados do momento. Ele possui uma narrativa de flashback, com um homem maduro contando histórias de quando era jovem, justamente na época em que encontra uma criatura conhecida como \'Trico\', que ...', '2017-05-01', '149.00', '');

-- --------------------------------------------------------

--
-- Estrutura da tabela `user_login`
--

DROP TABLE IF EXISTS `user_login`;
CREATE TABLE IF NOT EXISTS `user_login` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `usuario` varchar(30) NOT NULL,
  `senha` varchar(35) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;

--
-- Extraindo dados da tabela `user_login`
--

INSERT INTO `user_login` (`id`, `nome`, `email`, `usuario`, `senha`) VALUES
(1, 'Vitor Pátaro', 'vitor_pa_taro@hotmail.com', 'rgwrw', '15923'),
(2, 'Vitor Pátaro', 'juraquilemihawk@gmail.com', 'appa', '123'),
(3, 'elivelton batista', 'ederlima@bol.com.br', 'bravox', '1594');

-- --------------------------------------------------------

--
-- Estrutura da tabela `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `cpf` text NOT NULL,
  `cep` text NOT NULL,
  `num_casa` varchar(6) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb3;

--
-- Extraindo dados da tabela `usuarios`
--

INSERT INTO `usuarios` (`id`, `nome`, `cpf`, `cep`, `num_casa`, `phone`, `email`) VALUES
(1, 'Vitor Pátaro', '45297728886', 'vitor_pa_taro@hotmail.com', '195', '14991243279', 'vitor_pa_taro@hotmail.com'),
(2, 'Vitor Pátaro', '45297728886', '17209524', '90', '14991243279', 'vitor_pa_taro@hotmail.com'),
(3, 'Vitor Pátaro', '13079412818', '17209524', '90', '14991243279', 'juraquilemihawk@gmail.com'),
(5, 'Vitor Pátaro', '13079412818', '17209524', '130', '1436251092', 'vitor_pa_taro@hotmail.com'),
(7, 'Vitor Pátaro', '13079412818', '17209525', '130', '14991243279', 'vitor_pa_taro@hotmail.com'),
(8, 'Vitor Pátaro', '45297728886', '17209524', '130', '14991243279', 'ederlima@bol.com.br'),
(9, 'Vitor Pátaro', '45297728886', '17209524', '130', '14991243279', 'ederlima@bol.com.br'),
(10, 'Jau Serve', '13079412818', '17209525', '130', '1436251092', 'juraquilemihawk@gmail.com'),
(11, 'Vitor Pátaro', '45297728886', '17209524', '90', '14991243279', 'ederlima@bol.com.br'),
(12, 'ARROZ PRATO', '45297728886', '17209524', '90', '14991243279', 'ederlima@bol.com.br'),
(13, 'Vitor Pátaro', '45297728886', '17209525', '130', '1436251092', 'ederlima@bol.com.br'),
(14, 'Vitor Pátaro', '45297728886', '17209525', '130', '1436251092', 'ederlima@bol.com.br'),
(15, 'Jau Serve', '45297728886', '17209524', '130', '14991243279', 'juraquilemihawk@gmail.com'),
(16, 'Jau Serve', '45297728886', '17209524', '130', '14991243279', 'juraquilemihawk@gmail.com'),
(17, 'Jau Serve', '45297728886', '17209524', '130', '14991243279', 'juraquilemihawk@gmail.com'),
(18, 'Jau Serve', '45297728886', '17209524', '130', '14991243279', 'juraquilemihawk@gmail.com'),
(19, 'Jau Serve', '45297728886', '17209524', '130', '14991243279', 'juraquilemihawk@gmail.com'),
(20, 'Jau Serve', '45297728886', '17209524', '130', '14991243279', 'juraquilemihawk@gmail.com'),
(21, 'Vitor Pátaro', '45297728886', '17209524', '130', '1436251092', 'juraquilemihawk@gmail.com');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
