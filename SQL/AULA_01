-- Criar o banco de dados
CREATE DATABASE IF NOT EXISTS db_vendas;

-- Selecionar o banco
USE db_vendas;

-- Visualizar as tabelas
SHOW TABLES;

-- Criar a tabela clientes
CREATE TABLE IF NOT EXISTS tb_clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(120),
    cidade VARCHAR(60),
    estado VARCHAR(2),
    data_cadastro DATE
);

-- Inserir os clientes
INSERT INTO tb_clientes (nome, email, cidade, estado, data_cadastro)
VALUES
('Carla Mendes', 'carla.mendes@email.com', 'Belo Horizonte', 'MG', '2024-02-20'),
('Diego Ramos', 'diego.ramos@email.com', 'Curitiba', 'PR', '2024-03-08'),
('Elisa Prado', 'elisa.prado@email.com', 'São Paulo', 'SP', '2024-03-25'),
('Fábio Nunes', 'fabio.nunes@email.com', 'Salvador', 'BA', '2024-04-10'),
('Giovana Reis', 'giovana.reis@email.com', 'Recife', 'PE', '2024-05-02');

-- Consultar todos os clientes
SELECT * FROM tb_clientes;

-- Consultar nome e cidade
SELECT nome, cidade FROM tb_clientes;

-- Consultar clientes do estado de Pernambuco
SELECT nome, cidade FROM tb_clientes WHERE estado = 'PE';

-- Ordenar cidades em ordem crescente
SELECT * FROM tb_clientes ORDER BY cidade;

-- Ordenar cidades em ordem decrescente
SELECT * FROM tb_clientes ORDER BY cidade DESC;

-- Atualizar o e-mail de um cliente
UPDATE tb_clientes
SET email = 'bruno.lima@email.com'
WHERE id_cliente = 2;

-- Excluir um cliente
DELETE FROM tb_clientes
WHERE id_cliente = 2;

