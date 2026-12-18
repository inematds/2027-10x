#!/usr/bin/env bash
# Testa o kit numa pasta temporária: os 9 modelos e o treino de terminal.
set -uo pipefail
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
FALHAS=0; TOTAL=0
t() { TOTAL=$((TOTAL+1)); if eval "$2" >/dev/null 2>&1; then echo "ok     $1"; else echo "FALHOU $1"; FALHAS=$((FALHAS+1)); fi; }
C="$RAIZ/kit/2-pastas/criar.sh"; TR="$RAIZ/kit/3-terminal/treinar.sh"

declare -A ESPERADO=(
  [base]="AGENTS.md"
  [claude]="CLAUDE.md .claude/skills/orcamento/SKILL.md .claude/agents/revisor.md .claude/settings.json"
  [codex]="AGENTS.md .agents/skills/orcamento/SKILL.md .codex/config.toml"
  [antigravity]="AGENTS.md .agents/skills/orcamento/SKILL.md .agents/agents/revisor.md .agents/rules/nao-enviar.md"
  [gemini]="GEMINI.md .agents/skills/orcamento/SKILL.md .gemini/agents/revisor.md .gemini/commands/orcamento.toml"
  [adk]="orcamentos/agent.py orcamentos/__init__.py orcamentos/skills/orcamento/SKILL.md .gitignore dados/precos.md entrada/pedido-ana.md"
  [okf]="index.md precos.md como-orcar.md pedido-ana.md"
  [cursor]="AGENTS.md .cursor/rules/nao-enviar.mdc"
  [copilot]=".github/copilot-instructions.md .github/instructions/orcamentos.instructions.md"
)
for m in $(bash "$C" listar); do
  t "$m: cria" 'bash "$C" $m "$T/$m"'
  for f in ${ESPERADO[$m]}; do t "$m: $f" '[ -s "$T/$m/$f" ]'; done
done
t "não sobrescreve pasta que existe"  '! bash "$C" claude "$T/claude"'
t "modelo desconhecido é recusado"    '! bash "$C" nada "$T/x"'
t "json do claude é válido"           'python3 -m json.tool "$T/claude/.claude/settings.json"'
t "python do adk compila"             'python3 -c "import ast,sys;ast.parse(open(sys.argv[1]).read())" "$T/adk/orcamentos/agent.py"'
t "treino: prepara"                   'bash "$TR" preparar "$T/treino"'
t "treino: sem fazer, não passa"      '! bash "$TR" conferir "$T/treino"'
(
  cd "$T/treino" && mkdir projeto && cp entrada/compras.txt projeto/ && echo arroz >> projeto/compras.txt \
  && grep -i prazo entrada/notas.txt > projeto/prazo.txt && echo "# Regras" > projeto/AGENTS.md && cd projeto \
  && git init -q && git add -A && git -c user.name=teste -c user.email=teste@exemplo.invalid commit -qm v1
) >/dev/null 2>&1
t "treino: feito, passa"              'bash "$TR" conferir "$T/treino"'

echo; echo "$((TOTAL-FALHAS)) de $TOTAL testes passaram."
[ "$FALHAS" -eq 0 ]
