

-- ======================================================
-- Projeto: Banco de Dados Ecommerce
-- Desafio DIO - Modelagem e Implementação SQL
-- Autor: Everson Pereira
-- Banco: MySQL
-- ======================================================

DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;

-- ======================================================
-- CRIAÇÃO DAS TABELAS
-- ======================================================

-- =====================================
-- CLIENTE
-- =====================================

CREATE TABLE Cliente (
	idCliente INT PRIMARY KEY AUTO_INCREMENT,
	nome VARCHAR(45) NOT NULL
);


CREATE TABLE ClientePF (
	idCliente INT PRIMARY KEY,
	CPF VARCHAR(11) UNIQUE NOT NULL,
	dataNascimento DATE,

	CONSTRAINT fk_cliente_pf
	FOREIGN KEY(idCliente)
	REFERENCES Cliente(idCliente)
);


CREATE TABLE ClientePJ (
	idCliente INT PRIMARY KEY,
	CNPJ VARCHAR(14) UNIQUE NOT NULL,
	razaoSocial VARCHAR(45),

	CONSTRAINT fk_cliente_pj
	FOREIGN KEY(idCliente)
	REFERENCES Cliente(idCliente)
);


-- =====================================
-- PRODUTO
-- =====================================

CREATE TABLE Produto (
	idProduto INT PRIMARY KEY AUTO_INCREMENT,
	Categoria VARCHAR(45),
	Descricao VARCHAR(45),
	Valor DECIMAL(10,2)
);


-- =====================================
-- FORNECEDOR
-- =====================================

CREATE TABLE Fornecedor (
	idFornecedor INT PRIMARY KEY AUTO_INCREMENT,
	RazaoSocial VARCHAR(45) NOT NULL,
	CNPJ VARCHAR(14) UNIQUE NOT NULL
);


-- =====================================
-- ESTOQUE
-- =====================================

CREATE TABLE Estoque (
	idEstoque INT PRIMARY KEY AUTO_INCREMENT,
	localizacao VARCHAR(45)
);


-- =====================================
-- TERCEIRO VENDEDOR
-- =====================================

CREATE TABLE TerceiroVendedor (
	idTerceiroVendedor INT PRIMARY KEY AUTO_INCREMENT,
	RazaoSocial VARCHAR(45),
	CNPJ VARCHAR(14) UNIQUE,
	localizacao VARCHAR(45)
);

-- =====================================
-- PEDIDO
-- =====================================

CREATE TABLE Pedido (

	idPedido INT PRIMARY KEY AUTO_INCREMENT,
	Status_do_Pedido VARCHAR(45),
	Descricao VARCHAR(45),
	Frete DECIMAL(10,2),

	idCliente INT,

	CONSTRAINT fk_pedido_cliente
	FOREIGN KEY(idCliente)
	REFERENCES Cliente(idCliente)
);


-- =====================================
-- PAGAMENTO
-- =====================================

CREATE TABLE Pagamento (

	idPagamento INT PRIMARY KEY AUTO_INCREMENT,
	TipoPagamento VARCHAR(45),
	LimiteDisponivel DECIMAL(10,2),

	idPedido INT,

	CONSTRAINT fk_pagamento_pedido
	FOREIGN KEY(idPedido)
	REFERENCES Pedido(idPedido)
);


-- =====================================
-- ENTREGA
-- =====================================

CREATE TABLE Entrega (

	idEntrega INT PRIMARY KEY AUTO_INCREMENT,
	statusEntrega VARCHAR(45),
	codigoRastreio VARCHAR(45) UNIQUE,
	dataEntrega DATETIME,

	idPedido INT,

	CONSTRAINT fk_entrega_pedido
	FOREIGN KEY(idPedido)
	REFERENCES Pedido(idPedido)
);

-- =====================================
-- PRODUTO X PEDIDO
-- =====================================

CREATE TABLE relacaoProduto_Pedido (

	produto_idProduto INT,
	pedido_idPedido INT,

	PRIMARY KEY(produto_idProduto, pedido_idPedido),

	CONSTRAINT fk_relacao_produto
	FOREIGN KEY(produto_idProduto)
	REFERENCES Produto(idProduto),

	CONSTRAINT fk_relacao_pedido
	FOREIGN KEY(pedido_idPedido)
	REFERENCES Pedido(idPedido)
);


-- =====================================
-- PRODUTO X ESTOQUE
-- =====================================

CREATE TABLE produto_has_estoque (

	produto_idProduto INT,
	estoque_idEstoque INT,
	Quantidade INT,

	PRIMARY KEY(produto_idProduto, estoque_idEstoque),

	CONSTRAINT fk_produto_estoque_produto
	FOREIGN KEY(produto_idProduto)
	REFERENCES Produto(idProduto),

	CONSTRAINT fk_produto_estoque_estoque
	FOREIGN KEY(estoque_idEstoque)
	REFERENCES Estoque(idEstoque)
);


-- =====================================
-- PRODUTO X FORNECEDOR
-- =====================================

CREATE TABLE DisponibilizandoUmProduto (

	fornecedor_idFornecedor INT,
	produto_idProduto INT,

	PRIMARY KEY(fornecedor_idFornecedor, produto_idProduto),

	CONSTRAINT fk_fornecedor_produto_fornecedor
	FOREIGN KEY(fornecedor_idFornecedor)
	REFERENCES Fornecedor(idFornecedor),

	CONSTRAINT fk_fornecedor_produto_produto
	FOREIGN KEY(produto_idProduto)
	REFERENCES Produto(idProduto)
);


-- =====================================
-- PRODUTO X VENDEDOR
-- =====================================

CREATE TABLE ProdutoVendedor (

	idProduto INT,
	idTerceiroVendedor INT,
	Quantidade INT,

	PRIMARY KEY(idProduto,idTerceiroVendedor),

	CONSTRAINT fk_produto_vendedor_produto
	FOREIGN KEY(idProduto)
	REFERENCES Produto(idProduto),

	CONSTRAINT fk_produto_vendedor_vendedor
	FOREIGN KEY(idTerceiroVendedor)
	REFERENCES TerceiroVendedor(idTerceiroVendedor)
);



-- ======================================================
-- INSERÇÃO DE DADOS PARA TESTES
-- ======================================================

INSERT INTO Cliente (nome)
VALUES
('Carlos Silva'),
('Loja Tech Brasil'),
('Ana Souza');

INSERT INTO Pedido
(Status_do_Pedido, Descricao, Frete, idCliente)
VALUES
('Confirmado','Compra teclado mecanico',30.00,1);

INSERT INTO Produto
(Categoria, Descricao, Valor)
VALUES
('Eletronico','Notebook Dell',3500),
('Informatica','Mouse Gamer',150),
('Celular','Smartphone Samsung',2200);

INSERT INTO Pedido
(Status_do_Pedido, Descricao, Frete, idCliente)
VALUES
('Confirmado','Compra notebook',50,1),
('Enviado','Compra mouse gamer',25,3),
('Processando','Compra smartphone',35,2);

INSERT INTO relacaoProduto_Pedido
(produto_idProduto, pedido_idPedido)
VALUES
(1,1),
(2,2),
(3,3);

INSERT INTO Fornecedor
(RazaoSocial, CNPJ)
VALUES
('Tech Distribuidora','11111111000111'),
('Info Brasil Atacado','22222222000122');



INSERT INTO DisponibilizandoUmProduto
(fornecedor_idFornecedor, produto_idProduto)
VALUES
(1,1),
(1,2),
(2,3);



INSERT INTO Estoque
(localizacao)
VALUES
('Porto Alegre'),
('Sao Paulo');

INSERT INTO produto_has_estoque
(produto_idProduto, estoque_idEstoque, Quantidade)
VALUES
(1,1,20),
(2,1,50),
(3,2,15);

INSERT INTO TerceiroVendedor
(RazaoSocial, CNPJ, localizacao)
VALUES
('Loja Parceira Sul','33333333000133','Porto Alegre'),
('Mega Store Online','44444444000144','Curitiba');

INSERT INTO ProdutoVendedor
(idProduto,idTerceiroVendedor,Quantidade)
VALUES
(1,1,5),
(2,1,10),
(3,2,8);

SELECT
	p.Descricao AS Produto,
	f.RazaoSocial AS Fornecedor

FROM Produto p

JOIN DisponibilizandoUmProduto df
ON p.idProduto = df.produto_idProduto

JOIN Fornecedor f
ON df.fornecedor_idFornecedor = f.idFornecedor;

INSERT INTO Pagamento
(TipoPagamento, LimiteDisponivel, idPedido)
VALUES
('Cartao credito',5000.00,1),
('PIX',0.00,2),
('Boleto',0.00,3);

SELECT * FROM Pagamento;

INSERT INTO Entrega
(statusEntrega,codigoRastreio,dataEntrega,idPedido)
VALUES
('Em transporte','BR123456','2026-06-20 10:00:00',1),
('Entregue','BR654321','2026-06-18 15:30:00',2),
('Preparando envio','BR999888',NULL,3);


/* ===========================================================
   CONSULTAS PARA ANÁLISE DO NEGÓCIO
   Estas consultas simulam perguntas que poderiam ser feitas
   por gestores de um sistema de comércio eletrônico.
   ===========================================================




/* ===========================================================
   PERGUNTA:
   Quais pedidos já foram enviados aos clientes?

   Objetivo:
   Permitir o acompanhamento do fluxo logístico dos pedidos.
   =========================================================== */

SELECT
idPedido,
Status_do_Pedido,
Frete
FROM Pedido
WHERE Status_do_Pedido='Enviado';

-- Valor total dos produtos em estoque

SELECT
	p.Descricao AS Produto,
	pe.Quantidade,
	p.Valor,
	(p.Valor * pe.Quantidade) AS Total

FROM Produto p

JOIN produto_has_estoque pe
ON p.idProduto = pe.produto_idProduto;


/* ===========================================================
   PERGUNTA 3
   Quais produtos estão cadastrados do maior para o menor valor?

   Objetivo:
   Identificar produtos premium e apoiar análises comerciais
   sobre precificação.
   =========================================================== */


SELECT
Descricao,
Valor

FROM Produto

ORDER BY Valor DESC;


/* ===========================================================
   PERGUNTA:
   Quais clientes realizaram o maior número de pedidos?

   Objetivo:
   Identificar os clientes mais ativos para apoiar ações de
   fidelização e campanhas promocionais.
   =========================================================== */

SELECT
	c.nome AS Cliente,
	COUNT(p.idPedido) AS TotalPedidos

FROM Cliente c

JOIN Pedido p
ON c.idCliente = p.idCliente

GROUP BY c.nome;


/* ===========================================================
   PERGUNTA:
   Quais clientes realizaram mais de um pedido?

   Objetivo:
   Identificar clientes recorrentes e potenciais consumidores
   fidelizados.
   =========================================================== */

SELECT
	c.nome AS Cliente,
	COUNT(p.idPedido) AS TotalPedidos

FROM Cliente c

JOIN Pedido p
ON c.idCliente = p.idCliente

GROUP BY c.nome

HAVING COUNT(p.idPedido) > 1;


/* ===========================================================
   PERGUNTA:
   Como visualizar todas as informações de um pedido em uma
   única consulta?

   Objetivo:
   Integrar informações de clientes, produtos, pagamentos e
   entregas em um único relatório gerencial.
   =========================================================== */
   
SELECT
	c.nome AS Cliente,
	pr.Descricao AS Produto,
	pg.TipoPagamento AS Pagamento,
	e.statusEntrega AS Entrega

FROM Cliente c

JOIN Pedido pe
ON c.idCliente = pe.idCliente

JOIN relacaoProduto_Pedido rp
ON pe.idPedido = rp.pedido_idPedido

JOIN Produto pr
ON rp.produto_idProduto = pr.idProduto

JOIN Pagamento pg
ON pe.idPedido = pg.idPedido

JOIN Entrega e
ON pe.idPedido = e.idPedido;

/* ===========================================================
   FIM DAS CONSULTAS

   A próxima seção apresenta índices criados para otimizar
   o desempenho das consultas mais frequentes do sistema.
   =========================================================== */
   
   /* ===========================================================
   OTIMIZAÇÃO DAS CONSULTAS COM ÍNDICES

   Os índices abaixo foram definidos com base nas consultas
   mais frequentes de um sistema de comércio eletrônico,
   buscando reduzir o tempo de resposta em operações de
   pesquisa, agrupamento e relacionamento entre tabelas.
   =========================================================== */

/* ===========================================================
   ÍNDICE 1
   Consulta:
   Quais clientes realizaram o maior número de pedidos?

   Justificativa:
   Otimiza consultas que relacionam clientes aos pedidos,
   reduzindo o tempo de resposta em operações de JOIN e
   agrupamentos por cliente.
   =========================================================== */

/* ===========================================================
   ÍNDICE 1

   Consulta:
   Quais clientes realizaram o maior número de pedidos?

   Objetivo:
   Otimizar o relacionamento entre Cliente e Pedido nas
   consultas de histórico e estatísticas de compras.
   =========================================================== */
DROP PROCEDURE IF EXISTS sp_gerenciar_cliente;
CREATE INDEX idx_pedido_cliente
ON Pedido(idCliente);


/* ===========================================================
   ÍNDICE 2

   Consulta:
   Quais produtos possuem maior volume de vendas?

   Objetivo:
   Otimizar consultas estatísticas realizadas sobre os
   produtos vendidos.
   =========================================================== */

CREATE INDEX idx_relacao_produto
ON RelacaoProduto_Pedido(produto_idProduto);


/* ===========================================================
   ÍNDICE 3

   Consulta:
   Quais fornecedores disponibilizam mais produtos?

   Objetivo:
   Melhorar o desempenho das consultas entre fornecedores e
   produtos disponibilizados.
   =========================================================== */

CREATE INDEX idx_disponibilidade_fornecedor
ON DisponibilizandoUmProduto(fornecedor_idFornecedor);


/* ===========================================================
   ÍNDICE 4

   Consulta:
   Quais pedidos já foram enviados aos clientes?

   Objetivo:
   Acelerar pesquisas realizadas pelo status do pedido.
   =========================================================== */

CREATE INDEX idx_status_pedido
ON Pedido(Status_do_Pedido);


/* ===========================================================
   OBSERVAÇÃO

   Foram criados apenas os índices considerados relevantes
   para as consultas mais frequentes do sistema.

   A criação excessiva de índices pode aumentar o custo das
   operações de INSERT, UPDATE e DELETE. Por esse motivo,
   optou-se por indexar apenas colunas estratégicas para
   consultas e relacionamentos entre tabelas.

   =========================================================== */
   
   
   /* ===========================================================
   PROCEDURE PARA MANIPULAÇÃO DE DADOS

   Esta procedure centraliza operações de inserção,
   atualização, exclusão e consulta utilizando uma variável
   de controle, simulando uma rotina administrativa de um
   sistema de comércio eletrônico.

   =========================================================== */
   
   /* ===========================================================
   PROCEDURE DE GERENCIAMENTO DE CLIENTES

   Objetivo:
   Centralizar operações de inserção, atualização,
   exclusão e consulta utilizando uma variável de controle.

   Operações:
   1 = INSERT
   2 = UPDATE
   3 = DELETE
   4 = SELECT
   =========================================================== */

DELIMITER $$


DROP PROCEDURE IF EXISTS sp_gerenciar_cliente $$


CREATE PROCEDURE sp_gerenciar_cliente(

    IN p_operacao INT,
    IN p_idCliente INT,
    IN p_nome VARCHAR(45)

)

BEGIN

    IF p_operacao = 1 THEN

        INSERT INTO Cliente(nome)
        VALUES(p_nome);

    ELSEIF p_operacao = 2 THEN

        UPDATE Cliente
        SET nome = p_nome
        WHERE idCliente = p_idCliente;

    ELSEIF p_operacao = 3 THEN

        DELETE FROM Cliente
        WHERE idCliente = p_idCliente;

   ELSEIF p_operacao = 4 THEN

    SELECT
        idCliente,
        nome
    FROM Cliente
    ORDER BY nome;

    ELSE

        SELECT 'Operação inválida!' AS Mensagem;

    END IF;

END $$

DELIMITER ;


/* ===========================================================
   TESTES DA PROCEDURE
   =========================================================== */
   /* Os comandos abaixo demonstram exemplos de utilização da procedure.
   Execute-os individualmente durante os testes. */
   
   CALL sp_gerenciar_cliente(
1,
NULL,
'Cliente Teste'
);


CALL sp_gerenciar_cliente(
2,
1,
'Carlos Pereira'
);


CALL sp_gerenciar_cliente(
4,
NULL,
NULL
);


CALL sp_gerenciar_cliente(
3,
1,
NULL
);


/* ===========================================================
   PERSONALIZAÇÃO DE ACESSO COM VIEWS

   As Views abaixo foram criadas para disponibilizar apenas
   as informações necessárias para cada setor da empresa,
   facilitando consultas e aumentando a segurança dos dados.

   =========================================================== */
   
   /* ===========================================================
   VIEW 1

   Nome: vw_logistica

   Objetivo:
   Disponibilizar informações necessárias para o setor de
   logística acompanhar pedidos e entregas.

   =========================================================== */

CREATE OR REPLACE VIEW vw_logistica AS

SELECT
    c.idCliente,
    c.nome,
    p.idPedido,
    p.Status_do_Pedido,
    e.StatusEntrega

FROM Cliente c
INNER JOIN Pedido p
    ON c.idCliente = p.idCliente
INNER JOIN Entrega e
    ON p.idPedido = e.idPedido;
    
    
    /* ===========================================================
   VIEW 2

   Nome: vw_estoque

   Objetivo:
   Disponibilizar informações do estoque para consulta de
   produtos, fornecedores e quantidade disponível.

   =========================================================== */

CREATE OR REPLACE VIEW vw_estoque AS

SELECT
    pr.idProduto,
    pr.Categoria,
    pr.Descricao,
    f.RazaoSocial,
    pe.Quantidade

FROM Produto pr
INNER JOIN DisponibilizandoUmProduto dp
    ON pr.idProduto = dp.produto_idProduto
INNER JOIN Fornecedor f
    ON dp.fornecedor_idFornecedor = f.idFornecedor
INNER JOIN Produto_has_Estoque pe
    ON pr.idProduto = pe.produto_idProduto;
 
 
 
/* ===========================================================
   VIEW 3

   Nome: vw_financeiro

   Objetivo:
   Disponibilizar informações necessárias para o setor
   financeiro acompanhar pedidos e formas de pagamento.

   =========================================================== */

CREATE OR REPLACE VIEW vw_financeiro AS

SELECT
    c.idCliente,
    c.nome,
    p.idPedido,
    pg.TipoPagamento,
    pg.LimiteDisponivel

FROM Cliente c
INNER JOIN Pedido p
    ON c.idCliente = p.idCliente
INNER JOIN Pagamento pg
    ON p.idPedido = pg.idPedido;
    
    /* ===========================================================
   OBSERVAÇÃO

   As Views foram desenvolvidas para disponibilizar somente
   as informações necessárias para cada setor da empresa,
   simplificando consultas e aumentando a segurança no acesso
   aos dados.

   =========================================================== */
 

/* ===========================================================
   CONTROLE DE ACESSO

   Criação de usuários e definição de permissões utilizando
   as Views desenvolvidas para cada setor da empresa.

   =========================================================== */


CREATE USER IF NOT EXISTS 'logistica'@'localhost'
IDENTIFIED BY 'Logistica123';

GRANT SELECT
ON ecommerce.vw_logistica
TO 'logistica'@'localhost';

CREATE USER IF NOT EXISTS 'estoque'@'localhost'
IDENTIFIED BY 'Estoque123';

GRANT SELECT
ON ecommerce.vw_estoque
TO 'estoque'@'localhost';

CREATE USER IF NOT EXISTS 'financeiro'@'localhost'
IDENTIFIED BY 'Financeiro123';

GRANT SELECT
ON ecommerce.vw_financeiro
TO 'financeiro'@'localhost';

FLUSH PRIVILEGES;

/* ===========================================================
   OBSERVAÇÃO

   As permissões foram concedidas seguindo o Princípio do
   Menor Privilégio (Least Privilege), permitindo que cada
   usuário visualize apenas as informações necessárias para
   sua função dentro do sistema.

   =========================================================== */
   
   /* ===========================================================
   TABELA DE HISTÓRICO DE CLIENTES

   Objetivo:
   Armazenar informações de clientes removidos do sistema,
   preservando os dados para auditoria.

   =========================================================== */

CREATE TABLE IF NOT EXISTS Cliente_Historico (

    idCliente INT,
    nome VARCHAR(45),
    dataExclusao DATETIME

);

/* ===========================================================
   TRIGGER 1

   BEFORE DELETE

   Objetivo:
   Registrar os dados do cliente antes da exclusão.

   =========================================================== */

DELIMITER $$

DROP TRIGGER IF EXISTS trg_cliente_before_delete $$

CREATE TRIGGER trg_cliente_before_delete

BEFORE DELETE

ON Cliente

FOR EACH ROW

BEGIN

    INSERT INTO Cliente_Historico
    (
        idCliente,
        nome,
        dataExclusao
    )

    VALUES
    (
        OLD.idCliente,
        OLD.nome,
        NOW()
    );

END $$

DELIMITER ;


/* ===========================================================
   TESTES DA TRIGGER

   Os comandos abaixo são exemplos para validação da Trigger.
   Execute-os individualmente durante os testes.

   =========================================================== */
   
SELECT *
FROM Cliente;

DELETE
FROM Cliente
WHERE idCliente = 2;

SELECT *
FROM Cliente_Historico;


/* ===========================================================
   TABELA DE HISTÓRICO DOS PEDIDOS

   Objetivo:
   Registrar alterações realizadas no status dos pedidos.

   =========================================================== */

CREATE TABLE IF NOT EXISTS Pedido_Historico (

    idPedido INT,
    statusAnterior VARCHAR(45),
    statusNovo VARCHAR(45),
    dataAtualizacao DATETIME

);

/* ===========================================================
   TRIGGER 2

   BEFORE UPDATE

   Objetivo:
   Registrar alterações no status dos pedidos antes da
   atualização.

   =========================================================== */

DELIMITER $$

DROP TRIGGER IF EXISTS trg_pedido_before_update $$

CREATE TRIGGER trg_pedido_before_update

BEFORE UPDATE

ON Pedido

FOR EACH ROW

BEGIN

    IF OLD.Status_do_Pedido <> NEW.Status_do_Pedido THEN

        INSERT INTO Pedido_Historico
        (
            idPedido,
            statusAnterior,
            statusNovo,
            dataAtualizacao
        )

        VALUES
        (
            OLD.idPedido,
            OLD.Status_do_Pedido,
            NEW.Status_do_Pedido,
            NOW()
        );

    END IF;

END $$

DELIMITER ;

SELECT *
FROM Pedido;

UPDATE Pedido

SET Status_do_Pedido='Entregue'

WHERE idPedido=1;

SELECT *
FROM Pedido_Historico;


/* ===========================================================
   CONSIDERAÇÕES FINAIS

   Este projeto reúne os principais conceitos estudados na
   Formação em Banco de Dados da DIO, incluindo modelagem,
   consultas SQL, índices, Stored Procedures, Views,
   controle de acesso e Triggers.

   O objetivo foi desenvolver uma solução organizada,
   documentada e próxima de um cenário corporativo,
   utilizando boas práticas de desenvolvimento em SQL.

   =========================================================== */


