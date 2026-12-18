# Playbook: da pasta vazia ao seu primeiro agente numa pasta

## O que você vai construir

Uma pasta que um agente de IA entende: você põe um pedido em `entrada/`, o agente escreve o resultado em `saida/`
seguindo as suas regras, e você confere.

```
pedido ──> entrada/ ──> agente (lê AGENTS.md + dados/ + skill) ──> saida/ ──> você confere
```

## Antes de começar

- Bash (o terminal do Linux e do Mac; no Windows, Git Bash ou WSL) e Git. Testado só em Linux, em 18/12/2026.
- Para o passo 6, um agente que leia pastas (Codex, Claude Code, Antigravity…). Várias ferramentas são pagas.

## A árvore final (modelo codex)

```
meus-orcamentos/
  AGENTS.md                          regras que o agente lê sempre
  .agents/skills/orcamento/SKILL.md  a receita do orçamento
  .codex/config.toml                 configuração do projeto (opcional; só o criar.sh gera)
  dados/precos.md                    os seus preços
  entrada/pedido-ana.md              o que chegou
  saida/                             o que o agente entrega
```

## Passos

### 1. Criar a pasta · 🧠

```bash
mkdir meus-orcamentos && cd meus-orcamentos
mkdir -p dados entrada saida .agents/skills/orcamento
```
Conferir: `ls -A` → `.agents  dados  entrada  saida`

### 2. Escrever as regras · 🧠

Crie `AGENTS.md` com um editor de texto simples (no terminal, `nano AGENTS.md`: cole, `Ctrl+O` e `Enter` para salvar,
`Ctrl+X` para sair). Confira que o nome não ganhou `.txt` no fim. Pastas que começam com ponto, como `.agents`, ficam
escondidas: `ls -A` mostra.

```markdown
# Orçamentos da pintura
Pedidos entram em `entrada/`, orçamentos saem em `saida/`.
- Preço vem de `dados/precos.md`. Se faltar, pergunte. Não invente.
- Nada é enviado ao cliente sem a minha aprovação.
```
Conferir: `head -1 AGENTS.md` → `# Orçamentos da pintura`

### 3. Dados e pedido · 🧠

```bash
printf -- '- Parede, duas demãos: R$ 25 por m²\n- Massa corrida: R$ 18 por m²\n' > dados/precos.md
echo "Ana (inventada): pintar 40 m² de parede, duas demãos, com massa em 10 m²." > entrada/pedido-ana.md
```
Conferir: `wc -l dados/precos.md` → `2 dados/precos.md`

### 4. A receita (skill) · 🧠

Crie `.agents/skills/orcamento/SKILL.md`:

```markdown
---
name: orcamento
description: Monta o orçamento de pintura de um cliente. Use quando chegar um pedido novo em entrada/.
---
1. Leia o pedido em `entrada/` e os preços em `dados/precos.md`.
2. Escreva `saida/orcamento-<cliente>.md` com itens, total, prazo e o que não está incluído.
3. Some os itens e confira o total antes de mostrar.
```
Conferir: `head -2 .agents/skills/orcamento/SKILL.md` → `---` e `name: orcamento`

### 5. Guardar a versão · 🧠

Se é a primeira vez do Git neste computador, diga quem você é (fica só no seu computador até você publicar):

```bash
git config --global user.name "Seu Nome"
git config --global user.email "voce@exemplo.com"
```

```bash
git init && git add -A && git commit -m "primeira versao"
```
Conferir: `git log --oneline | wc -l` → `1`

### 6. O agente trabalha · 🤖

Abra o seu agente dentro da pasta e cole:

```
Leia o AGENTS.md. Faça o orçamento do pedido em entrada/ com a skill orcamento. Se faltar preço, prazo ou outra
informação, pergunte. Não envie nada a ninguém.
```
Conferir: `ls saida` → um arquivo `orcamento-ana.md`. Pelos preços do exemplo: 40 × 25 + 10 × 18 = **R$ 1.180**.
O prazo não está nos dados: o agente deve perguntar.

Atalho para os passos 1 a 4, em qualquer modelo: `bash kit/2-pastas/criar.sh codex meus-orcamentos`.

## Agendamento e monitoramento

Este kit não agenda nada: você roda quando chega um pedido. Antes de automatizar, faça a tarefa algumas vezes conferindo.

## Quando der errado

- O agente não seguiu as regras: confira se você abriu a ferramenta **dentro** da pasta e se o nome do arquivo é o que ela lê
  (`kit/2-pastas/FONTES.md`). O Claude Code usa `CLAUDE.md` e `.claude/skills/`.
- `criar.sh` diz "Já existe": escolha outro nome; ele não sobrescreve.
- `git commit` pede nome e e-mail: rode o que ele sugerir na tela.

## Próximos passos

Troque o exemplo por uma tarefa sua que se repete. Depois acrescente uma segunda skill, e só então um subagente revisor.
