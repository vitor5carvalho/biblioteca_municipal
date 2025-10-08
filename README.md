# README
Sistema de Gestão para Biblioteca Municipal
Este é um sistema web desenvolvido em Ruby on Rails para a gestão. A aplicação permite o controle de livros, autores, categorias, leitores, empréstimos e a gestão dos próprios bibliotecários com diferente nível de acesso.


Principais Funcionalidades
Gestão de Itens (CRUD):

Livros (com ID, título, autor, categoria, status)

Autores

Categorias

Utilizadores da Biblioteca (com geração automática de senha de empréstimo)

Empréstimos (com data de empréstimo e devolução)


Sistema de Autenticação e Autorização:

Login e Logout seguro para Bibliotecários.

Nível de acesso de Supervisor, com permissões para criar e apagar outros bibliotecários.

Geração automática de senha provisória para novos bibliotecários.

Troca de senha obrigatória no primeiro login.

Funcionalidade de "Esqueci a minha senha" com envio de e-mail (em modo de teste com letter_opener_web).


Interface e Usabilidade:

Pesquisa dinâmica nas listas de Livros e Empréstimos.

Barra de pesquisa com atualização automática ao digitar.

Formulários de "Novo Empréstimo" com busca inteligente (autocomplete) para Livros e Utilizadores.

Relatório de Empréstimos Atrasados.


Tecnologias Utilizadas
Backend: Ruby on Rails 8.0.2.1

Linguagem: Ruby 3.2.3

Banco de Dados: SQLite3 (padrão para desenvolvimento)


Frontend:

JavaScript gerido via Importmap

Hotwired (Turbo Drive)

Stimulus.js

Tom Select

Autenticação: has_secure_password (bcrypt)

Teste de E-mails: letter_opener_web

Como Executar o Projeto Localmente
Siga os passos abaixo para configurar e rodar a aplicação na sua máquina.

Pré-requisitos
Ruby (versão 3.2.3 recomendada)

Bundler

Node.js



Passos de Instalação
Clone o repositório:

git clone [https://github.com/seu-usuario/biblioteca_municipal.git](https://github.com/seu-usuario/biblioteca_municipal.git)

Navegue para a pasta do projeto:

cd biblioteca_municipal

Instale as dependências (gems):

bundle install

Crie e configure o banco de dados:
O comando db:setup irá criar o banco de dados e carregar a sua estrutura.

bin/rails db:setup

Inicie o servidor Rails:

rails s

A aplicação estará a rodar em http://localhost:3000.

Criar o Primeiro Bibliotecário (Admin)
Como o banco de dados começa vazio, você precisará de criar o primeiro utilizador administrador através do console.

Abra o console do Rails:

bin/rails c

Execute o seguinte comando para criar um administrador:

Bibliotecario.create!(nome: "Admin Supervisor", email: "admin@biblioteca.com", password: "senha123", password_confirmation: "senha123", supervisor: true, senha_provisoria: false)

Saia do console digitando exit.

Agora você pode aceder à aplicação e fazer login com admin@biblioteca.com e a senha senha123.