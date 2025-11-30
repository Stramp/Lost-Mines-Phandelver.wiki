# Ciclo 4.1: Mapa Básico MVP

**Fase:** 1 - Começo  
**Categoria:** 4. Vertical Slice - Cragmaw Hideout  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** vertical-slice, gameplay, mapa, level-design, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar nível básico (1 sala) para vertical slice com geometria, colisões e iluminação.
>
> **Critério de Sucesso:** Nível navegável com colisões funcionando e iluminação básica.
>
> **Tempo Estimado:** 4-6 horas (soma das micro-tarefas: 5h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** 
> - Ciclo 1.1 (Setup Projeto) ✅
> - Ciclo 1.10 (Sistema de Iluminação MVP)

>___
</details>

---

## 🎯 MVP: Mapa Básico Navegável

### Micro-Tarefas

- [ ] **4.1.1** Criar nível básico (1 sala) (1h)
  - Criar novo nível no editor
  - Criar sala básica (Box Brush)
  - Configurar tamanho da sala
  - Verificar nível criado

- [ ] **4.1.2** Adicionar geometria básica (paredes, chão) (1h)
  - Adicionar chão (Floor)
  - Adicionar paredes (Walls)
  - Adicionar teto (opcional)
  - Verificar geometria

- [ ] **4.1.3** Configurar colisões (1h)
  - Configurar BlockAll para geometria
  - Testar colisões
  - Verificar que personagem não atravessa
  - Ajustar se necessário

- [ ] **4.1.4** Adicionar iluminação básica (1h)
  - Adicionar DirectionalLight
  - Configurar iluminação ambiente
  - Ajustar intensidade
  - Verificar iluminação

- [ ] **4.1.5** Testar navegação (1h)
  - Colocar personagem no nível
  - Testar movimento
  - Testar colisões
  - Verificar que tudo funciona
  - Documentar problemas

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Nível funcional no editor
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [GDD: Level Design](01-GDD/06-level-design/layouts-mapas) - Layouts e mapas
- [TDD: Level Setup](02-TDD/05-guias/setup) - Setup de níveis

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [ ] Nível básico criado (1 sala)
- [ ] Geometria básica adicionada
- [ ] Colisões funcionam
- [ ] Iluminação básica funciona
- [ ] Navegação testada e funcional
- [ ] Documentação atualizada (Definition of Done)

**Validação:** Personagem deve conseguir se mover dentro da sala sem atravessar paredes, com iluminação adequada.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Adicionar mais salas
- **Expansão 2:** Adicionar corredores
- **Expansão 3:** Adicionar portas
- **Expansão 4:** Adicionar decoração básica

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 4.2:** Personagem Controlável MVP
- **Ciclo 4.3:** Sistema de Combate Básico MVP

---

**Última atualização:** 2024-12-27

