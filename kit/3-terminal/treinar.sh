#!/usr/bin/env bash
# Treino de terminal: 8 missões numa pasta de brinquedo. Nada fora dela é tocado.
#   bash treinar.sh preparar [pasta]   cria a pasta de treino (padrão: ./treino)
#   bash treinar.sh conferir [pasta]   mostra o que já foi feito
set -euo pipefail
ACAO="${1:-}"; PASTA="${2:-treino}"

preparar() {
  if [ -e "$PASTA" ]; then echo "Já existe: $PASTA. Escolha outro nome."; exit 1; fi
  mkdir -p "$PASTA/entrada"
  printf 'pao\nleite\ncafe\n' > "$PASTA/entrada/compras.txt"
  printf 'Reuniao terca as 14h\nPrazo do orcamento: sexta\n' > "$PASTA/entrada/notas.txt"
  cat > "$PASTA/MISSOES.md" <<'EOF'
# Missões (rode os comandos dentro desta pasta)

1. Veja onde você está e o que há aqui:            pwd   ·   ls
2. Crie a pasta do projeto:                        mkdir projeto
3. Copie as compras para lá:                       cp entrada/compras.txt projeto/
4. Acrescente um item na lista copiada:            echo "arroz" >> projeto/compras.txt
5. Leia o arquivo:                                 cat projeto/compras.txt
6. Ache a linha que fala de prazo e guarde:        grep -i prazo entrada/notas.txt > projeto/prazo.txt
7. Crie as instruções do projeto:                  echo "# Regras" > projeto/AGENTS.md
8. Guarde uma versão com o Git:                    cd projeto && git init && git add -A && git commit -m "primeira versao"

Na missão 8, se o Git pedir nome e e-mail, siga o que ele escrever na tela.

## Conferir o que você fez
Copie e rode (funciona de qualquer pasta):
EOF
  local eu onde
  eu="$(cd "$(dirname "$0")" && pwd)/$(basename "$0")"; onde="$(cd "$PASTA" && pwd)"
  printf '\n    bash "%s" conferir "%s"\n' "$eu" "$onde" >> "$PASTA/MISSOES.md"
  echo "Pasta de treino pronta: $PASTA"
  echo "Agora entre nela:   cd \"$onde\""
  echo "E leia as missões:  cat MISSOES.md"
}

conferir() {
  [ -d "$PASTA" ] || { echo "Não achei a pasta $PASTA. Rode 'preparar' primeiro."; exit 1; }
  local feitas=0
  ok() { if eval "$2" >/dev/null 2>&1; then echo "feito  $1"; feitas=$((feitas+1)); else echo "falta  $1"; fi; }
  ok "2 pasta projeto"            '[ -d "$PASTA/projeto" ]'
  ok "3 compras copiadas"         'grep -qx cafe "$PASTA/projeto/compras.txt"'
  ok "4 item acrescentado"        'grep -qix arroz "$PASTA/projeto/compras.txt"'
  ok "6 prazo separado"           'grep -qi prazo "$PASTA/projeto/prazo.txt"'
  ok "7 instruções do projeto"    '[ -s "$PASTA/projeto/AGENTS.md" ]'
  ok "8 versão no Git"            '[ -d "$PASTA/projeto/.git" ] && git -C "$PASTA/projeto" rev-parse HEAD'
  echo "$feitas de 6 conferidas (as missões 1 e 5 são só de olhar)."
  [ "$feitas" -eq 6 ]
}

case "$ACAO" in
  preparar) preparar ;;
  conferir) conferir ;;
  *) echo "uso: bash treinar.sh preparar|conferir [pasta]"; exit 2 ;;
esac
