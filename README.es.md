# Prompt, Pasta, Terminal

**🇧🇷 [Português](README.md) · 🇺🇸 [English](README.en.md) · 🇪🇸 [Español](README.es.md)**

[![Prompt, Pasta, Terminal](guia/assets/banner-es.jpg)](https://inematds.github.io/2027-10x/guia/es/)

## Qué es

> **Aprende la estructura de carpetas, archivos y la terminal: eso vale más que aprender cualquier herramienta.**

Un kit gratuito para quienes usan el chat de IA y quieren construir sus propias soluciones. Practicas tres cosas, en este orden: formular bien tus pedidos,
organizar el trabajo en carpetas y archivos (donde trabajan los agentes) y usar la terminal. Incluye el mismo ejemplo organizado según
9 modelos de carpetas (Google, Anthropic, OpenAI y otros) y una práctica de terminal. Para llenar la ficha de pedido basta con un chat. Para
el resto necesitas una computadora con Bash y Git.

## 📖 Guía

**https://inematds.github.io/2027-10x/guia/es/** · [Construir desde cero (playbook)](PLAYBOOK.md)

## Pedido para pegar en la IA

```
Lee https://github.com/inematds/2027-10x. Hazme hasta 5 preguntas sobre mi trabajo, una a la vez. Después, prepara
conmigo un pedido con las cinco líneas de la ficha, propón la carpeta más sencilla para esa tarea y enséñame como máximo
5 comandos de terminal para crearla. No borres ni instales nada sin mi permiso.
```

## ¿Nunca has abierto una terminal? Empieza aquí

**1. Abre la terminal.**
- **Mac:** pulsa `Cmd` + `Espacio`, escribe `Terminal` y pulsa `Enter`.
- **Linux:** busca `Terminal` en el menú de aplicaciones.
- **Windows:** instala [Git para Windows](https://git-scm.com/download/win) y abre **Git Bash**, que viene incluido.
  (El kit no se ha probado en Windows.)

**2. Descarga el kit.** Pega esta línea y pulsa `Enter`. `git` es el programa que descarga el kit y guarda versiones. En Mac, si te ofrece instalar las herramientas, acepta y repite la línea.

```bash
git clone https://github.com/inematds/2027-10x
```

**3. Entra en la carpeta del kit.** `cd` significa «entrar en la carpeta».

```bash
cd 2027-10x
```

**4. Crea la carpeta de práctica.**

```bash
bash kit/3-terminal/treinar.sh preparar treino
```

La pantalla muestra `Pasta de treino pronta: treino` y las dos líneas que debes copiar para entrar en la carpeta y leer las
misiones. Al final de las misiones encontrarás el comando para comprobar lo que hiciste.

¿Te quedaste atascado? Copia lo que apareció en la pantalla y pregúntale a tu IA «¿Qué significa esto y qué hago?». No pegues contraseñas ni claves.

---

## Instalación técnica

Necesitas Bash, Git y Python 3 (solo para las pruebas). Probado en Linux el 18/12/2026. En Windows, usa Git Bash o WSL (sin probar).

```bash
git clone https://github.com/inematds/2027-10x && cd 2027-10x
bash tests/testar.sh                                   # Se superaron las 46 pruebas.
bash kit/2-pastas/criar.sh listar                      # base claude codex antigravity gemini adk okf cursor copilot
bash kit/2-pastas/criar.sh codex ~/meus-orcamentos     # crea la carpeta sin sobrescribir
bash kit/3-terminal/treinar.sh preparar ~/treino       # 8 misiones en ~/treino/MISSOES.md
bash kit/3-terminal/treinar.sh conferir ~/treino
```

| Ruta | Qué es |
|---|---|
| `kit/1-prompt/ficha-de-pedido.md` | las cinco líneas, con un antes y un después |
| `kit/2-pastas/criar.sh` | crea el ejemplo con el modelo elegido |
| `kit/2-pastas/exemplos/` | los 9 modelos ya creados, para consultarlos en GitHub |
| `kit/2-pastas/FONTES.md` | de dónde viene cada modelo y qué cambió en 2026 |
| `kit/3-terminal/treinar.sh` | carpeta de práctica y comprobador |
| `tests/testar.sh` | conjunto de pruebas del kit |

La verificación de los ejemplos se hace sobre los archivos. Las pruebas se realizaron sin abrir las herramientas. El ejemplo de ADK solo funciona con el
paquete `google-adk` y una clave propia. La prueba únicamente comprueba que el código Python sea válido.

## El proceso, de principio a fin

| # | Paso | Comando | Quién |
|---|---|---|---|
| 1 | Escribir el pedido con la ficha | `kit/1-prompt/ficha-de-pedido.md` | 🧠 tú |
| 2 | Crear la carpeta con el modelo de tu herramienta | `bash kit/2-pastas/criar.sh <modelo> <pasta>` | ⚙️ script |
| 3 | Sustituir el ejemplo por tus datos y reglas | editar los archivos | 🧠 tú |
| 4 | Pedirle al agente que haga la tarea en la carpeta | abrir la herramienta en la carpeta | 🤖 agente |
| 5 | Comprobar el resultado antes de usarlo | comparar con `dados/` | 🧠 tú |
| 6 | Practicar con la terminal | `bash kit/3-terminal/treinar.sh preparar treino` | 🧠 tú |
| 7 | Guardar la versión | `git init && git add -A && git commit -m "primeira versao"` | 🧠 tú |

## Licencia

MIT. Gratis en [inema.club](https://inema.club).
