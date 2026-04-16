# 🛡️ Tosca & SAP Testing Excellence Framework — Hybrid Infrastructure

![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)
![Tricentis Tosca](https://img.shields.io/badge/Tricentis-Tosca-blue?style=flat&logo=tricentis&logoColor=white)
![SAP S/4HANA](https://img.shields.io/badge/SAP-S%2F4HANA-008FD3?style=flat&logo=sap&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Cloud-%23FF9900?style=flat&logo=amazon-aws&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-CI%2FCD-D24939?style=flat&logo=jenkins&logoColor=white)

Este repositório é um framework de portfólio focado na **Governança, Infraestrutura e Automação de Testes** em ecossistemas de missão crítica. Ele demonstra advanced proficiency na administração do **Tricentis Tosca**, integração com **SAP Cloud ALM** e orquestração de ambientes híbridos (On-Premise + AWS Cloud).

---

## 🏗️ Arquitetura Híbrida de Testes

O framework utiliza uma arquitetura descentralizada para maximizar a escalabilidade através do **Tosca DEX (Distributed Execution)**.

```mermaid
graph LR
    subgraph "🏢 On-Premise Data Center"
        TS[Tosca Server / Repository]
        DB[(SQL Server Repository)]
    end
    
    subgraph "☁️ AWS Cloud"
        Jenkins[Jenkins Master]
        subgraph "Auto Scaling Group"
            DEX1[Tosca DEX Agent 1]
            DEX2[Tosca DEX Agent 2]
        end
    end
    
    subgraph "🛰️ SAP Ecosystem"
        S4[SAP S/4HANA]
        CALM[SAP Cloud ALM]
    end

    Jenkins -- trigger --> DEX1
    DEX1 -- execute --> S4
    DEX1 -- report --> TS
    TS -- sync --> CALM
```

---

## 📋 Índice

- [Tecnologias de Infraestrutura](#-tecnologias-de-infraestrutura)
- [Estratégia de Integração SAP](#-estratégia-de-integração-sap)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Pipelines de CI/CD](#-pipelines-de-cicd)
- [Guias de Governança](#-guias-de-governança)

---

## 🛠 Tecnologias de Infraestrutura

| Tecnologia | Finalidade | Descrição |
|---|---|---|
| **Tricentis Tosca** | Automação Core | Engine de automação model-based para UI e API. |
| **SAP Cloud ALM** | Gestão de Ciclo de Vida | Centralização de requisitos e execução de testes SAP. |
| **AWS EC2** | Escalabilidade DEX | Hospedagem dinâmica de agentes de execução distribuída. |
| **Terraform** | IaaC | Provisionamento automático de infraestrutura de teste. |
| **PowerShell** | Administração | Automação de instalação e manutenção de agentes no Windows. |

---

## 🚀 Estratégia de Integração SAP Cloud ALM

A integração foca na visibilidade total do projeto no **SAP Cloud ALM**, permitindo que os resultados do Tosca sejam sincronizados automaticamente para assegurar a conformidade em ambientes S/4HANA.

### Key Features:
- **Change Impact Analysis**: Integração com LiveCompare para testar apenas o que mudou no SAP.
- **Continuous Execution**: Gatilhos automáticos via Jenkins após o transporte de packages no SAP.
- **Reporting em Tempo Real**: Dashboard unificado no Cloud ALM para Business Users.

---

## 📁 Estrutura do Projeto

```
tosca-sap-excellence/
├── docs/                 # Documentação de Governança
│   ├── SAP-S4HANA-Automation-Guide.md
│   └── Troubleshooting-Handbook.md
├── infrastructure/       # Infraestrutura como Código
│   └── deploy-agents-aws.tf
├── scripts/              # Automação de Adm e CI/CD
│   ├── jenkins-pipeline.groovy
│   └── tosca-silent-install.ps1
└── README.md
```

---

## 👨‍🏫 Foco em Engenharia e Governança

Diferente de projetos de automação simples, este framework foca na **estabilidade da plataforma**:
- **DEX Optimized**: Configuração de agentes em AWS para paralelismo massivo.
- **Silent Deployment**: Scripts para rollout de patches do Tosca sem intervenção manual.
- **SAP Scripting Compliance**: Guias para habilitação segura de automação em ambientes SAP.

---

## 👤 Autor

**Rafael M. Sales** — Especialista em Automação de Testes e Governança SAP.

---

## 📄 Licença
Este projeto está sob a licença MIT.
