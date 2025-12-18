# Backend Vibbra - Plataforma de Notificações


Backend completo para uma plataforma de notificações multi-canal desenvolvido em Ruby on Rails 8. Suporta envio de notificações via **Web Push**, **Email** e **SMS**, com histórico completo, templates personalizados e exportação de dados.  

## Características

- **Multi-canal**: Web Push, Email e SMS

- **Histórico Completo**: Rastreamento detalhado de todas as notificações

- **Templates de Email**: Suporte a templates HTML personalizados

- **Exportação**: Exportação de histórico em PDF e CSV

- **Processamento Assíncrono**: Jobs em background para envio de notificações

- **API GraphQL**: API moderna e flexível

- **Testes**: Cobertura de testes com RSpec

- **Docker**: Suporte completo para containerização


## Stack


### Core

-  **Ruby**: 3.4.7+

-  **Rails**: 8.1.1

-  **PostgreSQL**: 16+

-  **GraphQL**: API GraphQL com graphql-ruby

  
### Processamento Assíncrono

-  **Sidekiq**: Processamento de jobs em background

-  **Redis**: Cache e fila de jobs


### Notificações

-  **web-push**: Gem moderna para Web Push Notifications

-  **Action Mailer**: Envio de emails via SMTP

-  **Prawn**: Geração de PDFs


### Desenvolvimento e Testes

-  **RSpec**: Framework de testes

-  **Factory Bot**: Criação de dados de teste

-  **Shoulda Matchers**: Matchers para testes

-  **RuboCop**: Linter e formatação de código

-  **GraphiQL**: Interface interativa para desenvolvimento com GraphQL


### Infraestrutura

-  **Docker & Docker Compose**: Containerização

-  **Puma**: Servidor web


## Pré-requisitos

Antes de começar, certifique-se de ter instalado:

-  **Docker** e **Docker Compose** (opcional, mas recomendado)


### Verificando Instalações


```bash
ruby  -v  # Deve ser >= 3.4.7
rails  -v  # Deve ser >= 8.1.1
postgres  --version  # Deve ser >= 16
redis-cli  --version
# Caso opte por instalação local, os requisitos acima são obrigatórios

docker  --version
docker-compose  --version
```

## Instalação e Setup

### Opção 1: Setup Manual 
---

1.  **Clone o repositório**

```bash
git clone <repository-url>
cd backend
```

2.  **Instale as dependências**

```bash
bundle  install
```

3.  **Configure o banco de dados**

```bash
# Criar banco de dados
rails db:create

# Executar migrações
rails db:migrate

# (Opcional) Carregar dados de exemplo
rails  db:seed
```

4.  **Configure variáveis de ambiente**

```bash
# Copiar arquivo de exemplo
cp env.example .env
# Editar .env e adicionar suas configurações
```

### Opção 2: Setup com Docker (Recomendado)
---

1.  **Clone o repositório**

```bash
git clone <repository-url>
cd backend
```

2.  **Configure variáveis de ambiente**

```bash
cp env.example .env
# Edite .env com suas configurações
```

3.  **Inicie os containers**
  

```bash
docker-compose up --build
```  

4.  **Execute criação, migrações e popular o banco**

```bash
docker-compose exec app bin/rails db:create db:migrate db:seed
```

## Configuração


### Variáveis de Ambiente

Crie um arquivo `.env` na raiz do projeto com as seguintes variáveis:

```bash
# Banco de Dados
DATABASE_URL=postgres://postgres:postgres@localhost:5432/backend_development

# Redis
REDIS_URL=redis://localhost:6379/1

# Web Push - Chaves VAPID (obrigatório para Web Push)
VAPID_PUBLIC_KEY=sua_chave_publica_aqui
VAPID_PRIVATE_KEY=sua_chave_privada_aqui

# Email (opcional, para desenvolvimento)
MAILCATCHER_ADDRESS=localhost
MAILCATCHER_PORT=1025
```

### Gerando Chaves VAPID

Para gerar as chaves VAPID necessárias para Web Push:

```bash
bundle exec rake vapid:generate
```
Isso irá gerar e exibir as chaves públicas e privadas. Adicione-as ao arquivo `.env`.

**Importante**: Nunca commite as chaves VAPID no Git!


### Configuração do Banco de Dados


O arquivo `config/database.yml` já está configurado para PostgreSQL. Ajuste conforme necessário:

```yaml
development:
	<<: *default
	database: backend_development
	username: postgres
	password: postgres
	host: localhost
```

 
## Estrutura do Projeto

```
backend/
├── app/
│ ├── channels/ # Action Cable channels
│ ├── controllers/ # Controllers (GraphQL)
│ ├── graphql/ # Schema, Mutations, Resolvers, Types
│ ├── jobs/ # Background jobs
│ ├── mailers/ # Email templates
│ ├── models/ # Modelos ActiveRecord
│ │ └── concerns/ # Concerns compartilhados
│ └── services/ # Services (lógica de negócio)
├── config/ # Configurações Rails
├── db/
│ ├── migrate/ # Migrações
│ └── schema.rb # Schema do banco
├── spec/ # Testes RSpec
│ ├── factories/ # Factory Bot factories
│ ├── graphql/ # Testes GraphQL
│ └── models/ # Testes de modelos
├── docker-compose.yml # Configuração Docker
├── Dockerfile # Imagem Docker
└── README.md # Este arquivo
```

  

### Modelos Principais

-  **Application**: Representa um aplicativo cliente
-  **ApplicationChannel**: Canais habilitados por aplicativo
-  **EmailConfiguration**: Configurações SMTP
-  **SmsConfiguration**: Configurações de provedor SMS
-  **WebPushConfiguration**: Configurações Web Push
-  **EmailTemplate**: Templates HTML para emails
-  **WebPushSubscription**: Inscrições de usuários
-  **Notification**: Notificações enviadas
-  **NotificationHistory**: Histórico detalhado de envios

## Executando o Projeto

### Desenvolvimento Local 

1.  **Inicie o servidor Rails**
  

```bash
rails server
```

2.  **Inicie o Sidekiq** (em outro terminal)
  

```bash
bundle exec sidekiq
```

3.  **Acesse a aplicação**
  

-  **API GraphQL**: http://localhost:3000/graphql

-  **GraphiQL**: http://localhost:3000/graphiql (desenvolvimento)
  

### Com Docker

```bash
# Iniciar todos os serviços
docker-compose up

# Iniciar em background
docker-compose up -d

# Ver logs
docker-compose logs -f app

# Parar serviços
docker-compose down
```


## API GraphQL

A API está disponível em `/graphql` e você pode usar o GraphiQL em `/graphiql` para explorar, testar e integrar a outras soluções.


### Consultar documentação Open API (Swagger)

- http://localhost:3000/api-docs


## Testes

### Executar Todos os Testes

```bash
bundle  exec  rspec
```

### Executar Testes Específicos
```bash
# Testes de modelos
bundle exec rspec spec/models  

# Testes de mutations GraphQL
bundle exec rspec spec/graphql/mutations

# Teste específico
bundle exec rspec spec/models/notification_spec.rb

# Com formatação detalhada
bundle exec rspec --format documentation

```

## Jobs Assíncronos

Os envios de notificações são processados assincronamente usando Sidekiq:

-  **SendWebPushNotificationJob**: Envia notificações Web Push

-  **SendEmailNotificationJob**: Envia emails via SMTP

-  **SendSmsNotificationJob**: Envia SMS (Twilio/AWS SNS)


### Executando Jobs

```bash
# Em desenvolvimento
bundle exec sidekiq

# Com Docker
docker-compose up sidekiq
```

  

### Monitoramento


Acesse o painel do Sidekiq (se configurado) para monitorar jobs:

- http://localhost:3000/sidekiq


### Comandos Úteis

```bash
# Rebuild da imagem
docker-compose  build

# Executar comandos Rails
docker-compose exec app bin/rails console
docker-compose exec app bin/rails db:migrate

# Ver logs
docker-compose logs -f app

# Acessar console do banco
docker-compose exec db psql -U postgres -d backend_development
```
