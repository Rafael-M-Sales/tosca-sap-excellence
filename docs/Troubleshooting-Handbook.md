# 🔧 Manual de Resolução de Incidentes (Troubleshooting)
**Autor:** Rafael M. Sales
**Escopo:** Ecossistema Tricentis Tosca & SAP

Este guia aborda os problemas mais comuns encontrados na administração da plataforma e como resolvê-los.

---

## 1. Falha de Scripting SAP GUI
**Sintoma:** O Tosca não consegue "escanear" objetos dentro do SAP, identificando apenas a janela principal.
**Causa:** Scripting desabilitado no Client ou Server.
**Resolução:**
1. Verifique as configurações do servidor (ver `SAP-S4HANA-Automation-Guide.md`).
2. No Client SAP: `Options` > `Accessibility & Scripting` > `Scripting` > Marque `Enable scripting`.
3. Desmarque as opções de notificação para execuções unattended.

---

## 2. Erro de Conexão com DEX Agent (AWS)
**Sintoma:** O Jenkins tenta disparar o teste mas o agente DEX aparece como 'Disconnected'.
**Causa:** Portas bloqueadas ou serviço do agente parado.
**Resolução:**
1. Verifique se o **Security Group** na AWS permite a porta `80` (DEX Server) e as portas de comunicação RDP.
2. Acesse o agente e reinicie o serviço `Tricentis.Tosca.DistributedExecution.Agent`.
3. Verifique o log em `C:\ProgramData\TRICENTIS\Tosca Testsuite\7.0.0\logs`.

---

## 3. Conflito de Workspace (Lock Issues)
**Sintoma:** "Objective is locked by another user".
**Causa:** O processo do Tosca CI não finalizou o check-in corretamente.
**Resolução:**
1. No Tosca Commander (Admin), utilize a aba `Management` para forçar a liberação do objeto.
2. Garante que o pipeline Jenkins possui um bloco `post { always { ... } }` para limpar sessões.

---

## 4. Análise de Logs Corporativos
- **Tosca Distribution Server Log**: `C:\inetpub\wwwroot\DistributionServer\logs`.
- **License Server Log**: Log do servidor de licenças para validar assentos disponíveis.
- **Event Viewer**: Verifique `Windows Logs` > `Application` para falhas do executável `ToscaCommander.exe`.
