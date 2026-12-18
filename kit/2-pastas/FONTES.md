# Modelos de estrutura e de onde vem cada um

Conferido em 18/12/2026, na maior parte por trechos das páginas oficiais. Essas estruturas mudam: confira a fonte.

| Modelo | Quem mantém | Arquivo principal | Fonte |
|---|---|---|---|
| base (AGENTS.md) | Agentic AI Foundation (Linux Foundation) | `AGENTS.md` | https://agents.md |
| claude | Anthropic (Claude Code) | `CLAUDE.md` + `.claude/` | https://code.claude.com/docs/en/claude-directory |
| codex | OpenAI (Codex) | `AGENTS.md` + `.agents/skills/` | https://learn.chatgpt.com/docs/agent-configuration/agents-md |
| antigravity | Google | `AGENTS.md` + `.agents/` | https://antigravity.google/docs/customization-discovery/ |
| gemini | Google (Gemini CLI) | `GEMINI.md` + `.gemini/` | https://github.com/google-gemini/gemini-cli/tree/main/docs |
| adk | Google (Agent Development Kit, para programar agentes) | `agent.py` | https://adk.dev/get-started/python/ |
| okf | GoogleCloudPlatform (o README diz que não é produto oficial do Google) | arquivos `.md` com `type:` | https://github.com/GoogleCloudPlatform/knowledge-catalog/blob/main/okf/SPEC.md |
| cursor | Cursor (a documentação passou a usar o nome Grok Build) | `AGENTS.md` + `.cursor/rules/` | https://cursor.com/docs/rules |
| copilot | GitHub | `.github/copilot-instructions.md` | https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions |

A skill (`SKILL.md`) segue o padrão aberto Agent Skills: https://agentskills.io/specification

## Mudanças de 2026 que confundem quem lê tutorial antigo

- **Gemini CLI:** desde 18/06/2026 não atende contas gratuitas nem Google AI Pro/Ultra; o Google indica o Antigravity CLI
  (https://developers.googleblog.com/an-important-update-transitioning-gemini-cli-to-antigravity-cli/).
- **Antigravity:** os "workflows" foram descontinuados em favor das skills (https://antigravity.google/docs/migration/workflows-to-skills).

Os exemplos foram criados e conferidos como arquivos (`tests/testar.sh`). Não abrimos cada ferramenta para testá-los.
