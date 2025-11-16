-- 1. Criação do banco de dados
CREATE DATABASE db_compra_produto;

-- Conecte-se ao banco antes de executar os próximos comandos
\c db_compra_produto;

-- 2. Criação das tabelas
CREATE TABLE Cliente (
    Id_Cliente SERIAL PRIMARY KEY,
    Nome VARCHAR(80),
    CPF CHAR(11),
    DT_Nasc DATE,
    Email VARCHAR(80),
    Sexo CHAR(1),
    Telefone VARCHAR(50),
    CEP CHAR(8),
    Endereco VARCHAR(80)
);

CREATE TABLE Atendente (
    Id_Atendente SERIAL PRIMARY KEY,
    Nome VARCHAR(80),
    Matricula CHAR(11),
    CPF CHAR(11),
    RG CHAR(8),
    PIS CHAR(11),
    Telefone VARCHAR(50),
    Email VARCHAR(80),
    Endereco VARCHAR(80),
    CEP CHAR(8)
);

CREATE TABLE Produto (
    Id_Produto SERIAL PRIMARY KEY,
    Valor_unitario NUMERIC(7,2),
    Marca VARCHAR(20),
    Descricao VARCHAR(300)
);

CREATE TABLE Compra (
    Id_Compra SERIAL PRIMARY KEY,
    Id_Cliente INTEGER REFERENCES Cliente(Id_Cliente),
    Id_Atendente INTEGER REFERENCES Atendente(Id_Atendente),
    Hora_Pagamento TIMESTAMP,
    Forma_Pagamento VARCHAR(20),
    DT_Compra DATE,
    VL_Total NUMERIC(10,2)
);

CREATE TABLE Compra_Produto (
    Id_Compra INTEGER REFERENCES Compra(Id_Compra),
    Id_Produto INTEGER REFERENCES Produto(Id_Produto),
    Quantidade_Produto INTEGER,
    VL_Parcial NUMERIC(10,2),
    PRIMARY KEY (Id_Compra, Id_Produto)
);
-- Inserindo Clientes
INSERT INTO Cliente (Nome, CPF, DT_Nasc, Email, Sexo, Telefone, CEP, Endereco)
VALUES 
('Maria Silva', '12345678901', '1990-05-10', 'maria@gmail.com', 'F', '11988887777', '04567000', 'Rua A, 100'),
('João Pereira', '98765432100', '1985-03-22', 'joao@gmail.com', 'M', '11977776666', '04568000', 'Rua B, 200'),
('Ana Souza', '11122233344', '1992-11-12', 'ana@gmail.com', 'F', '11966665555', '04569000', 'Rua C, 300');

-- Inserindo Atendentes
INSERT INTO Atendente (Nome, Matricula, CPF, RG, PIS, Telefone, Email, Endereco, CEP)
VALUES 
('Carlos Mendes', 'A001', '22233344455', '12345678', '98765432100', '11955554444', 'carlos@loja.com', 'Rua D, 400', '04570000'),
('Fernanda Lima', 'A002', '33344455566', '23456789', '87654321000', '11944443333', 'fernanda@loja.com', 'Rua E, 500', '04571000'),
('Rafael Costa', 'A003', '44455566677', '34567890', '76543210000', '11933332222', 'rafael@loja.com', 'Rua F, 600', '04572000');

-- Inserindo Produtos
INSERT INTO Produto (Valor_unitario, Marca, Descricao)
VALUES 
(50.00, 'Nike', 'Camiseta esportiva'),
(120.00, 'Adidas', 'Tênis de corrida'),
(80.00, 'Puma', 'Shorts esportivo');

-- Inserindo Compras
INSERT INTO Compra (Id_Cliente, Id_Atendente, Hora_Pagamento, Forma_Pagamento, DT_Compra, VL_Total)
VALUES
(1, 1, '2025-11-01 14:30:00', 'Cartão', '2025-11-01', 170.00),
(2, 2, '2025-10-25 10:15:00', 'Pix', '2025-10-25', 50.00),
(3, 3, '2025-11-05 16:45:00', 'Dinheiro', '2025-11-05', 200.00);

-- Inserindo Compra_Produto
INSERT INTO Compra_Produto (Id_Compra, Id_Produto, Quantidade_Produto, VL_Parcial)
VALUES
(1, 1, 1, 50.00),
(1, 2, 1, 120.00),
(2, 1, 1, 50.00),
(3, 2, 1, 120.00),
(3, 3, 1, 80.00);

-- 1. Nome do cliente, nome do atendente e valor total de cada compra
SELECT c.Nome AS Cliente, a.Nome AS Atendente, co.VL_Total AS Valor_Total
FROM Compra co
JOIN Cliente c ON co.Id_Cliente = c.Id_Cliente
JOIN Atendente a ON co.Id_Atendente = a.Id_Atendente;

-- 2. Produtos vendidos, quantidade e valor parcial por compra
SELECT cp.Id_Compra, p.Descricao AS Produto, cp.Quantidade_Produto, cp.VL_Parcial
FROM Compra_Produto cp
JOIN Produto p ON cp.Id_Produto = p.Id_Produto;

-- 3. Compras realizadas após 01/10/2025
SELECT * FROM Compra
WHERE DT_Compra > '2025-10-01';

-- 4. Clientes que realizaram mais de uma compra
SELECT c.Nome, COUNT(co.Id_Compra) AS Total_Compras
FROM Cliente c
JOIN Compra co ON c.Id_Cliente = co.Id_Cliente
GROUP BY c.Nome
HAVING COUNT(co.Id_Compra) > 1;

-- 1. Adicionar nova coluna Estoque na tabela Produto
ALTER TABLE Produto ADD COLUMN Estoque INTEGER;

-- 2. Atualizar estoque de todos os produtos para 100
UPDATE Produto SET Estoque = 100;

-- 3. Atualizar o e-mail da cliente Maria Silva
UPDATE Cliente 
SET Email = 'maria.silva@novoemail.com'
WHERE Nome = 'Maria Silva';

-- 1. Calcular o total geral de vendas
SELECT SUM(VL_Total) AS Total_Geral_Vendas
FROM Compra;

-- 2. Mostrar o produto mais caro e seu valor
SELECT Descricao, Valor_unitario
FROM Produto
ORDER BY Valor_unitario DESC
LIMIT 1;

-- 3. Exibir todos os atendentes e o número de vendas registradas por cada um
SELECT a.Nome AS Atendente, COUNT(c.Id_Compra) AS Numero_Vendas
FROM Atendente a
LEFT JOIN Compra c ON a.Id_Atendente = c.Id_Atendente
GROUP BY a.Nome
ORDER BY Numero_Vendas DESC;



