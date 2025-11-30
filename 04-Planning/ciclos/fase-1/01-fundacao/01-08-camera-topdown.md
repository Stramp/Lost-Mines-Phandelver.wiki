# Ciclo 1.8: Câmera Top-Down MVP

**Fase:** 1 - Começo  
**Categoria:** 1. Fundação Técnica e Infraestrutura  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** infraestrutura, fundacao, prioridade-alta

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
  - Decidir entre Actor ou Component
  - Criar classe base
  - Configurar câmera
  - Verificar criação

- [ ] **1.8.2** Configurar projeção ortográfica (1h)
  - Configurar projeção ortográfica
  - Ajustar tamanho da view
  - Testar projeção
  - Verificar visual

- [ ] **1.8.3** Implementar seguir personagem (1h)
  - Implementar lógica de seguir
  - Configurar offset
  - Testar seguimento
  - Ajustar suavidade

- [ ] **1.8.4** Implementar limites de área (1h)
  - Definir limites do nível
  - Implementar restrição de movimento
  - Testar limites
  - Verificar que câmera não sai da área

- [ ] **1.8.5** Testar câmera no editor (1h)
  - Testar seguimento
  - Testar limites
  - Testar projeção
  - Verificar que tudo funciona

---

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Câmera top-down funcional
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Câmera](01-GDD/02-mecanicas/camera) - Design de câmera
- [GDD: Level Design](01-GDD/06-level-design) - Perspectiva top-down
- [TDD: Camera System](02-TDD/01-arquitetura/sistemas) - Sistema técnico de câmera

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## 📝 Modelo Objeto-Ação-Reação (Alinhado com Compêndio)

**Câmera Top-Down - Descrição Técnica:**

- **Objeto:** CameraComponent com projeção ortográfica
- **Estado Inicial:** Câmera fixa acima do personagem
- **Ação do Sistema:** Personagem se move
- **Reação do Sistema:**
  1. Calcular nova posição: `CameraPosition = PlayerPosition + Offset(0, 0, Height)`
  2. Aplicar suavização: `CameraPosition = Lerp(CurrentPosition, TargetPosition, SmoothSpeed)`
  3. Verificar limites: `IF CameraPosition.X < MinX THEN CameraPosition.X = MinX`
  4. Atualizar posição da câmera: `SetActorLocation(CameraPosition)`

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

