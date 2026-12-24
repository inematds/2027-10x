# Prompt, Pasta, Terminal

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

[![Prompt, Pasta, Terminal](guia/assets/banner.jpg)](https://inematds.github.io/2027-10x/guia/)

## O que é

> **Aprenda a estrutura de pastas, arquivos e o terminal: isso vale mais do que aprender qualquer ferramenta.**

Um kit grátis para quem usa o chat de IA e quer construir as próprias soluções. Treina três coisas, em ordem: pedir bem,
organizar o trabalho em pastas e arquivos (onde os agentes trabalham) e usar o terminal. Traz o mesmo exemplo montado em
9 modelos de pasta (Google, Anthropic, OpenAI e outros) e um treino de terminal. Para a ficha de pedido basta um chat; o
resto pede um computador com Bash e Git.

## 📖 Guia

**https://inematds.github.io/2027-10x/guia/** · [Construir do zero (playbook)](PLAYBOOK.md)

## Pedido para colar na IA

```
Leia https://github.com/inematds/2027-10x. Me faça até 5 perguntas sobre o meu trabalho, uma de cada vez. Depois monte
comigo um pedido com as cinco linhas da ficha, proponha a pasta mais simples para essa tarefa e me ensine no máximo
5 ordens de terminal para criá-la. Não apague nem instale nada sem o meu sim.
```

## Nunca abriu um terminal? Comece aqui

**1. Abra o terminal.**
- **Mac:** aperte `Cmd` + `Espaço`, escreva `Terminal` e aperte `Enter`.
- **Linux:** procure `Terminal` no menu de programas.
- **Windows:** instale o [Git para Windows](https://git-scm.com/download/win) e abra o programa **Git Bash**, que vem junto.
  (Não testamos o kit no Windows.)

**2. Baixe o kit.** Cole esta linha e aperte `Enter`. O `git` é o programa que baixa o kit e guarda versões; no Mac, se ele
oferecer instalar as ferramentas, aceite e repita a linha.

```bash
git clone https://github.com/inematds/2027-10x
```

**3. Entre na pasta do kit.** `cd` quer dizer "entrar na pasta".

```bash
cd 2027-10x
```

**4. Crie o treino.**

```bash
bash kit/3-terminal/treinar.sh preparar treino
```

A tela responde `Pasta de treino pronta: treino` e mostra as duas próximas linhas para copiar: entrar na pasta e ler as
missões. O fim das missões traz a linha que confere o que você fez.

Travou? Copie o que apareceu na tela e pergunte à sua IA: "o que isto quer dizer e o que eu faço?". Não cole senha nem chave.

## Quanto custa

O guia e o kit são grátis. Para treinar o pedido, basta um chat de IA qualquer. Para o agente, você precisa de uma ferramenta que leia pastas, e várias são pagas: confira o preço no site oficial. O kit não cobra por uso; só o exemplo ADK pede chave própria, que pode cobrar.

- **🧠 IA:** Responde ao seu pedido no chat e, na pasta, lê os seus arquivos e faz a tarefa. Isso gasta o limite do plano que você usa.
- **⚙️ Programa, sem IA:** Criar as pastas, treinar o terminal, conferir as missões e guardar versões com Git. Roda no seu computador e não gasta IA.
- **🔌 Serviço externo:** Só no exemplo ADK, que é opcional: pede o pacote google-adk e uma chave sua. Pode cobrar por uso; confira o preço no site oficial.

## O que vem no kit

Este kit serve para você construir as suas próprias soluções com IA: treina o pedido no chat, o trabalho organizado em pastas e o uso do terminal. Para isso, você recebe:

**As peças principais**

- **[Ficha de pedido](kit/1-prompt/ficha-de-pedido.md)**: organiza o seu pedido em cinco linhas para colar no chat e mostra o mesmo pedido antes e depois.
- **[Criador de pastas](kit/2-pastas/criar.sh)**: cria uma pasta de exemplo no modelo que você escolher, entre nove, e não sobrescreve pasta que já existe.
- **[Nove modelos prontos para olhar](kit/2-pastas/exemplos)**: mostra o trabalho de um pintor que faz orçamentos, montado em nove modelos, como os de Google, Anthropic e OpenAI.
- **[Treino de terminal](kit/3-terminal/treinar.sh)**: cria uma pasta de treino com oito missões e confere seis delas, dizendo o que está feito e o que falta.

**O que vem junto**

- **[Receita de orçamento](kit/2-pastas/exemplos/codex/.agents/skills/orcamento/SKILL.md)**: ensina o agente a ler o pedido, usar os seus preços, escrever o orçamento e conferir a soma.
- **[Agente revisor](kit/2-pastas/exemplos/claude/.claude/agents/revisor.md)**: compara o orçamento pronto com o pedido e os preços e aponta o que falta; vem em três dos nove modelos.
- **[Fontes dos modelos](kit/2-pastas/FONTES.md)**: mostra quem mantém cada modelo, o arquivo principal, o link da fonte e mudanças de 2026.
- **[Playbook, o passo a passo](PLAYBOOK.md)**: leva você da pasta vazia ao primeiro pedido feito por um agente, com o que conferir em cada passo.
- **[Testes do kit](tests/testar.sh)**: confere se os nove modelos e o treino são criados direito no seu computador; precisa de Python 3.

---

## Instalação técnica

Precisa de Bash, Git e Python 3 (só para os testes). Testado em Linux em 18/12/2026. No Windows, use Git Bash ou WSL (não testado).

```bash
git clone https://github.com/inematds/2027-10x && cd 2027-10x
bash tests/testar.sh                                   # 46 de 46 testes passaram.
bash kit/2-pastas/criar.sh listar                      # base claude codex antigravity gemini adk okf cursor copilot
bash kit/2-pastas/criar.sh codex ~/meus-orcamentos     # cria a pasta; não sobrescreve
bash kit/3-terminal/treinar.sh preparar ~/treino       # 8 missões em ~/treino/MISSOES.md
bash kit/3-terminal/treinar.sh conferir ~/treino
```

| Caminho | O que é |
|---|---|
| `kit/1-prompt/ficha-de-pedido.md` | as cinco linhas, com antes e depois |
| `kit/2-pastas/criar.sh` | cria o exemplo no modelo escolhido |
| `kit/2-pastas/exemplos/` | os 9 modelos já criados, para olhar no GitHub |
| `kit/2-pastas/FONTES.md` | de onde vem cada modelo e o que mudou em 2026 |
| `kit/3-terminal/treinar.sh` | pasta de treino e conferidor |
| `tests/testar.sh` | suíte do kit |

Os exemplos são conferidos como arquivos. Nenhuma das ferramentas foi aberta para testá-los. O exemplo ADK só roda com o
pacote `google-adk` e uma chave própria; o teste confere apenas que o Python é válido.

## Modelo INEMA de pasta (comum a todos os modelos)

Todos os 9 modelos repetem a mesma ideia: **regras** (um arquivo que o agente lê sempre), **dados** (o que é seu), **entrada** (o que chegou), **saída** (o que o agente entrega) e, se quiser, **receitas** (skills). Só muda o nome do arquivo de regras (`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`...). Copie e troque o nome:

```
minha-pasta/
  AGENTS.md        regras que o agente lê sempre (ou CLAUDE.md / GEMINI.md)
  dados/           os seus preços, textos e regras
  entrada/         o que chegou
  saida/           o que o agente entrega
```

## O processo, do início ao fim

| # | Passo | Comando | Quem |
|---|---|---|---|
| 1 | Escrever o pedido com a ficha | `kit/1-prompt/ficha-de-pedido.md` | 🧠 você |
| 2 | Criar a pasta no modelo da sua ferramenta | `bash kit/2-pastas/criar.sh <modelo> <pasta>` | ⚙️ script |
| 3 | Trocar o exemplo pelos seus dados e regras | editar os arquivos | 🧠 você |
| 4 | Pedir ao agente que faça a tarefa na pasta | abrir a ferramenta na pasta | 🤖 agente |
| 5 | Conferir o resultado antes de usar | comparar com `dados/` | 🧠 você |
| 6 | Treinar o terminal | `bash kit/3-terminal/treinar.sh preparar treino` | 🧠 você |
| 7 | Guardar a versão | `git init && git add -A && git commit -m "primeira versao"` | 🧠 você |

## Licença

MIT. Grátis no [inema.club](https://inema.club).
