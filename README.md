# Ecommerce.3
# Sistema de Banco de Dados para E-commerce

## Sobre o projeto

Este projeto simula o banco de dados de um sistema de comércio eletrônico desenvolvido em MySQL durante a Formação em Banco de Dados da DIO.

O projeto foi evoluindo ao longo da formação, recebendo novos recursos conforme os conteúdos eram estudados. Em vez de desenvolver diversos bancos independentes, optei por ampliar continuamente o mesmo sistema, aproximando-o de um cenário corporativo.

O objetivo foi aplicar boas práticas de modelagem relacional, consultas SQL, otimização de desempenho, controle de acesso e automação de processos diretamente no banco de dados.

---

## Funcionalidades implementadas

### Modelagem do Banco

* Modelagem relacional completa.
* Utilização de chaves primárias e estrangeiras.
* Relacionamentos 1:N e N:N.
* Organização das entidades do sistema de e-commerce.

---

### Consultas SQL

Foram desenvolvidas consultas para responder perguntas de negócio, entre elas:

* Quais clientes realizaram o maior número de pedidos?
* Quais pedidos já foram enviados?
* Quais produtos possuem maior valor?
* Quantos pedidos cada cliente realizou?
* Quais clientes realizaram mais de um pedido?
* Relatório completo utilizando JOIN entre diversas tabelas.

---

### Otimização com Índices

Foram criados índices apenas nas colunas estratégicas para consultas frequentes, buscando melhorar o desempenho sem aumentar desnecessariamente o custo das operações de escrita.

Os índices implementados contemplam:

* Relacionamento Cliente → Pedido.
* Produtos vendidos.
* Produtos disponibilizados por fornecedores.
* Consultas por status dos pedidos.

---

### Stored Procedure

Foi desenvolvida uma Stored Procedure responsável pelo gerenciamento de clientes utilizando uma variável de controle.

Operações disponíveis:

* Inserção
* Atualização
* Exclusão
* Consulta

Essa abordagem simula uma rotina administrativa encontrada em aplicações corporativas.

---

### Views

Foram implementadas Views para personalizar o acesso às informações conforme a necessidade de cada setor da empresa.

As principais Views desenvolvidas são:

* **vw_logistica** – acompanhamento de pedidos e entregas.
* **vw_estoque** – consulta de produtos, fornecedores e estoque.
* **vw_financeiro** – consulta de clientes, pedidos e pagamentos.

---

### Controle de Acesso

Foram criados usuários específicos para cada setor da empresa utilizando o princípio do menor privilégio (*Principle of Least Privilege*).

Cada usuário possui acesso apenas às Views necessárias para executar suas atividades.

---

### Triggers

Foram implementadas Triggers para automatizar processos importantes do banco de dados.

#### BEFORE DELETE

Registra automaticamente clientes removidos em uma tabela de histórico antes da exclusão.

#### BEFORE UPDATE

Registra alterações realizadas no status dos pedidos, mantendo um histórico para auditoria.

---

## Tecnologias utilizadas

* MySQL
* MySQL Workbench
* SQL

---

## Conceitos aplicados

* Modelagem Relacional
* Chaves Primárias
* Chaves Estrangeiras
* Relacionamentos
* JOIN
* GROUP BY
* HAVING
* Views
* Índices
* Stored Procedures
* Triggers
* Controle de Usuários
* Permissões
* Auditoria de Dados

---

## Estrutura do repositório

📄 **Ecommerce.sql**

Contém todo o projeto desenvolvido, incluindo:

* criação do banco;
* criação das tabelas;
* inserção de dados;
* consultas;
* índices;
* stored procedures;
* views;
* usuários;
* permissões;
* triggers.

---

## Considerações finais

Este projeto representa minha evolução prática durante a Formação em Banco de Dados da DIO.

Mais do que implementar comandos SQL, a proposta foi compreender como bancos de dados são utilizados para resolver problemas reais de negócio, organizando o código, documentando decisões técnicas e aproximando o projeto de um ambiente corporativo.

---

## Autor

**Everson Pereira**

Projeto desenvolvido durante a Formação em Banco de Dados da DIO e continuamente aprimorado como parte do meu portfólio de estudos em Banco de Dados e SQL.
