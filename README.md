# Coffee Shop Sales Analysis

Projeto de plataforma de dados e análise do conjunto [Coffee Shop Sales](https://mavenanalytics.io/data-playground/coffee-shop-sales), da Maven Analytics.

## 📜 Sumário

1. [📌 Sobre o Projeto](#-sobre-o-projeto)
2. [⚙️ Tecnologias Utilizadas](#️-tecnologias-utilizadas)
3. [🚀 Como Executar](#-como-executar)
4. [📊 Estrutura do Projeto](#-estrutura-do-projeto)
5. [🗒️ Licença](#️-licença)
6. [📞 Contato](#-contato)

## 📌 Sobre o Projeto

A Maven Roasters é uma rede de cafeterias ficticia com 3 unidades em Nova Iorque, a proposta desse projeto é criar um pipeline de analytics end-to-end. O objetivo é extrair insights de negócio, identificar padrões de vendas e fornecer recomendações estratégicas para otimização operacional, além de responder as seguintes perguntas:

- Qual a tendência das vendas da Maven Roasters ao longo do tempo?
- Quais os dias da semana tem maior movimento? Consegue trazer uma justificativa?
- Quais os horários do dia com maior movimento? Essa tendência existe para todas as unidades?
- Quais os produtos mais e menos vendidos? Quais trazem maior receita para o negócio?

```mermaid
flowchart LR
    subgraph source["Sources"]
        excel[/"Excel"/]
    end

    subgraph ingestion["Ingestion"]
        dlt["dlt"]
    end

    subgraph storage["Storage"]
        raw[("Raw")]
        quality("Quality Gate")
        staging[("Staging")]
        quarantine["Quarantine"]
        mart[("Data Mart")]
    end

    subgraph consume["Serving"]
        reports["Relatórios"]
        viz["Power BI"]
    end

    excel --> dlt
    dlt --> raw
    raw --> quality

    quality -.->|Aprovado| staging
    quality -.->|Reprovado| quarantine

    staging --> mart

    mart --> reports & viz
```

## ⚙️ Tecnologias Utilizadas

- **Python 3.12+** e **uv** para o ambiente e dependências.
- **pandas** e **openpyxl** para converter arquivos Excel em CSV.
- **dlt** para carregar os dados no PostgreSQL.
- **PostgreSQL 17** como banco de dados, iniciado pelo Docker Compose.
- **dbt Core**, **dbt-postgres** e **dbt_utils** para transformação, documentação e testes dos modelos.
- **Loguru** para registrar a execução da ingestão.

## 🚀 Como Executar
`WIP`

## 📊 Estrutura do Projeto

```text
.
├── data/
│   ├── raw/                 # Arquivos Excel de entrada
│   ├── processed/           # CSVs gerados para ingestão
│   └── database/            # Arquivos de banco locais
├── dwh/
│   ├── models/
│   │   ├── quality/         # Validação, quarantine e fonte raw
│   │   ├── staging/         # Vendas aprovadas
│   │   ├── intermediate/    # Enriquecimento das vendas
│   │   └── marts/           # Dimensões, fato e relatório
│   ├── dbt_project.yml
│   └── profiles.yml
├── dashboard/               # Relatório e modelo semântico do Power BI
├── src/
│   ├── ingestion.py         # Pipeline dlt
│   └── utils.py             # Conversão de Excel para CSV
├── docker-compose.yml      # PostgreSQL local
├── pyproject.toml          # Dependências e configuração Python
└── README.md
```

## 🗒️ Licença

Este projeto está licenciado sob a MIT License. Consulte [LICENSE.md](LICENSE.md) para ver os termos.

## 📞 Contato

- LinkedIn: https://www.linkedin.com/in/datalopes1
- Portfolio: https://datalopes1.github.io/
- E-mail: datalopes1@proton.me
