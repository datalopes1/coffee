# Coffee Shop Sales Analysis
Projeto com objetivo de criar uma plataforma de dados com os dataset [Coffee Shop Sales](https://mavenanalytics.io/data-playground/coffee-shop-sales) da Maven Analytics. 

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
`WIP`

## 🚀 Como Executar
`WIP`

## 📊 Estrutura do Projeto
`WIP`

## 🗒️ Licença
Este projeto está licenciado sob a MIT License - veja o arquivo [LICENSE](LICENSE.md) para mais detalhes.

## 📞 Contato
- LinkedIn: https://www.linkedin.com/in/datalopes1
- Portfolio: https://datalopes1.github.io/
- E-mail: datalopes1@proton.me
