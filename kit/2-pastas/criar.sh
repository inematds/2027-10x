#!/usr/bin/env bash
# Cria a estrutura de pastas de um modelo, sempre com o mesmo exemplo (orçamentos de um pintor).
#   bash criar.sh <modelo> <pasta-nova>      bash criar.sh listar
# Modelos conferidos nas documentações oficiais em 18/12/2026 (fontes em FONTES.md).
set -euo pipefail

MODELOS="base claude codex antigravity gemini adk okf cursor copilot"
MODELO="${1:-}"; DEST="${2:-}"

if [ "$MODELO" = listar ]; then printf '%s\n' $MODELOS; exit 0; fi
case " $MODELOS " in *" $MODELO "*) ;; *) echo "uso: bash criar.sh <modelo> <pasta-nova>"; echo "modelos: $MODELOS"; exit 2 ;; esac
[ -n "$DEST" ] || { echo "Diga o nome da pasta nova."; exit 2; }
[ ! -e "$DEST" ] || { echo "Já existe: $DEST. Não sobrescrevo."; exit 1; }

grava() { mkdir -p "$(dirname "$DEST/$1")"; cat > "$DEST/$1"; }

instrucoes() {
  grava "$1" <<'EOF'
# Orçamentos da pintura

## O que é esta pasta
Os pedidos dos clientes entram em `entrada/` e os orçamentos prontos saem em `saida/`.

## Regras
- Preço e prazo vêm de `dados/precos.md`. Se faltar, pergunte. Não invente.
- Um orçamento por cliente, em uma página.
- Nada é enviado ao cliente sem a minha aprovação.

## Como conferir
O total tem de ser a soma dos itens.
EOF
}

skill() { # <pasta das skills>
  grava "$1/orcamento/SKILL.md" <<'EOF'
---
name: orcamento
description: Monta o orçamento de pintura de um cliente. Use quando chegar um pedido novo em entrada/.
---
1. Leia o pedido em `entrada/` e os preços em `dados/precos.md`.
2. Escreva `saida/orcamento-<cliente>.md` com itens, total, prazo e o que não está incluído.
3. Some os itens e confira o total antes de mostrar.
EOF
}

agente() { # <arquivo>
  grava "$1" <<'EOF'
---
name: revisor
description: Confere um orçamento pronto antes de ele ir para o cliente.
---
Compare o orçamento com o pedido e com `dados/precos.md`. Aponte o que falta e o total errado. Não reescreva.
EOF
}

comum() {
  grava dados/precos.md <<'EOF'
# Preços (exemplo inventado)
- Pintura de parede, duas demãos: R$ 25 por m²
- Massa corrida: R$ 18 por m²
EOF
  grava entrada/pedido-ana.md <<'EOF'
Ana (cliente inventada): pintar 40 m² de parede, duas demãos, com massa em 10 m².
EOF
  grava saida/.gitkeep </dev/null
}

case "$MODELO" in
  base)        instrucoes AGENTS.md ;;
  claude)      instrucoes CLAUDE.md; skill .claude/skills; agente .claude/agents/revisor.md
               grava .claude/settings.json <<'EOF'
{
  "permissions": { "ask": ["Bash"] }
}
EOF
               ;;
  codex)       instrucoes AGENTS.md; skill .agents/skills
               grava .codex/config.toml <<'EOF'
# Configuração só deste projeto. O Codex lê quando a pasta é marcada como confiável.
# Exemplo (tire o "#" para usar):
# approval_policy = "on-request"
EOF
               ;;
  antigravity) instrucoes AGENTS.md; skill .agents/skills; agente .agents/agents/revisor.md
               grava .agents/rules/nao-enviar.md <<'EOF'
---
trigger: always_on
---
Nada é enviado ao cliente sem a aprovação do dono.
EOF
               ;;
  gemini)      instrucoes GEMINI.md; skill .agents/skills; agente .gemini/agents/revisor.md
               grava .gemini/commands/orcamento.toml <<'EOF'
description = "Monta o orçamento do pedido em entrada/"
prompt = "Siga a skill orcamento para o pedido que está em entrada/."
EOF
               ;;
  adk)         grava orcamentos/__init__.py <<'EOF'
from . import agent
EOF
               grava orcamentos/agent.py <<'EOF'
# Agente do Google ADK (precisa de Python, do pacote google-adk e de uma chave em .env).
from google.adk.agents.llm_agent import Agent

root_agent = Agent(
    model="gemini-flash-latest",
    name="orcamentos",
    description="Monta orçamentos de pintura.",
    instruction="Monte o orçamento só com os preços informados. Se faltar preço, pergunte.",
)
EOF
               skill orcamentos/skills
               grava .gitignore <<'EOF'
.env
EOF
               ;;
  okf)         grava index.md <<'EOF'
# O que sabemos

- [Preços](precos.md): quanto custa cada serviço.
- [Como fazemos um orçamento](como-orcar.md)
EOF
               grava precos.md <<'EOF'
---
type: tabela de preços
title: Preços da pintura
---
Exemplo inventado. Parede, duas demãos: R$ 25 por m². Massa corrida: R$ 18 por m².
EOF
               grava como-orcar.md <<'EOF'
---
type: procedimento
title: Como fazemos um orçamento
---
Ler o pedido, usar os [preços](precos.md), somar, conferir e mostrar ao dono antes de enviar.
EOF
               ;;
  cursor)      instrucoes AGENTS.md
               grava .cursor/rules/nao-enviar.mdc <<'EOF'
---
description: Proteção de envio
alwaysApply: true
---
Nada é enviado ao cliente sem a aprovação do dono.
EOF
               ;;
  copilot)     instrucoes .github/copilot-instructions.md
               grava .github/instructions/orcamentos.instructions.md <<'EOF'
---
applyTo: "saida/**"
---
Todo orçamento tem itens, total, prazo e o que não está incluído.
EOF
               ;;
esac
if [ "$MODELO" = okf ]; then
  # OKF guarda conhecimento: o pedido e o orçamento pronto também viram arquivos com "type:".
  grava pedido-ana.md <<'EOF'
---
type: pedido de cliente
title: Pedido da Ana
---
Ana (cliente inventada): pintar 40 m² de parede, duas demãos, com massa em 10 m². Ver os [preços](precos.md).
EOF
else
  comum
fi

echo "Pronto: $DEST ($MODELO)"
( cd "$DEST" && find . -type f | sed 's|^\./|  |' | sort )
