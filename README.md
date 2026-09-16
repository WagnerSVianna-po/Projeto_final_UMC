# Sistema de Gerenciamento de Pedidos

Sistema web desenvolvido como projeto final do curso de Análise e Desenvolvimento de Sistemas da Universidade de Mogi das Cruzes (UMC).

A aplicação permite o gerenciamento de clientes, produtos, vendedores e pedidos, utilizando Java integrado a banco de dados MySQL.

## Tecnologias utilizadas

- Java
- JSP
- JDBC
- MySQL
- HTML
- CSS
- Apache Tomcat
- NetBeans

## Conceitos aplicados

- Programação Orientada a Objetos
- Padrão DAO
- Separação de responsabilidades
- CRUD
- Relacionamento entre entidades
- Acesso a banco de dados utilizando JDBC
- Sessão HTTP
- Desenvolvimento de aplicações web

## Funcionalidades

- Cadastro de clientes
- Cadastro de produtos
- Cadastro de vendedores
- Cadastro de cores
- Criação de pedidos
- Adição de produtos aos pedidos
- Consulta de pedidos
- Gerenciamento dos dados cadastrados
- Sistema de autenticação

## Estrutura do projeto

src/
├── config/
│   └── ConectaDB.java
│
└── model/
    ├── Cliente.java
    ├── Cor.java
    ├── ItensPedido.java
    ├── Pedido.java
    ├── Produto.java
    ├── Vendedor.java
    ├── login.java
    │
    └── DAO/
        ├── ClienteDAO.java
        ├── CorDAO.java
        ├── ItensPedidoDAO.java
        ├── loginDAO.java
        ├── PedidoDAO.java
        ├── ProdutoDAO.java
        └── VendedorDAO.java

## Banco de dados

O projeto utiliza MySQL para armazenamento dos dados.

As principais entidades utilizadas são:

- Cliente
- Produto
- Cor
- Vendedor
- Pedido
- ItensPedido
- Usuário

## Como executar

### Pré-requisitos

- JDK
- Apache Tomcat
- MySQL
- NetBeans ou IDE compatível com projetos Java Web

### Configuração

1. Clone o repositório.
2. Configure o banco de dados MySQL.
3. Configure as informações de conexão no projeto.
4. Configure o Apache Tomcat.
5. Execute a aplicação pelo NetBeans.

## Projeto acadêmico

Projeto desenvolvido durante a formação em Análise e Desenvolvimento de Sistemas na Universidade de Mogi das Cruzes (UMC).
