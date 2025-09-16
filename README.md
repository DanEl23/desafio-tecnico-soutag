# Desafio Técnico: Análise de Catálogo da Netflix

## Visão Geral

Este projeto apresenta uma análise completa do dataset "Netflix Movies and TV Shows", realizando um processo de ponta a ponta que inclui a ingestão de dados brutos, transformação, modelagem, hospedagem em nuvem e visualização em um dashboard interativo. O objetivo é extrair insights sobre a estratégia de conteúdo da plataforma, suas tendências de produção e distribuição geográfica.

---

## 📊 Dashboard Interativo

**O resultado final da análise pode ser visualizado no dashboard interativo abaixo:**

**[Clique aqui para acessar o Dashboard no Looker Studio](https://lookerstudio.google.com/reporting/c62ff705-f752-48e3-af31-dd9eddb862d6)**

---

## 🛠️ Arquitetura e Motivação das Escolhas Técnicas

Para este projeto, optei por uma arquitetura que simula um ambiente de produção moderno, priorizando a escalabilidade, reprodutibilidade e eficiência.

* **Linguagem de Programação (Python):** Escolhido para a etapa de ingestão pela sua robustez e pelo ecossistema de bibliotecas (Pandas e SQLAlchemy), que facilitam a manipulação de dados e a conexão com bancos de dados.
* **Banco de Dados (PostgreSQL na Nuvem - Supabase):** Em vez de usar um banco de dados local, optei por hospedar o PostgreSQL na nuvem. Essa escolha foi motivada para demonstrar a capacidade de trabalhar em um ambiente realista, onde ferramentas de BI (como o Looker Studio) precisam se conectar a um banco de dados remoto de forma segura.
* **Ferramenta de Transformação (SQL):** Todas as transformações e limpezas foram realizadas diretamente no banco de dados com SQL. Adotei uma abordagem ELT (Extract, Load, Transform), que é altamente eficiente, pois utiliza o poder de processamento do próprio banco de dados, sendo mais escalável que realizar transformações em memória com Pandas.
* **Ferramenta de BI (Google Looker Studio):** Selecionado pela sua facilidade de uso, capacidade de criar dashboards interativos e pela simplicidade de compartilhamento online, permitindo que a análise seja consumida de forma dinâmica.
* **Cliente SQL (DBeaver):** Utilizado como a principal ferramenta para desenvolvimento, execução dos scripts SQL e para a migração dos dados entre o ambiente local e a nuvem.

---

## 🔄 Etapas do Processo

1.  **Ingestão:** O script `ingest_data.py` foi utilizado para carregar o dataset .csv em uma tabela `raw_titles` em um banco de dados PostgreSQL local (Docker).
2.  **Migração para Nuvem:** Os dados brutos foram migrados do ambiente local para um banco de dados PostgreSQL provisionado na Supabase, utilizando a ferramenta de exportação do DBeaver.
3.  **Transformação e Modelagem (SQL):** Uma sequência de scripts SQL foi executada para limpar, padronizar e normalizar os dados, resultando em três tabelas otimizadas para análise: `titles_clean`, `titles_by_genre` e `titles_by_country`.
4.  **Análise de Elenco:** Um script SQL adicional foi criado para realizar uma análise mais profunda, identificando as duplas de atores que mais colaboraram em títulos do catálogo.
5.  **Visualização:** O Looker Studio foi conectado ao banco de dados na nuvem para criar um dashboard com os principais insights visuais.

---

## 💡 Conclusões e Insights da Análise

A análise do dashboard permitiu extrair as seguintes conclusões sobre a estratégia da Netflix:

1.  **Mudança Estratégica para Séries:** O gráfico de evolução mostra claramente que, a partir de 2017, a produção de séries de TV cresceu exponencialmente, ultrapassando o volume de filmes. Isso indica uma mudança de foco da Netflix para conteúdo episódico, que é uma ferramenta poderosa para a retenção de assinantes a longo prazo.

2.  **Estratégia de Globalização Agressiva:** Embora os Estados Unidos ainda sejam o maior produtor individual, a análise do Top 10 de países e a prevalência do gênero "International Movies/TV Shows" revelam uma forte estratégia de globalização. A presença massiva de conteúdo da Índia, Reino Unido e Japão demonstra o esforço da empresa em produzir conteúdo local para penetrar e crescer em mercados internacionais chave.

3.  **Foco em Conteúdo de Apelo Universal:** A predominância de gêneros como "Dramas" e "Comedies" sugere um foco em criar um catálogo com apelo amplo e universal, capaz de agradar a uma vasta gama de audiências globais, minimizando riscos com nichos muito específicos.
