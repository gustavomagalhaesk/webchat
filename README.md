# Webchat

## Visão geral

Webchat é uma aplicação Rails 8.1 construída para suportar salas de chat com autenticação de usuário e mensagens em tempo real. O projeto usa Hotwire/Turbo para atualização dinâmica da interface e Devise para login e cadastro.

## Funcionalidades

- Autenticação de usuários com Devise
- Criação, edição e remoção de salas de chat
- Envio de mensagens associadas a salas e usuários
- Atualização em tempo real de mensagens com Turbo Streams
- Suporte básico a PWA via manifest e service worker
- Banco de dados SQLite local por padrão

## Stack principal

- Ruby 4.0.4
- Rails 8.1.3
- SQLite3
- Devise
- Turbo Rails
- Stimulus Rails
- Importmap Rails
- Jbuilder

## Requisitos

- Ruby 4.0.4 (ver `.ruby-version`)
- Bundler
- SQLite3
- Git

> O projeto também contém um `Dockerfile` para deployment em contêiner.

## Instalação

1. Clone o repositório:

```bash
git clone <url-do-repositorio>
cd webchat
```

2. Instale as dependências Ruby:

```bash
bundle install
```

3. Crie e prepare o banco de dados:

```bash
bin/rails db:create db:migrate
```

4. Execute a aplicação:

```bash
bin/rails server
```

5. Abra no navegador:

```
http://localhost:3000
```

## Estrutura principal

- `app/controllers/rooms_controller.rb` - gerencia salas
- `app/controllers/messages_controller.rb` - gerencia envio de mensagens
- `app/models/room.rb` - modelo de sala
- `app/models/message.rb` - modelo de mensagem com broadcast Turbo
- `app/models/user.rb` - modelo de usuário com Devise
- `config/routes.rb` - rotas principais e autenticação
- `Dockerfile` - build de produção em contêiner

## Uso

1. Cadastre um novo usuário ou faça login
2. Crie uma sala de chat
3. Acesse a sala e envie mensagens
4. As mensagens são atualizadas automaticamente sem recarregar a página

## Testes

Este projeto já inclui suporte para testes de sistema com Capybara e Selenium. Para executar a suíte de testes, use:

```bash
bundle exec rails test
```

## Deploy / Containerização

Para rodar a aplicação em um container Docker:

```bash
docker build -t webchat .
docker run -d -p 80:80 -e RAILS_MASTER_KEY=<sua_chave> --name webchat webchat
```

> O `Dockerfile` é projetado para produção e usa `bootsnap` para melhorar o tempo de boot.

## Observações

- O banco de dados padrão é SQLite local para desenvolvimento.
- A aplicação já inclui configuração básica de Devise para autenticação.
- Se quiser rodar em produção, configure `RAILS_MASTER_KEY` e ajuste o banco de dados conforme necessário.
