# Roblox Vibecoder — paquete de skills

Un solo punto de entrada para construir juegos de Roblox con un agente: **66 subskills**
empaquetadas detrás de una skill maestra que clasifica el pedido, elige las subskills
correctas y las hace leer antes de tocar el proyecto. Incluye los **packs de UI locales**
(kits, iconos, quests, emotes, timer overlays) con una guía de uso obligatoria.

## Qué resuelve

Sin router, un agente con 66 skills hace una de dos cosas: no carga ninguna, o carga cinco
y no lee ninguna. `roblox-vibecoder` fuerza un camino:

```
pedido → clasificar → 1–3 subskills → inspeccionar → construir → verificar → cerrar
```

Todo pedido de Roblox pasa por `roblox-vibecoder`. Nada se escribe "de memoria".

## Estructura

```
roblox-vibecoder/            # raíz de este repo
├── SKILL.md                 # router maestro (tabla de enrutamiento + catálogo de 66)
├── README.md                # este archivo
├── manifest.json            # catálogo máquina-legible (nombre, path, categoría, triggers)
├── tools/
│   └── verify.ps1           # valida estructura, manifest y que el router mencione todo
├── skills/
│   ├── roblox-luau/SKILL.md
│   ├── roblox-architecture/SKILL.md
│   ├── ...
│   ├── roblox-ui-maker/      # SKILL.md + LESSONS.md + scripts/ + templates/ + styles/
│   ├── roblox-ui/            # SKILL.md + references/
│   └── roblox-ui-packs/
│       ├── SKILL.md          # entrada + regla de uso obligatoria
│       ├── USAGE.md          # guía completa de cada pack (importar, adaptar, auditar)
│       └── Roblox Studio Assets_Kits_Packs/
│           ├── ui kit.rbxm
│           ├── stud ui pack.rbxm
│           ├── Quest System.rbxm
│           ├── omg emotes woww its mangos.rbxm
│           ├── Admin Panel Made By ntdggie!.rbxl
│           ├── Exclusive_200_Vector_Pack (1) (2).zip
│           ├── Free Icon Pack v3.1 (Basic).zip
│           └── Timer Overlays v1.0.zip
└── ...
```

Las subskills que tienen material compañero (`roblox-ui-maker`, `roblox-ui`, etc.) se
copiaron **con sus carpetas completas**: scripts, templates, estilos y referencias viajan
con la skill.

## Instalación

### En una app que embebe skills (rustudio y similares)

Si la app carga skills desde archivos markdown, usá `SKILL.md` como entrada obligatoria y
expone cada `skills/<nombre>/SKILL.md` como skill individual. El router indica qué subskill
cargar; `roblox-ui-packs` lleva su guía de uso en `USAGE.md` (o en el mismo cuerpo si la app
solo lee un archivo por skill). Los packs `.rbxm`/`.zip` quedan en el repo; si la app corre
en otro dispositivo, el usuario importa el pack al place y el agente lo inspecciona con el
MCP de Studio (`get_tree`, `get_source`).

### En Claude Code / Codex / Cursor / Gemini CLI

1. Copiá la carpeta completa:
   - Claude Code: `~/.claude/skills/roblox-vibecoder/`
   - Gemini/Antigravity: `~/.gemini/config/skills/roblox-vibecoder/`
   - proyecto: `.claude/skills/` o `.agents/skills/` (según tu setup)
2. Mantené la estructura relativa: las rutas a `skills/...` y a los packs se resuelven
   desde la carpeta de la skill.
3. Pedile al agente que lea `SKILL.md` antes de empezar. Si tu agente soporta "skills",
   va a cargarla por la `description`.

### Requisitos por subskill

- **Studio MCP** (`roblox-studio-mcp`): para leer/editar el place, correr Luau, Play y
  capturas. Sin esto no hay verificación real.
- **UI maker** (`roblox-ui-maker`): `python3` con PIL + numpy, Node 22+, Chrome headless,
  `luau-analyze`. Leé su `LESSONS.md` antes de la primera UI.
- **VFX/audio/score**: herramientas que indica cada skill (Python/numpy, ffmpeg, etc.).

## Cómo se usa (ejemplos)

| Le decís | El agente hace |
|---|---|
| "Hacé un obby con tienda y monedas" | `roblox-game-pipeline` → `roblox-game-systems` → `roblox-ui`/`roblox-ui-packs` → `roblox-data-stores` → verifica en Play |
| "Quiero un HUD estilo stud" | `roblox-ui-maker` (pipeline) + `roblox-ui-packs` (`stud ui pack.rbxm`) + `roblox-mobile-playtest` |
| "Arreglá este script que tira error" | `roblox-debugging-bugfix` + `roblox-luau` → reproduce, arregla causa, verifica |
| "Agregá una quest diaria" | `roblox-quest-progression-systems` + `roblox-data-stores` + `roblox-ui-packs` (`Quest System.rbxm`) |
| "¿Se puede monetizar con cofres?" | `roblox-monetization` + `roblox-policy-compliance` (odds y PolicyService) |
| "Optimizá los FPS en celular" | `roblox-performance` → `roblox-performance-optimization` → `roblox-mobile-playtest` |

## UI: cómo funcionan los packs (y cómo se usan de verdad)

`roblox-ui-packs` es obligatoria en cualquier trabajo de UI. Su `USAGE.md` tiene el detalle
por pack; resumen:

| Pack | Para qué | Cómo se usa |
|---|---|---|
| `ui kit.rbxm` | Base de HUD/menú/panel | Importar a `StarterGui`, borrar demos, re-estilar con tokens, verificar |
| `stud ui pack.rbxm` | Estética stud/retro | Base de tienda/inventario; combinar con `styles/stud.css` del UI maker |
| `Quest System.rbxm` | Quests con lógica | Auditar scripts, migrar datos al DataStore del juego, re-estilar |
| `omg emotes …rbxm` | Emotes | Importar, revisar remotes/animaciones, adaptar a la UI social |
| `Admin Panel …rbxl` | Referencia de admin | Abrir como place aparte, copiar panel, auditar seguridad |
| `Exclusive_200_Vector_Pack.zip` | ~200 iconos | Extraer solo los usados → subir como Image → `ImageLabel` |
| `Free Icon Pack v3.1.zip` | 2.446 iconos | Un solo estilo (flat/outline/golden), 64 px HUD / 256 px hero |
| `Timer Overlays v1.0.zip` | Overlays de tiempo | `ImageLabel` + `TextLabel` de cuenta regresiva, precargar |

Reglas que el agente debe cumplir:

1. Si hay un pack que sirve, **se usa** como esqueleto; si no, se dice y se sigue.
2. Un pack importado **no se deja tal cual**: se limpia, se re-estila y se prueba.
3. Un solo pack de iconos y un solo estilo por UI.
4. Seguridad: auditar scripts de terceros antes de producción.
5. Licencias: los packs pagados no se redistribuyen; si la licencia prohíbe entrenamiento
   de IA, no se mandan sus PNG a modelos de imagen.

Detalle completo (importación, checklist, troubleshooting): `skills/roblox-ui-packs/USAGE.md`.

## Mantenimiento

- **Agregar una skill**: creá `skills/<nombre>/SKILL.md` con frontmatter `name` +
  `description` (con palabras gatillo), agregala al catálogo de `SKILL.md` y a
  `manifest.json`.
- **Actualizar desde el origen**: las skills derivan del pack local de Antigravity
  (`~/.gemini/config/skills`). Copiá la carpeta actualizada y volvé a correr el
  generador de `manifest.json`.
- **Validar el paquete**: ejecutá `powershell -File tools/verify.ps1`. Chequea que cada
  subcarpeta tenga `SKILL.md`, que el `manifest.json` coincida (66 + 8 packs) y que el
  router mencione todas. El `manifest.json` es la fuente para chequearlo.

## Licencias

- Las skills son material del proyecto; revisá la licencia de cada una antes de
  redistribuir el paquete (algunas derivan de trabajos MIT con atribución).
- Los packs de UI tienen licencias propias (ver `USAGE.md`). No redistribuyas packs
  pagados ni los incluyas en asset packs si la licencia lo prohíbe.
