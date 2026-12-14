-- Projeto acadêmico - Banco de dados Loja (MySQL Workbench)
CREATE DATABASE Loja;
USE Loja;

CREATE TABLE Estado (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    uf CHAR(2) NOT NULL
);

CREATE TABLE Municipio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    estado_id INT,
    FOREIGN KEY (estado_id) REFERENCES Estado(id)
);

CREATE TABLE Cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    municipio_id INT,
    FOREIGN KEY (municipio_id) REFERENCES Municipio(id)
);

CREATE TABLE Produto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);

CREATE TABLE Venda (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    produto_id INT,
    quantidade INT NOT NULL,
    data_venda DATE,
    FOREIGN KEY (cliente_id) REFERENCES Cliente(id),
    FOREIGN KEY (produto_id) REFERENCES Produto(id)
);

CREATE TABLE ContaReceber (
    id INT AUTO_INCREMENT PRIMARY KEY,
    venda_id INT,
    valor DECIMAL(10,2) NOT NULL,
    situacao ENUM('Aberta', 'Paga', 'Vencida') DEFAULT 'Aberta',
    FOREIGN KEY (venda_id) REFERENCES Venda(id)
);

INSERT INTO Estado (nome, uf) VALUES ('Minas Gerais', 'MG');
INSERT INTO Municipio (nome, estado_id) VALUES ('Belo Horizonte', 1);
INSERT INTO Cliente (nome, municipio_id) VALUES ('Cliente Exemplo', 1);
INSERT INTO Produto (descricao, preco) VALUES ('Produto Exemplo', 99.90);
INSERT INTO Venda (cliente_id, produto_id, quantidade, data_venda) VALUES (1, 1, 2, '2025-01-15');
INSERT INTO ContaReceber (venda_id, valor) VALUES (1, 199.80);

CREATE VIEW vw_vendas_clientes AS
SELECT c.nome AS cliente, p.descricao AS produto, v.quantidade, v.data_venda
FROM Venda v
JOIN Cliente c ON c.id = v.cliente_id
JOIN Produto p ON p.id = v.produto_id;

SELECT * FROM vw_vendas_clientes;
