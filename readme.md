# CRUD de Clientes em Delphi 12

Aplicação desktop desenvolvida em **Delphi 12** para gerenciamento de clientes, utilizando **PostgreSQL** como banco de dados e **FireDAC** para acesso aos dados.

Além das operações de CRUD, o projeto realiza consulta automática de endereço através da API pública do ViaCEP.

---

## Funcionalidades

- Cadastro de clientes
- Busca de clientes por Nome e CPF
- Atualização de dados
- Exclusão de clientes
- Listagem de clientes em DBGrid
- Consulta automática de CEP (ViaCEP)
- Validação dos campos do formulário
- Validação da data de nascimento

---

## Tecnologias utilizadas

- Delphi 12
- PostgreSQL
- FireDAC
- REST Client
- ViaCEP API
- DataModule
- DBGrid

---

## Estrutura do projeto

```
CRUD/
│
├── README.md
├── config.example.ini
├── database.sql
│
└── Src/
    ├── ViewPrincipal.pas
    ├── ViewDadosUsuarios.pas
    ├── DataModule.pas
    └── Project1.dpr
```

---

## Configuração

### 1. Clone o projeto

---

### 2. Crie o banco de dados

---

### 3. Configure a conexão

Copie

```
config.example.ini
```

para

```
config.ini
```

e preencha com as informações do seu banco.

Exemplo:

```ini
[Database]
Server=localhost
Port=5432
Database=CRUD
User_Name=postgres
Password=sua_senha
```

---

### 4. Execute o projeto

Abra o arquivo `.dproj` no Delphi 12, compile e execute.

---

## API utilizada

O projeto utiliza a API pública do ViaCEP para preencher automaticamente:

- Rua
- Bairro
- Estado

Documentação:

https://viacep.com.br/

---

## Banco de dados

Tabela utilizada:

```sql
cliente
```

Campos:

- id
- nome
- cpf
- telefone
- data_nascimento
- cep
- logradouro
- bairro
- uf


CREATE TABLE cliente (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) NOT NULL,
    logradouro VARCHAR(150),
    bairro VARCHAR(100),
    uf CHAR(2),
    data_nascimento DATE,
    cep VARCHAR(9),
    telefone VARCHAR(20)
);
---

## Objetivo

Este projeto foi desenvolvido com o objetivo de praticar:

- Desenvolvimento Desktop com Delphi
- FireDAC
- PostgreSQL
- Consumo de APIs REST
- Organização utilizando DataModule
- Operações CRUD
- Boas práticas de programação

---

## Autor

Rafael Morais
