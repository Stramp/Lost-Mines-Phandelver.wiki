# Ciclo 1.8: Câmera Top-Down MVP

**Fase:** 1 - Começo  
**Categoria:** 1. Fundação Técnica e Infraestrutura  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar câmera top-down funcional que segue o personagem.
>
> **Critério de Sucesso:** Câmera segue personagem e tem limites de área.
>
> **Tempo Estimado:** 4-6 horas
>
> **Dependências:** 
> - Ciclo 1.1 (Setup Projeto) ✅
> - Ciclo 1.7 (Sistema de Input MVP)

>___
</details>

---

## 🎯 MVP: Câmera Top-Down Funcional

### Micro-Tarefas

- [ ] **1.8.1** Criar CameraActor ou CameraComponent (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** infraestrutura, fundacao, prioridade-alta
  - Decidir entre Actor ou Component
  - Criar classe base
  - Configurar câmera
  - Verificar criação

- [ ] **1.8.2** Configurar projeção ortográfica (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** infraestrutura, fundacao, prioridade-alta
  - Configurar projeção ortográfica
  - Ajustar tamanho da view
  - Testar projeção
  - Verificar visual

- [ ] **1.8.3** Implementar seguir personagem (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** infraestrutura, fundacao, prioridade-alta
  - Implementar lógica de seguir
  - Configurar offset
  - Testar seguimento
  - Ajustar suavidade

- [ ] **1.8.4** Implementar limites de área (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** infraestrutura, fundacao, prioridade-alta
  - Definir limites do nível
  - Implementar restrição de movimento
  - Testar limites
  - Verificar que câmera não sai da área

- [ ] **1.8.5** Testar câmera no editor (1h)
  - **Milestone:** Fase 1: Começo
  - **Label:** infraestrutura, fundacao, prioridade-alta
  - Testar seguimento
  - Testar limites
  - Testar projeção
  - Verificar que tudo funciona

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Câmera criada e configurada
- [ ] Projeção ortográfica funciona
- [ ] Seguir personagem funciona
- [ ] Limites de área funcionam
- [ ] Testes passam

**Validação:** Câmera deve seguir o personagem suavemente, manter projeção ortográfica e respeitar limites de área.

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 1.9:** Sistema de Física MVP
- **Ciclo 4.1:** Mapa Básico MVP

---

**Última atualização:** 2024-12-27

