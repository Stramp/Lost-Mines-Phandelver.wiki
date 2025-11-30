#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Script para mover Milestone e Label do cabeçalho das micro-tarefas para o header do arquivo
"""

import os
import re
from pathlib import Path

BASE_DIR = Path(__file__).parent

# Mapeamento de categorias para labels
CATEGORY_LABELS = {
    "01-fundacao": ["infraestrutura", "fundacao"],
    "02-data-tables": ["data-tables", "data-driven"],
    "03-criacao-personagem": ["criacao-personagem", "personagem"],
    "04-vertical-slice": ["vertical-slice", "gameplay"],
    "05-data-tables": ["data-tables", "expansao"],
    "06-combate": ["combate", "gameplay"],
    "07-personagem": ["personagem", "sistemas"],
    "08-equipamento": ["equipamento", "inventario"],
    "09-spellcasting": ["spellcasting", "magias"],
    "10-rest": ["rest", "recuperacao"],
    "11-dialogos-quests": ["dialogos", "quests", "narrativa"],
    "12-ia": ["ia", "comportamento"],
    "13-economia-loot": ["economia", "loot"],
    "14-progressao": ["progressao", "xp"],
    "15-capitulo-1": ["conteudo", "capitulo-1"],
    "16-capitulo-2": ["conteudo", "capitulo-2"],
    "17-capitulo-3": ["conteudo", "capitulo-3"],
    "18-capitulo-4": ["conteudo", "capitulo-4"],
    "19-ui-ux": ["ui", "ux"],
    "20-audio": ["audio"],
    "21-polimento": ["polimento", "balanceamento"],
    "22-finalizacao": ["finalizacao"]
}

# Mapeamento de fases para milestones
PHASE_MILESTONES = {
    "fase-1": "Fase 1: Começo",
    "fase-2": "Fase 2: Meio",
    "fase-3": "Fase 3: Fim"
}

def get_milestone_from_path(file_path):
    """Extrai o milestone baseado no caminho do arquivo"""
    path_parts = file_path.parts
    for part in path_parts:
        if part.startswith("fase-"):
            return PHASE_MILESTONES.get(part, f"Fase {part.split('-')[1]}")
    return "Fase 1: Começo"  # Default

def get_labels_from_path(file_path):
    """Extrai os labels baseados no caminho do arquivo"""
    path_parts = file_path.parts
    labels = []
    
    # Procura pela categoria no caminho
    for part in path_parts:
        if part in CATEGORY_LABELS:
            labels.extend(CATEGORY_LABELS[part])
            break
    
    # Adiciona label de prioridade baseado na fase
    if "fase-1" in str(file_path):
        labels.append("prioridade-alta")
    elif "fase-2" in str(file_path):
        labels.append("prioridade-media")
    elif "fase-3" in str(file_path):
        labels.append("prioridade-baixa")
    
    # Remove duplicatas mantendo ordem
    seen = set()
    unique_labels = []
    for label in labels:
        if label not in seen:
            seen.add(label)
            unique_labels.append(label)
    
    return unique_labels if unique_labels else ["geral"]

def move_milestone_label_to_header(file_path):
    """Move milestone e label para o header e remove das micro-tarefas"""
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            content = f.read()
        
        original_content = content
        
        # Encontra milestone e labels para este arquivo
        milestone = get_milestone_from_path(file_path)
        labels = get_labels_from_path(file_path)
        labels_str = ", ".join(labels)
        
        # Verifica se já tem no header (após Prioridade)
        header_pattern = r'(\*\*Prioridade:\*\* [^\n]+)\n'
        header_match = re.search(header_pattern, content)
        
        if header_match:
            # Verifica se já tem Milestone e Label no header
            if "**Milestone:**" not in content[:500]:  # Verifica apenas no início do arquivo
                # Adiciona Milestone e Label após Prioridade
                new_header = f"{header_match.group(1)}\n**Milestone:** {milestone}\n**Label:** {labels_str}\n"
                content = re.sub(header_pattern, new_header, content, count=1)
        
        # Remove Milestone e Label das micro-tarefas
        # Padrão: linha com - **Milestone:** seguida de linha com - **Label:**
        task_pattern = r'(\n  - \*\*Milestone:\*\* [^\n]+\n  - \*\*Label:\*\* [^\n]+\n)'
        content = re.sub(task_pattern, '\n', content)
        
        if content != original_content:
            with open(file_path, 'w', encoding='utf-8') as f:
                f.write(content)
            return True
    except Exception as e:
        print(f"  ERRO ao processar {file_path}: {e}")
    return False

def main():
    """Função principal"""
    print("Encontrando todos os arquivos de ciclos...")
    
    # Encontra todos os arquivos .md nas pastas de ciclos
    cycle_files = []
    for phase_dir in ['fase-1', 'fase-2', 'fase-3']:
        phase_path = BASE_DIR / phase_dir
        if phase_path.exists():
            cycle_files.extend(phase_path.rglob('*.md'))
    
    print(f"Encontrados {len(cycle_files)} arquivos de ciclos")
    
    updated_count = 0
    for cycle_file in cycle_files:
        if move_milestone_label_to_header(cycle_file):
            updated_count += 1
            print(f"  Atualizado: {cycle_file.relative_to(BASE_DIR)}")
    
    print(f"\nProcesso concluido!")
    print(f"  - {updated_count} arquivos atualizados")

if __name__ == '__main__':
    main()

