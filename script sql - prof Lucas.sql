CREATE SCHEMA 
--Cria um banco de dados--
CREATE DATA BASE
--Cria o ambiente principal do banco de dados--
CREATE TABLE
--Cria nova tabela--
ALTER TABLE
--altera a estrutura da tabela existente--
DROP TABLE
--exclui uma tabela inteira e seus dados--
DROP DATA BASE
--exclui um banco de dados completo--
AUTO INCREMENT
--serve para numerar automaticamente--
SELECT *FROM
--consulta os dados armazenados--
INSERT INTO 
--adiciona novos registros--
UPDATE tabela SET coluna=valor WHERE condição
--atualiza registros existentes--
DELETE FROM tabela WHERE condição
--remove registros específicos de uma tabela--
SHOW DATABASES
--lista todos os bancos de dados do servidor--
SHOW TABLES
--lista as tabelas do banco de dados selecionado--
DESCRIBE TABLES
--mostra a estrutura das coluns de uma tabela--
MODIFY COLUMN
--altera apenas a definição sem mudar o nome--
CHANGE COLUMN
--permite renomear a coluna--
ADD
--para adicionar nova coluna, restrição, chaves--
PRIMARY KEY
--chave primária--
FOREIGN KEY
--chave estrangeira--
CHANGE COLUMN
--permite renomear a coluna--
DESCRIBE 
--exibe a estrutura de uma tabela--
USE
--seleciona ou alter o banco de dados ativo--
NOT NULL
--é uma restrição que exige que uma coluna tenha um valor preechido, impedindo a ausência de dado em cada registro--
DATE TIME
--para armazenar data e hor juntas em um único campo--
BETWEEN 
--é um usado pra filtrar registros dentro de um intervalo de valores--

SELECT * FROM enderecos;

WHERE bairro = "Sao Jose" AND estado = "PE"
;

SELECT * FROM enderecos
WHERE bairro = "Sao Jose" AND estado = "PE";

-- OR, AND BETWEEN

SELECT * FROM enderecos
WHERE estado = "SP" OR 
estado = "RJ" OR 
estado = "MG" OR 
estado = "ES"
ORDER BY estado;

/*Buscar nome específico na tabela cliente*/
SELECT nome FROM clientes
WHERE nome ="maria";

/*Quais clientes estão pagando mais de
R$500.00 em ordem crescente e o id*/
SELECT preco_total, hospedagem_id
FROM alugueis
WHERE preco_total >= 500
ORDER BY preco_total ASC;

/*Qual o ticket médio das pessoas na
plataforma*/
SELECT * FROM alugueis;
-- AVG( ): média 
SELECT cliente_id, AVG(preco_total) 
AS ticket_medio
FROM alugueis 
GROUP BY cliente_id;

/*Quais dias tem maiores quantidades reservas*/
SELECT cliente_id, AVG(datediff(data_fim,data_inicio)) 
AS media_dias_estadias 
FROM alugueis
GROUP BY cliente_id
ORDER BY media_dias_estadias DESC;


/*Exibir os 10 proprietários com muitas 
propriedades ativas*/
SELECT * FROM proprietarios;
SELECT * FROM hospedagens
WHERE ativo = 1; 
/**/
#
-- Selecionar os nomes dos proprietários
SELECT p.nome AS nome_proprietario
FROM proprietarios p;

-- Contar quantas hospedagens cada proprietário tem
SELECT COUNT(h.hospedagem_id) AS total_hosp_atv
FROM hospedagens h;

-- Juntando as duas consultas
SELECT p.nome AS nome_proprietario,
COUNT(h.hospedagem_id) AS total_hosp_atv
FROM proprietarios p
JOIN hospedagens h 
ON p.proprietario_id = h.proprietario_id
WHERE h.ativo = 1
GROUP BY p.nome
ORDER BY total_hosp_atv DESC
LIMIT 10;

SELECT p.nome AS nome_proprietario,
COUNT(h.hospedagem_id) AS total_hosp_atv
FROM hospedagens h
JOIN proprietarios p 
ON p.proprietario_id = h.proprietario_id
WHERE h.ativo = 1
GROUP BY p.nome
ORDER BY total_hosp_atv DESC
LIMIT 10;

/*Encontrar as propriedades inativas 
para entender por que 
estão com propriedades sem atividade*/
SELECT p.nome AS nome_proprietario,
COUNT(h.hospedagem_id) AS total_hosp_atv
FROM hospedagens h JOIN proprietarios p 
ON p.proprietario_id = h.proprietario_id
WHERE h.ativo = 0
GROUP BY p.nome
ORDER BY total_hosp_atv DESC
LIMIT 10;

/*Consulte os meses com maior e menor demanda
de aluguéis*/
SELECT YEAR(data_inicio) AS ano,
MONTH(data_inicio) AS mes,
COUNT(*) total_alugueis
FROM alugueis
GROUP BY ano, mes
ORDER BY total_alugueis desc;
REFERENCE