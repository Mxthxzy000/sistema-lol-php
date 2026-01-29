# Sistema de Campeões – League of Legends

Sistema web em **PHP** inspirado em **League of Legends**, onde o usuário pode se cadastrar, fazer login e gerenciar uma lista de campeões que costuma jogar.

Projeto feito como **exercício de revisão** de autenticação, dashboard e banco de dados.

---

# O que o projeto faz

* Cadastro e login de usuários
* Área restrita (dashboard)
* Adicionar e remover campeões da lista pessoal
* Exibição de role e dificuldade dos campeões
* Cada usuário vê apenas seus próprios dados

---

# Funcionalidades

*  Autenticação com senha criptografada (`password_hash`)
*  Dashboard personalizado
*  CRUD de campeões por usuário
*  Segurança com PDO e prepared statements
*  Proteção contra acesso não autorizado

---

# Tecnologias

* **PHP 8**
* **MySQL / phpMyAdmin**
* **PDO**
* **HTML5**
* **CSS3**
* **SweetAlert2**
* **XAMPP / WAMP**

---

# Estrutura do Projeto

sistema_login/
├── index.php        # Login
├── cadastro.php     # Cadastro
├── dashboard.php    # Área do usuário
├── logout.php
├── conexao.php
├── style.css
├── sistema_login.sql
└── README.md

---

# Banco de Dados

* `usuarios` → dados do usuário
* `campeoes` → campeões do LoL
* `usuario_campeoes` → relação N:N entre usuários e campeões

O banco já vem com **112 campeões cadastrados**.

---

# Como rodar o projeto

1. Coloque a pasta em `htdocs` (XAMPP)
2. Inicie **Apache** e **MySQL**
3. Crie o banco `sistema_login`
4. Importe o arquivo `sistema_login.sql`
5. Acesse: http://localhost/sistema_login

---

# Conceitos praticados

* Sessões em PHP
* Login e cadastro
* CRUD com MySQL
* Relacionamentos N:N
* Segurança básica em aplicações web
* Organização de código

---

# Autor

Projeto desenvolvido para **estudo e prática** de PHP + MySQL.

---

# Licença

Projeto educacional.
League of Legends é marca registrada da **Riot Games**.