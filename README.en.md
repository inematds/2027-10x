# Prompt, Pasta, Terminal

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

[![Prompt, Pasta, Terminal](guia/assets/banner-en.jpg)](https://inematds.github.io/2027-10x/guia/en/)

## What it is

> **Learn folder structure, files and the terminal: that is worth more than learning any single tool.**

A free kit for anyone who uses AI chat and wants to build their own solutions. It teaches three skills in order: writing clear prompts, organizing your work into folders and files where agents can work, and using the terminal. It includes the same example in nine folder templates (Google, Anthropic, OpenAI, and others), plus a terminal exercise. You only need a chat to fill out the prompt worksheet. The rest requires a computer with Bash and Git.

## 📖 Guide

**https://inematds.github.io/2027-10x/guia/en/** · [Build from scratch (playbook)](PLAYBOOK.md)

## Prompt to paste into your AI chat

```
Read https://github.com/inematds/2027-10x. Ask me up to 5 questions about my work, one at a time. Then work with me to
write a prompt using the five lines of the worksheet, suggest the simplest folder structure for the task, and teach me
up to 5 terminal commands to create it. Get my approval before deleting or installing anything.
```

## Never opened a terminal? Start here

**1. Open the terminal.**
- **Mac:** Press `Cmd` + `Space`, type `Terminal`, and press `Enter`.
- **Linux:** Look for `Terminal` in the applications menu.
- **Windows:** Install [Git for Windows](https://git-scm.com/download/win) and open **Git Bash**, which comes with it.
  (We haven’t tested the kit on Windows.)

**2. Download the kit.** Paste this line and press `Enter`. The `git` program downloads the kit and tracks versions. On Mac, if prompted to install the tools, accept and run the line again.

```bash
git clone https://github.com/inematds/2027-10x
```

**3. Go into the kit folder.** `cd` means “change directory.”

```bash
cd 2027-10x
```

**4. Set up the practice folder.**

```bash
bash kit/3-terminal/treinar.sh preparar treino
```

The terminal prints `Pasta de treino pronta: treino` and shows two lines to copy so you can enter the folder and read the missions. At the end of the missions, you’ll find the command to check your work.

Stuck? Copy what appeared in the terminal and ask your AI, “What does this mean, and what should I do?” Keep passwords and keys out of anything you paste.

## How much it costs

The guide and the kit are free. To practice writing the prompt, any AI chat tool will do. For the agent, you need a tool that can read folders, and many of them charge a fee: check the price on the official website. The kit doesn’t charge for usage; only the ADK example requires your own key, which may cost money.

- **🧠 AI:** It replies to your prompt in chat and, in the folder, reads your files and does the task. This counts against the usage limit of the plan you’re on.
- **⚙️ Software, no AI:** Creating the folders, practicing in the terminal, checking the missions and saving versions with Git. It runs on your computer and uses no AI.
- **🔌 External service:** Only in the ADK example, which is optional: it requires the google-adk package and a key of your own. You may be charged for usage; check the price on the official website.

## What’s in the kit

This kit helps you build your own solutions with AI by practicing how to write prompts in chat, organize your work in folders, and use the terminal. Here’s what you get:

**The main pieces**

- **[Five-line prompt template (in Portuguese)](kit/1-prompt/ficha-de-pedido.md)**: organizes your request into a five-line prompt you can paste into chat and shows the same request before and after.
- **[Folder creator](kit/2-pastas/criar.sh)**: creates a sample folder using your choice of nine templates and leaves existing folders untouched.
- **[Nine templates to explore](kit/2-pastas/exemplos)**: shows how a house painter’s estimate workflow is set up in nine templates, including examples from Google, Anthropic, and OpenAI.
- **[Terminal practice](kit/3-terminal/treinar.sh)**: creates a practice folder with eight tasks and checks six of them, showing you what you’ve finished and what’s left to do.

**What else is included**

- **[Recipe for an estimate (in Portuguese)](kit/2-pastas/exemplos/codex/.agents/skills/orcamento/SKILL.md)**: teaches the agent to read the customer’s request, use your prices, write the estimate, and check the total.
- **[Review agent (in Portuguese)](kit/2-pastas/exemplos/claude/.claude/agents/revisor.md)**: compares the finished estimate with the customer’s request and your prices, then points out anything missing. It comes with three of the nine templates.
- **[Template sources (in Portuguese)](kit/2-pastas/FONTES.md)**: shows who maintains each template, its main file, a link to the source, and what changed in 2026.
- **[Step-by-step playbook (in Portuguese)](PLAYBOOK.md)**: takes you from an empty folder to your first task completed by an agent, with guidance on what to check at each step.
- **[Kit tests](tests/testar.sh)**: check that all nine templates and the terminal practice folder are created correctly on your computer. The tests require Python 3.

---

## Technical setup

Requires Bash, Git, and Python 3 (only for the tests). Tested on Linux on December 18, 2026. On Windows, use Git Bash or WSL (untested).

```bash
git clone https://github.com/inematds/2027-10x && cd 2027-10x
bash tests/testar.sh                                   # All 46 tests passed.
bash kit/2-pastas/criar.sh listar                      # base claude codex antigravity gemini adk okf cursor copilot
bash kit/2-pastas/criar.sh codex ~/meus-orcamentos     # creates the folder without overwriting it
bash kit/3-terminal/treinar.sh preparar ~/treino       # 8 missions in ~/treino/MISSOES.md
bash kit/3-terminal/treinar.sh conferir ~/treino
```

| Path | What it contains or does |
|---|---|
| `kit/1-prompt/ficha-de-pedido.md` | The five lines, with before-and-after examples |
| `kit/2-pastas/criar.sh` | Creates the example using the selected template |
| `kit/2-pastas/exemplos/` | All nine ready-made examples to browse on GitHub |
| `kit/2-pastas/FONTES.md` | Where each template comes from and what changed in 2026 |
| `kit/3-terminal/treinar.sh` | Sets up the practice folder and checks your work |
| `tests/testar.sh` | The kit’s test suite |

The tests check the example files. Testing in the tools themselves is still pending. Running the ADK example requires the `google-adk` package and your own key. The test only checks that the Python code is valid.

## The process, from start to finish

| # | Step | Command | Who |
|---|---|---|---|
| 1 | Write the prompt using the worksheet | `kit/1-prompt/ficha-de-pedido.md` | 🧠 you |
| 2 | Create the folder using your tool’s template | `bash kit/2-pastas/criar.sh <modelo> <pasta>` | ⚙️ script |
| 3 | Replace the example with your own data and rules | edit the files | 🧠 you |
| 4 | Ask the agent to do the task in the folder | open the tool in the folder | 🤖 agent |
| 5 | Check the result before using it | compare with `dados/` | 🧠 you |
| 6 | Practice using the terminal | `bash kit/3-terminal/treinar.sh preparar treino` | 🧠 you |
| 7 | Save the version | `git init && git add -A && git commit -m "primeira versao"` | 🧠 you |

## License

MIT. Free at [inema.club](https://inema.club).
