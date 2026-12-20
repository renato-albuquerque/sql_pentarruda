# Projeto sql_pentarruda

Time envolvido: <br>
[Renato Albuquerque](https://www.linkedin.com/in/renato-malbuquerque/) <br>
[Kleber Freitas](https://www.linkedin.com/in/kleber-freitas-2795227b/) <br>
[Arruda Consulting](https://www.linkedin.com/company/arrudaconsulting/) <br>

[Repositório Treinamento_sql | kfreitasdev](https://github.com/kfreitasdev/Treinamento_sql)

## ✅ 1. Arquitetura do Projeto
![imagem_arquitetura_projeto](images/arquitetura_projeto.jpg)

## 🎯 2. Objetivo do Projeto
Este projeto implementa, de ponta a ponta, uma solução de **Business Intelligence** para uma locadora de filmes, partindo de um banco de dados transacional (OLTP) até a entrega de indicadores para apoio à decisão. <br>

O objetivo é demonstrar a construção de uma arquitetura analítica em camadas, aplicando boas práticas de engenharia e modelagem de dados:
- **Ambiente reprodutível:** PostgreSQL em contêiner Docker, executado sobre WSL, com gerenciamento de dependências via `uv`.
- **Staging Area:** cópia fiel dos dados de produção, gerada de forma dinâmica, para isolar o processamento analítico do ambiente transacional.
- **Data Warehouse dimensional:** modelagem em esquema estrela, com cinco dimensões (tempo, cliente, filme, loja e ator) e a tabela fato de locações.
- **Carga automatizada:** stored procedures que truncam e recarregam as camadas de staging e DW em ordem controlada.
- **Camada de visualização:** conexão do DW ao Power BI ou outras ferramentas de visualização. Apresentado relatório gerencial de referência com os principais indicadores (receita, volume de locações, ticket médio, atrasos nas devoluções e desempenho por loja, categoria, filme e país).

## ✅ 3. Configuração inicial do projeto (Git & GitHub)
Passo a passo para criar o projeto com [uv](https://docs.astral.sh/uv/) e vinculá-lo a um repositório no GitHub.

### 3.1. Criar a pasta do projeto
No Windows, crie a pasta que abrigará o projeto (ex.: `sql_pentarruda`).

### 3.2. Inicializar o projeto com uv
Abra o terminal dentro da pasta do projeto e execute:
```bash
uv init
```

Isso cria a estrutura básica (`pyproject.toml`, `main.py`, `README.md`, `.python-version`) e inicializa um repositório Git local.

### 3.3. Criar o repositório no GitHub
No GitHub, crie um novo repositório **vazio** (sem README, `.gitignore` ou licença), para evitar conflitos no primeiro push.

### 3.4. Vincular a pasta local ao GitHub
No terminal, na pasta do projeto, seguir os passos do GitHub:
```bash
git add .
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/renato-albuquerque/sql_pentarruda.git
git push -u origin main
```

### 3.5. Verificação
Atualize a página do repositório no GitHub: os arquivos do projeto devem aparecer lá. Para conferir pelo terminal:
```bash
git remote -v
```

O resultado deve mostrar a URL do repositório para `fetch` e `push`.

### 3.6 Fluxo de trabalho no dia a dia
```bash
git add .
git commit -m "descrição da alteração"
git push
```

### 3.7. Observações
- `uv add <pacote>` adiciona dependências Python ao projeto (ex.: `uv add pandas`).

## ✅ 4. Preparação do Ambiente

### Instalação WSL (Windows Subsystem for Linux)
É um recurso do Windows que permite executar um ambiente Linux de forma nativa no computador, sem precisar de uma máquina virtual separada. <br>
[Informações sobre a instalação](https://learn.microsoft.com/pt-br/windows/wsl/install) <br>
Como apoio para instalação, sugestão vídeo Eng. Dados Iury Rosal: <br>
[Instalando WSL | Preparação de Ambiente Moderno para Engenharia de Dados #1](https://www.youtube.com/watch?v=nLgn43SYVU0&t=4s) 

### Instalação Docker Desktop
O Docker é uma plataforma de software de código aberto usada para criar, testar e implantar aplicativos rapidamente por meio de contêineres. <br>
Um contêiner empacota o código de um aplicativo junto com todas as suas dependências, bibliotecas e arquivos de configuração. <br>
Ele funciona de forma isolada do restante do sistema, garantindo que o programa rode igual em qualquer computador. Diferente de uma máquina virtual, o contêiner compartilha o núcleo (kernel) do sistema operacional da máquina principal, o que o torna muito mais leve e rápido. <br>
[Informações sobre a instalação](https://docs.docker.com/desktop/setup/install/windows-install/) <br>
Como apoio para instalação, sugestão vídeo Eng. Dados Iury Rosal: <br>
[O que são containers e como lidar com eles com Docker | Introdução e Instalação](https://www.youtube.com/watch?v=je54-rHZVx4&t=5s)

### Dockerfile
Parametrização do ambiente. <br>

1. Na pasta do projeto, criar arquivo Dockerfile. <br>
Comando no PowerShell: New-Item Dockerfile -Type File <br>
2. Abrir arquivo DockerFile. <br>
Comando no PowerShell: notepad C:\Users\...\Dockerfile <br>
Ou abrir arquivo "clicando" em Dockerfile.
3. Inserir informações no arquivo Dockerfile: <br>
FROM postgres <br>
RUN localedef -i pt_BR -c -f UTF-8 -A /usr/share/locale/locale.alias pt_BR.UTF-8 <br>
ENV LANG pt_BR.utf8 <br>
Salvar e fechar arquivo.

### Criar/Construir a imagem do Postgres
Comando no PowerShell: docker build -t sql_pentarruda . <br>
Obs.: Docker Desktop precisa está "rodando, running". <br>
Resultado: Imagem criada no Docker Desktop. Checar no menu "Images". 

### Criar o container do Postgres
Comando no PowerShell: docker run -d -p 5436:5432 -e POSTGRES_PASSWORD=*** -e POSTGRES_USER=postgres -e POSTGRES_DB=treinamento -e LANG=pt_BR.utf8 -e LC_ALL=pt_BR.UTF8 sql_pentarruda <br>
Resultado: Container criado no Docker Desktop. Checar no menu "Containers". 

### Instalação Dbeaver
[https://dbeaver.io/download/](https://dbeaver.io/download/) <br>
Passos para conectar no banco de dados (Treinamento) do Container: <br>
New database connection >> Select your database: PostgreSQL >> Preencher campos: <br>
Host: Localhost <br>
Port: 5436 <br>
Database: Treinamento <br>
Username: postgres <br>
Password: *** <br>
Em seguida: Test Connection >> Finish <br>
Banco de dados do Container conectado no Dbeaver.

### Instalação SQL Power Architect 
Ferramenta gráfica e de código aberto voltada para a modelagem de bancos de dados e design de Data Warehouses. <br>
[Instalar o software SQL Power Architect.](https://bestofbi.com/architect-download/) <br>
Outra ferramenta para modelagem de dados: <br>
[https://dbdiagram.io/home](https://dbdiagram.io/home)

## ✅ 5. Levantamento de Requisitos
Módulo 2. <br>
Canvas Model <br>
1. Etapa Pessoas: Identificar Objetivos, Metas, Fórmulas, Envolvidos, Ações.
2. Etapa Dados: Identificar as Métricas, Sistemas, Documentos. 
3. Etapa Analytics: Identificar Dashboards, Data Marts, Reports.
4. Pré homologação dos dados (Dados Área x TI).
5. 5W2H

## ✅ 6. Banco de Dados de Produção 

### Popular Banco de Dados
[Repositório GitHub, scripts para popular o bd.](https://github.com/kfreitasdev/Treinamento_sql) <br>
Obs.: Abrir Docker >> Start container referente a imagem: sql_pentarruda <br>

No Dbeaver,  database "treinamento2", foi utilizado como bd de produção: schema `public`. <br>
Obs.: Poderia ser criado schema: `oltp`. <br>

1. Baixar arquivo no caminho: <br> 
GitHub / Treinamento_sql / scripts_sql / scripts_ddl_criacao_de_tabelas.sql <br> 

2. Criar as tabelas: Rodar arquivo: scripts_ddl_criacao_de_tabelas.sql <br> 
[Arquivo salvo na pasta do projeto.](sql_files/1.scripts_ddl_criacao_de_tabelas.sql) <br>

3. Baixar arquivo no caminho: <br> 
GitHub / Treinamento_sql / scripts_sql / scripts_insert_tabelas.sql <br> 

4. Popular as tabelas (Inserir os dados): Rodar arquivo: scripts_insert_tabelas.sql <br> 
Obs.: Retirar de comentário (--) linha de código abaixo, para não ocorrer erro no INSERT INTO da tabela `payment`: <br>
`set timezone = 'Europe/Minsk';` <br>
[Arquivo salvo na pasta do projeto.](sql_files/2.scripts_insert_tabelas.sql) <br>

### Conectar Banco de Dados no SQL Power Architect
Passos: <br>
Conexões >> Adicionar conexão >> Nova conexão <br>
Preencher campos: <br>
Nome da conexão: DW_LOCADORA <br>
Tipo do banco de dados: PostgreSQL <br>
Hostname/Port/Database: localhost/5436/treinamento2 <br>
Nome do usuário: postgres <br>
Senha: *** <br>
Testar conexão <br>
OK <br>

Obs.: <br>
Caso ocorra falha na conexão, realizar os passos abaixo:
Baixar o driver JDBC mais recente, disponível em https://jdbc.postgresql.org/download/ <br>
File >> User Preferences >> Local Drivers JDBC >> PostgreSQL >> Adicionar JAR >> Buscar por arquivo, ex.: postgresql-42.7.15 <br>
Fechar SQL Power Architect. <br>
Abrir SQL Power Architect. <br>

## ✅ 7. Staging Area (Raw data)

```
-- Criação do schema staging
CREATE SCHEMA IF NOT EXISTS staging;

------CRIAÇÃO DA STAGING AREA USANDO LOOPING-------
DO $$ -- Inicia um bloco de código DO
DECLARE -- Declara uma variável r para manter os registros retornados pela consulta
    tabela RECORD;
BEGIN
    -- Informar o schema de origem das Tabelas
    FOR tabela IN (SELECT table_name FROM information_schema.tables WHERE table_schema = 'public') 
    LOOP
        EXECUTE 'CREATE TABLE staging.' || tabela.table_name || ' AS SELECT * FROM public.' || tabela.table_name;
    END LOOP; -- Finaliza o bloco de código principal
END $$; -- Finaliza o bloco de código DO

-- Resultado: Tabelas com dados populados na camada staging.
```

[Arquivo salvo na pasta do projeto.](sql_files/3.staging_area.sql) <br>

## ✅ 8. Data Warehouse

### Dimensão Tempo (CREATE TABLE & INSERT INTO)
[Passos no arquivo SQL: 4.Script_criacao_dimensao_tempo_dw.sql](sql_files/4.Script_criacao_dimensao_tempo_dw.sql)

### Dimensões: Ator, Filme, Loja, Cliente, Fato (CREATE TABLE)
[Passos no arquivo SQL: 5.scripts_ddl_criacao_demais_dimensoes_fato_dw.sql](sql_files/5.scripts_ddl_criacao_demais_dimensoes_fato_dw.sql)

### Dimensões: Ator, Filme, Loja, Cliente, Fato (INSERT INTO)
[Passos no arquivo SQL: 6.scripts_ddl_criacao_demais_dimensoes_fato_dw.sql](sql_files/6.%20scripts_ddl_insert_tabelas_dw.sql)

### Observações sobre a modelagem na camada dw (Joins entre as tabelas). <br>

`dim_ator`: Apenas tabelas da staging.actor. <br>

`dim_cliente`: JOIN (inner join) entre as tabelas: <br>
- staging.customer (cus)
- staging.address (a) 
- staging.city (ci)
- staging.country (co)

`dim_flime`: JOIN (inner join) entre as tabelas: <br>
- staging.film (f)
- staging.film_category (fc) 
- staging.language (la)
- staging.category_id (cat)

`dim_loja`: JOIN (inner join) entre as tabelas: <br>
- staging.store (s)
- staging.address (a) 
- staging.city (ci)
- staging.country (co)
- staging.staff (st)

`Fato, ft_aluguel_filmes`: JOIN (inner join) entre as tabelas: <br>
- staging.rental 
- staging.customer
- staging.inventory
- staging.store
- staging.film
- staging.film_actor
- staging.actor
- staging.payment
- dw.dim_tempo (dt1, dt2)
- dw.dim_cliente (Retornar o sk)
- dw.dim_loja (Retornar o sk)
- dw.dim_filme (Retornar o sk)
- dw.dim_ator (Retornar o sk)

### Stored Procedure (Automatizar a carga)

Os scripts SQL estão em [`sql_files/7.scripts_lab_procedures.sql`](sql_files/7.scripts_lab_procedures.sql). <br>

Foram desenvolvidas quatro procedures, executadas nesta ordem: <br>

| Ordem | Procedure            | Descrição                                      |
|-------|----------------------|------------------------------------------------|
| 1     | `truncar_staging()`  | Limpa as tabelas da área de staging            |
| 2     | `carregar_staging()` | Carrega os dados de origem na staging          |
| 3     | `truncar_dw()`       | Limpa as tabelas do Data Warehouse             |
| 4     | `carregar_dw()`      | Carrega os dados da staging no Data Warehouse  |

Execução: <br>

```sql
CALL truncar_staging();
CALL carregar_staging();
CALL truncar_dw();
CALL carregar_dw();
```

### 🌟 Modelagem do Date Warehouse
![Modelagem do Data Warehouse](images/modelagem_dw.JPG) <br>

Tabelas disponíveis para o `dataviz:` <br>
- dw.dim_ator;
- dw.dim_cliente;
- dw.dim_filme;
- dw.dim_loja;
- dw.dim_tempo dt ;
- dw.ft_aluguel_filmes faf;

## ✅ 9. Dataviz com Power BI
Realizar conexão do `PostgreSQL` com o `Power BI`. <br>
Realizar os passos abaixo no Power BI. <br>

![Conexão bd PostgresSQL com Power BI](images/conexao_postgres_pbi.JPG) <br>

Após conexão realizada, no Power BI escolher as tabelas do schema dw: <br>
- dim_ator
- dim_cliente
- dim_filme
- dim_loja
- dim_tempo
- ft_aluguel_filmes

Clique em Carregar (ou Transformar dados, se quiser ajustar antes). Dados disponíveis para criação dos visuais.

### Dashboard
O relatório gerencial em PDF foi gerado com o apoio do Claude (Anthropic) a partir dos dados da camada DW (esquema estrela) e serve como **referência de insights e de layout** para a camada de visualização. Ele consolida os principais indicadores do negócio, como receita, volume de locações, ticket médio, taxa de atraso nas devoluções e desempenho por loja, categoria, filme e país do cliente. <br>
<br>
A camada de visualização (dataviz) pode ser implementada em **Power BI** ou em outras ferramentas de BI, como Metabase e Streamlit, reaproveitando as métricas e a estrutura do relatório de referência. <br>
<br>
[Relatório gerencial em PDF, insights](report/dashboard.pdf) <br>
<br>
Obs.: Dica de vídeo para análise de dados com Claude Code, Time Hashtag Treinamentos. <br>
[Como Analisar Dados com Claude (Passo a Passo Completo)](https://www.youtube.com/watch?v=tiTSq7gZFb0)
<br>
<br>
[End] 🎆
<br>
### 👍 Meus contatos
- LinkedIn - [renato-malbuquerque](https://www.linkedin.com/in/renato-malbuquerque/)
- GitHub - [renato-albuquerque](https://github.com/renato-albuquerque)
- Discord - [Renato Albuquerque#0025](https://discordapp.com/users/992621595547938837)


