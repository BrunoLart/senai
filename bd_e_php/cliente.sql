CREATE DATABASE IF NOT EXISTS `cliente`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `cliente`;

CREATE TABLE IF NOT EXISTS `dadoscliente` (
  `id`       int          NOT NULL AUTO_INCREMENT,
  `nome`     varchar(120) NOT NULL,
  `email`    varchar(120) NOT NULL,
  `telefone` varchar(20)  NOT NULL,
  `dt`       datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
