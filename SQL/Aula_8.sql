USE db_vendas;
SELECT
    nome,
    email,
    telefone,
    data_cadastro
FROM dim_cliente
LIMIT 10;

SELECT
    nome_produto,
    categoria,
    preco_lista
FROM dim_produto
LIMIT 10;

DESCRIBE dim_cliente;
DEscribe dim_produto;

-- Padronização de nomes em minúsculas e maiúsculas na dim_cliente (primeiros 10 registos)
SELECT
    nome,
    LOWER(nome) AS nome_minusculo,
    UPPER(nome) AS nome_maiusculo
FROM dim_cliente
LIMIT 10;

-- Identificação e remoção de espaços extras no início/fim de nome na dim_cliente (primeiros 10 registos)
SELECT
    CONCAT('[', nome, ']') AS antes,
    CONCAT('[', TRIM(nome), ']') AS depois
FROM dim_cliente
WHERE nome <> TRIM(nome)
LIMIT 10;

-- Extração dos primeiros 8 caracteres e dos 5 últimos caracteres de nome_produto (primeiros 10 registos)
SELECT
    nome_produto,
    LEFT(nome_produto, 8) AS codigo,
    RIGHT(nome_produto, 5) AS ultimos_5
FROM dim_produto
LIMIT 10;

-- Localização do primeiro espaço e extração do nome do produto sem o código inicial (primeiros 10 registos)
SELECT
    nome_produto,
    POSITION(' ' IN nome_produto) AS posica_espaco,
    SUBSTRING(nome_produto, 10) AS nome_sem_codigo
FROM dim_produto
LIMIT 10;

-- Top 100 produtos com maior preço de lista na dim_produto
SELECT
    nome_produto,
    preco_lista
FROM dim_produto
ORDER BY preco_lista DESC
LIMIT 100;

-- Top 100 produtos com maior preço formatado como DECIMAL(10, 2) na dim_produto
SELECT
    nome_produto,
    CAST(preco_lista AS DECIMAL(10, 2)) AS preco
FROM dim_produto
ORDER BY preco DESC
LIMIT 100;

-- Conversão de data_cadastro para o tipo DATE na dim_cliente (primeiros 3 registos)
SELECT
    data_cadastro,
    CAST(data_cadastro AS DATE) AS cadastro_como_data
FROM dim_cliente
LIMIT 3;

-- Cálculo de data/hora atual, data atual e dias desde a venda na fato_vendas (primeiros 10 registros)
SELECT
    data_venda,
    NOW() AS agora,
    CURDATE() AS hoje,
    DATEDIFF(CURDATE(), data_venda) AS dias_desde_a_venda
FROM fato_vendas
LIMIT 10;

-- Extração de ano, mês e dia a partir de data_venda na fato_vendas (primeiros 10 registros)
SELECT
    data_venda,
    YEAR(data_venda) AS ano,
    MONTH(data_venda) AS mes,
    DAY(data_venda) AS dia
FROM fato_vendas
LIMIT 10;

-- Formatação de data_venda no padrão brasileiro (dd/mm/aaaa) na fato_vendas (primeiros 10 registros)
SELECT
    data_venda,
    DATE_FORMAT(data_venda, '%d/%m/%Y') AS data_brasileira
FROM fato_vendas
LIMIT 10;

-- Formatação numérica de valor_total com 2 casas decimais na fato_vendas (primeiros 5 registros)
SELECT
    valor_total,
    FORMAT(valor_total, 2) AS valor_formatado
FROM fato_vendas
LIMIT 5;

-- Desabilita o modo de atualização segura na sessão atual do MySQL
SET SQL_SAFE_UPDATES = 0;

-- Criação de tabelas de backup para dim_produto e dim_cliente
CREATE TABLE dim_produto_bkp AS
SELECT *
FROM dim_produto;

CREATE TABLE dim_cliente_bkp AS
SELECT *
FROM dim_cliente;

-- Anonimização de nomes e e-mails em dim_cliente e conferência dos 10 primeiros registros
UPDATE dim_cliente
SET nome = CONCAT('Cliente ', id_cliente);

UPDATE dim_cliente
SET email = CONCAT('cliente_', id_cliente, '@cliente.com.br');

SELECT *
FROM dim_cliente
LIMIT 10;

-- 1. Consulta geral da tabela dim_cliente
SELECT *
FROM dim_cliente;

-- 2. Prévia da formatação de telefones que começam com '(' (5 primeiros registros)
SELECT
    telefone,
    CONCAT(
        SUBSTRING(telefone, 2, 2),
        SUBSTRING(telefone, 6, 5),
        RIGHT(telefone, 4)
    ) AS como_ficara
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;

-- 3. Verifica o comprimento (em caracteres) dos telefones que começam com '(' (5 primeiros registros)
SELECT CHAR_LENGTH(telefone)
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;

-- 4. Atualiza os telefones que começam com '(' removendo a formatação
UPDATE dim_cliente
SET telefone = CONCAT(
    SUBSTRING(telefone, 2, 2),
    SUBSTRING(telefone, 6, 5),
    RIGHT(telefone, 4)
)
WHERE telefone LIKE '(%';

-- 5. Exibe a estrutura das colunas da tabela dim_cliente
DESCRIBE dim_cliente;

-- 6. Altera data_cadastro para DATE com restrição NOT NULL
ALTER TABLE dim_cliente
MODIFY data_cadastro DATE NOT NULL;

-- 7. Conta ocorrências de categoria respeitando maiúsculas/minúsculas (case-sensitive)
SELECT
    categoria COLLATE utf8mb4_bin AS categoria_gravada,
    COUNT(*) AS qtd
FROM dim_produto
GROUP BY categoria COLLATE utf8mb4_bin
ORDER BY categoria_gravada;

-- 8. Padroniza a capitalização de categoria em dim_produto com CASE
UPDATE dim_produto
SET categoria = CASE categoria
                  WHEN 'Beleza'             THEN 'Beleza'
                  WHEN 'Casa e Decoração'   THEN 'Casa e Decoração'
                  WHEN 'Eletrônicos'        THEN 'Eletrônicos'
                  WHEN 'Esportes'           THEN 'Esportes'
                  WHEN 'Livros e Papelaria' THEN 'Livros e Papelaria'
                  WHEN 'Moda'               THEN 'Moda'
                  ELSE categoria
                END;

-- Separa dinamicamente o código inicial e o nome do produto a partir do primeiro espaço em branco (5 primeiros registros)
SELECT
    LEFT(nome_produto, POSITION(' ' IN nome_produto) - 1)   AS codigo,
    SUBSTRING(nome_produto, POSITION(' ' IN nome_produto) + 1) AS nome
FROM dim_produto
LIMIT 5;

DESCRIBE dim_produto;

-- Adiciona a coluna codigo_produto logo após id_produto na tabela dim_produto
ALTER TABLE dim_produto
ADD COLUMN codigo_produto VARCHAR(10) AFTER id_produto;

-- Preenche codigo_produto extraindo o prefixo antes do primeiro espaço em nome_produto
UPDATE dim_produto
SET codigo_produto = LEFT(nome_produto, POSITION(' ' IN nome_produto) - 1);

-- Remove o código inicial e o espaço seguinte de nome_produto, mantendo apenas o nome do produto
UPDATE dim_produto
SET nome_produto = SUBSTRING(nome_produto, POSITION(' ' IN nome_produto) + 1);

-- Adiciona codigo_produto, preenche com o prefixo, limpa nome_produto e aplica restrições NOT NULL e UNIQUE
ALTER TABLE dim_produto
ADD COLUMN codigo_produto VARCHAR(10) AFTER id_produto;

UPDATE dim_produto
SET codigo_produto = LEFT(nome_produto, POSITION(' ' IN nome_produto) - 1);

UPDATE dim_produto
SET nome_produto = SUBSTRING(nome_produto, POSITION(' ' IN nome_produto) + 1);

ALTER TABLE dim_produto
MODIFY codigo_produto VARCHAR(10) NOT NULL UNIQUE;

-- Altera preco_lista em dim_produto para DECIMAL(10, 2) obrigatório (sem valores nulos)
ALTER TABLE dim_produto
MODIFY preco_lista DECIMAL(10, 2) NOT NULL;

-- Insere um registro padrão ("desconhecido/não identificado") com id_cliente = -1 em dim_cliente
INSERT INTO dim_cliente
       (id_cliente, nome, email, telefone, genero, data_nascimento, cidade, estado, data_cadastro)
VALUES (-1, 'Cliente não identificado', 'nao.informado@semcadastro.com', '00000000000',
        'Não informado', '1900-01-01', 'Não informado', 'NA', '1900-01-01');
-- Associa vendas sem cliente (id_cliente NULL) ao registro padrão -1 em dim_cliente
UPDATE fato_vendas
SET id_cliente = -1
WHERE id_cliente IS NULL;

-- 1. Confere as linhas de fato_vendas que passaram a ter id_cliente = -1
SELECT * FROM fato_vendas
WHERE id_cliente = -1;

-- 2. Altera id_cliente em fato_vendas para INT obrigatório (sem aceitar NULL)
ALTER TABLE fato_vendas
MODIFY id_cliente INT NOT NULL;

-- Mostra a estrutura das colunas, tipos de dados, restrições de NULL, chaves e valores padrão de fato_vendas
DESCRIBE fato_vendas;


















