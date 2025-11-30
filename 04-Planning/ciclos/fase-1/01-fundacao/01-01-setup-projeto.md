# Ciclo 1.1: Setup Projeto

**Fase:** 1 - Começo  
**Categoria:** 1. Fundação Técnica e Infraestrutura  
**Status:** ⏳ Pendente  
**Prioridade:** 🔴 Crítica
**Milestone:** Fase 1: Começo
**Label:** infraestrutura, fundacao, prioridade-alta

---

<details open>
<summary style="background-color: #e8e8e8; padding: 4px 8px; border-radius: 4px;"><b>📊 Visão Geral</b></summary>

> **Objetivo:** Criar e configurar projeto Unreal Engine 5.7 com estrutura base funcional.
>
> **Critério de Sucesso:** Projeto compila e roda sem erros.
>
> **Tempo Estimado:** 5-7 horas (soma das micro-tarefas: 7h)
>
> **WIP:** Máximo 1-2 tarefas simultâneas
>
> **Dependências:** Nenhuma (ciclo inicial)

>___
</details>

---

## 🎯 MVP: Projeto Funcional

### Micro-Tarefas

- [ ] **1.1.1** Criar estrutura de pastas base (Source/, Content/, Config/) (2h)
  - Criar pasta `Source/MyProject2/`
  - Criar pasta `Content/`
  - Criar pasta `Config/`
  - Verificar estrutura criada

- [ ] **1.1.2** Configurar .uproject e módulos (1h)
  - Criar arquivo `.uproject`
  - Configurar módulo principal
  - Verificar configuração

- [ ] **1.1.3** Configurar .Build.cs com dependências mínimas (2h)
  - Criar `MyProject2.Build.cs`
  - Adicionar dependências básicas (Core, CoreUObject, Engine)
  - Verificar sintaxe

- [ ] **1.1.4** Gerar arquivos de projeto (RunUBT) (1h)
  - Executar `RunUBT.bat -projectfiles`
  - Verificar arquivos gerados
  - Verificar se compila

- [ ] **1.1.5** Verificar compilação inicial (1h)
  - Compilar projeto
  - Verificar que compila sem erros
  - Verificar que abre no editor

---

## ✅ Definition of Done

**Ciclo não está "pronto" até que:**

- [ ] Código implementado e testado
- [ ] Projeto compila sem erros
- [ ] Documentação GDD/TDD atualizada (se aplicável)
- [ ] CHANGELOG.md atualizado (se mudança significativa)

**Documentação Correspondente:**

Este ciclo atualiza:
- [TDD: Setup](02-TDD/05-guias/setup/setup) - Guia de setup do projeto
- [TDD: Arquitetura Base](02-TDD/01-arquitetura) - Estrutura de pastas e módulos

**Ação:** Atualizar documentos acima ao completar este ciclo.

---

## ✅ Critério de Sucesso

**Ciclo completo quando:**

- [x] Projeto criado com estrutura de pastas correta
- [x] Arquivo `.uproject` configurado
- [x] Arquivo `.Build.cs` configurado
- [x] Projeto compila sem erros
- [x] Projeto abre no editor Unreal Engine 5.7
- [ ] Documentação atualizada (Definition of Done)

**Validação:** Projeto deve abrir no editor e compilar sem erros ou warnings críticos.

---

## 🔄 Expansões Futuras

Após MVP funcionar:

- **Expansão 1:** Configurar módulos adicionais
- **Expansão 2:** Configurar plugins essenciais
- **Expansão 3:** Configurar settings de build otimizados

---

## 🔄 Próximos Ciclos

Após completar este ciclo:

- **Ciclo 1.2:** Sistema de Logging MVP
- **Ciclo 1.3:** Arquitetura de Componentes MVP

---

**Última atualização:** 2024-12-27

