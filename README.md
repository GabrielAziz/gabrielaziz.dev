# Gabriel Aziz Dev - Portfolio API

Bem-vindo ao repositório do **gabrielaziz.dev**, um projeto 100% proprio com a ideia de gerar valor a minha marca **(EU)**, compartilhar conhecimento e ajudar a comunidade Ruby, esse se trata do projeto back-end que alimenta a plataforma do meu portfólio profissional e blog. Desenvolvido com foco em alta performance, código limpo e escalabilidade.

## 🌟 Idealizacao de Funcionalidades

- **Sistema de Blogs Completo**: Deve ser possivel distribuir conhecimentos em formato de posts para a comunidade ruby, interagir nesses posts e curtir se achor bom.
- **Gestão de Currículos**: Versionamento de curriculos PDF via Active Storage onde disponibilzarei diferentes vercoes do meu curriculo, para acompanharem minha evolucao ao longo do tempo e usarem de exemplo para fazerem seus.
- **Interações e Engajamento**: Sistema de curtidas em posts para definir o que mais interessa a comunidade.
- **Comunicação Direta**: Formulário de contato que notifica o Admin instantaneamente, incluindo integração via WhatsApp para maior agilidade na resposta.
- **Painel Kanban (Admin)**: Um board intuitivo no estilo Trello (To Do, Doing, Done) para gestão de ideias de posts, tarefas ou features futuras do próprio portfólio.
- **Autenticação e Autorização**: Sistema unificado, seguro e baseado em funções (`ADMIN` e `CLIENT`).

## 🚀 Tecnologias

Este projeto foi construído sobre uma arquitetura moderna para APIs utilizando o poder do ecossistema Rails 8, visando eliminar dependências externas e simplificar a topologia do servidor (Sem Redis!).

- **Framework**: Ruby on Rails 8.0+ (Modo API)
- **Banco de Dados**: PostgreSQL 16
- **Background Jobs**: Solid Queue (Nativo do Rails 8, via banco de dados)
- **Cache**: Solid Cache (Cache via banco de dados)
- **Real-time/WebSockets**: Solid Cable (Pub/Sub nativo via DB)
- **Autenticação**: Nativa do Rails 8 (via `rails generate authentication`) com cookies HTTP-only para maior segurança.
- **Storage de Arquivos**: Active Storage processando variantes de imagem e versionando arquivos PDF.
- **Rich Text**: Action Text (Trix) focado em posts do Blog.
- **Infraestrutura**: Docker & Docker Compose para rápida orquestração em `dev` e `prod`.
- **Testes**: RSpec, FactoryBot, Shoulda Matchers.

---

## 🤝 Posso Utilizar ou Contribuir com Este Projeto?

**SIM! Mas de uma forma um pouco diferente do habitual.**
Como este é o meu repositório oficial de portfólio, **não aceitarei Pull Requests diretos** com código, mas você é muito bem-vindo para abrir Issues sugerindo **FEATS**, reportando **BUGS** ou propondo **melhorias**.

Abaixo estão as formas como você é encorajado a utilizar este repositório (Open Source):

- 👯 **Fazer Fork e Clonar** para usar como framework ou inspiração para o seu próprio portfólio. Crie o seu projeto baseado no meu, só não esqueça de contribuir para a comunidade também!
- 📚 **Estudar** a arquitetura, explorando o uso de ferramentas nativas do Rails 8 (Solid Queue, Solid Cache, Solid Cable) e padrões de projeto (Services, Interactors).
- 🛠 **Modificar e Melhorar** o seu próprio fork para deixá-lo com a sua cara ou adaptá-lo às suas necessidades.

Peço gentilmente que **crie um Fork do repositório** para que eu possa **ver o que você construiu e possa contribuir também.**

**⭐ Como você pode apoiar este projeto?**
Se este repositório for útil para os seus estudos ou para o seu trabalho, além do Fork, deixe uma **Estrela (Star)** lá no topo! Isso ajuda demais a ranquear o projeto e divulgar esse conhecimento para mais desenvolvedores.


## 📚 Como iniciar?
Para começar a desenvolver, basta ter o **Docker** e o **Docker Compose** instalados na sua máquina.

1. **Faça um Fork e Clone o seu repositório:**
   Primeiro, clique no botão "Fork" no canto superior direito deste repositório. Em seguida, clone o SEU fork:
   ```bash
   git clone git@github.com:SEU_USUARIO/gabrielaziz.dev.git
   cd gabrielaziz.dev
   ```

2. **Inicie os serviços do Docker Compose:**
   O comando abaixo irá buildar a imagem do app e subir tanto o app quanto o banco de dados.
   ```bash
   docker-compose up --build
   ```

3. **Crie e prepare o Banco de Dados:**
   Em um novo terminal, enquanto os containers estão rodando:
   ```bash
   docker-compose exec app bin/rails db:create db:migrate db:seed
   ```

4. **Acesse a API:**
   A API estará rodando em `http://localhost:3000`.

*Nota:* O `docker-compose.yml` provê volumes persistentes para o banco de dados (`postgres_data`) e para as gems (`bundle`), garantindo inicializações mais rápidas após a primeira execução.

---

## 📂 Estrutura de Pastas Sugerida

Visando a escalabilidade, o projeto organiza lógicas de negócio em objetos menores além da estrutura de MVC padrão do Rails.

```text
app/
├── controllers/          # Controladores da API, versionados (ex: api/v1/)
├── models/               # Modelos ActiveRecord
├── interactors/          # Fluxos de processos complexos que chamam vários Services
├── services/             # Lógicas de negócio (ex: ResumeVersionService, NotifyAdminService)
├── jobs/                 # Backgound Jobs (Solid Queue, ex: WhatsAppNotificationJob)
├── mailers/              # Envio de emails e templates
└── channels/             # WebSockets consumidos por Solid Cable

spec/                     # Diretório de testes RSpec
├── models/
├── requests/
├── services/
├── interactors/
└── factories/            # Fábricas do FactoryBot
```

---

## 🗺 Roadmap de Desenvolvimento (15 Dias)

Para garantir prazos assertivos, o desenvolvimento deste projeto está dividido em sprints distribuídas em 15 dias:

### Dia 1-3: Infraestrutura e Autenticação (Foco Atual)
- [x] Configurar Docker, Docker Compose e README
- [x] Inicializar app Rails 8 em modo API configurado com PostgreSQL.
- [x] Configurar Solid Queue, Solid Cache e Solid Cable.
- [ ] Gerar Autenticação nativa do Rails 8 com Sessões limitadas com HTTP-only cookies.
- [ ] Definir papéis (`ADMIN` e `CLIENT`) com controle de autorização.

### Dia 4-6: Gestão de Currículos (Resumes) e Storage
- [ ] Configurar Active Storage.
- [ ] Endpoint para Upload de PDF (Exclusivo para ADMIN).
- [ ] Lógica para definir a "Versão Pública" do Currículo.
- [ ] Endpoint de download liberado para CLIENTs.

### Dia 7-10: Blog (Posts, Action Text, Interactions)
- [ ] Estrutura do Blog (Posts Model & Controller).
- [ ] Integração com Action Text e Upload de Imagens/Variantes nos posts.
- [ ] Endpoint de Listagem, Criação (Admin) e Leitura (Pública).
- [ ] Funcionalidade de Curtidas com Counter Cache.
- [ ] Funcionalidade de Comentários (Admin pode moderar/responder).

### Dia 11-13: Mensagens e Jobs Assíncronos (Solid Queue)
- [ ] Endpoint de envio de mensagens diretas (CLIENT -> ADMIN).
- [ ] Criação do Worker no Solid Queue (`WhatsAppNotificationJob`).
- [ ] Integração de Mock / API Externa para notificar Admin no WhatsApp.
- [ ] WebSockets via Solid Cable para notificação interna instantânea para o Admin ("Nova mensagem recebida!").

### Dia 14-15: Polimento, Testes e Documentação da API
- [ ] Refatoramentos utilizando Service Objects e Interactors.
- [ ] Aumentar cobertura de testes (RSpec).
- [ ] Organização final de rotas e melhoria de respostas de erro da API.
- [ ] Preparo e revisão final da doc (Swagger ou Postman collections).
