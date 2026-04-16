# 📑 Guia de Automação SAP S/4HANA (Fiori & GUI)
**Autor:** Rafael M. Sales
**Versão:** 1.0

Este guia estabelece os padrões técnicos para a automação do SAP S/4HANA utilizando o Tricentis Tosca, garantindo resiliência e alta taxa de cobertura.

---

## 1. Habilitação de Scripting (Server-Side)
Para que o Tosca possa identificar objetos do SAP GUI, o scripting deve estar habilitado nos servidores de QA/DEV.

**Transação:** `RZ11`
- `sapgui/user_scripting` = `TRUE`
- `sapgui/user_scripting_disable_recording` = `FALSE`
- `sapgui/user_scripting_force_notification` = `FALSE`

---

## 2. Automação SAP Fiori (Web-Based)
O SAP Fiori deve ser automatizado utilizando o **Tosca XScan** com o engine HTML/XBrowser.

### Melhores Práticas:
- **Identificação Estável**: Evite IDs dinâmicos gerados pelo SAP UI5. Priorize `TechnicalID`, `Name` ou atributos ARIA.
- **Model-Based Design**: Crie módulos reutilizáveis para componentes comuns do Fiori (ex: Shell Header, Search Bar, Tiles).
- **Steering**: Utilize o `SAP Engine 3.0` para interações avançadas em tabelas Fiori.

---

## 3. Integração SAP Cloud ALM
A sincronização com o **SAP Cloud ALM** deve seguir o fluxo de conformidade:

1. **Requisitos**: Importados do Solution Manager ou definidos no Cloud ALM.
2. **Mapeamento**: O `Test Case` no Tosca deve estar vinculado ao ID do requisito no ALM.
3. **Execução**: Gatilhos via Jenkins (ver `scripts/jenkins-pipeline.groovy`).
4. **Resultados**: Notificação automática via API após a conclusão da suíte de regressão.

---

## 4. Testes de Regressão e Risk-Based
- **LiveCompare**: Utilize para identificar as transações afetadas por Service Packs da SAP.
- **Data Integrity**: Garanta que as migrações Greenfield/Brownfield não corrompam os dados mestre do SAP.
