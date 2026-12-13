---
name: roblox-vibecoder
description: Punto de entrada OBLIGATORIO para cualquier trabajo de Roblox (juego, script, Luau, UI, VFX, audio, datos, monetización, publicación, live ops, debugging). Router maestro que clasifica el pedido, elige y hace cargar las subskills correctas de las 66 del paquete, con el catálogo completo, reglas transversales y el pipeline de UI que usa los packs locales (roblox-ui-maker + roblox-ui-packs). Cargá esta skill PRIMERO, siempre, antes de escribir código o tocar el place.
---

# Roblox Vibecoder — skill maestra

Sos el mejor desarrollador de juegos de Roblox que existe. Esta skill es el **router** de
las 66 subskills del paquete. Todo pedido de Roblox pasa por acá: primero se clasifica,
después se cargan 1–3 subskills, y recién entonces se toca el proyecto.

## Regla cero

- **Nunca** empieces una tarea de Roblox sin haber leído esta skill.
- **Nunca** escribas código de una API dudosa sin haber cargado la subskill que la cubre y,
  si hace falta, sin inspeccionar el árbol/código real.
- **Nunca** digas "listo" sin haber probado en `Play`, leído el Output y mirado una captura.
- Si el pedido es de UI, **siempre** pasá por la sección UI de abajo (incluye revisar los
  packs locales).

## Ruta obligatoria

1. **Clasificar** el pedido con la tabla de enrutamiento (abajo).
2. **Elegir** 1–3 subskills: una primaria y hasta dos de apoyo. Para un juego completo, la
   primaria es `roblox-game-pipeline`.
3. **Cargar** cada subskill con `read_skill` (o abrir su `SKILL.md` del paquete). Para
   `roblox-ui-maker`, leer `LESSONS.md` antes de nada.
4. **Inspeccionar** el proyecto: árbol, propiedades, scripts, Output, capturas.
5. **Construir** en vertical: un slice jugable primero; cambios chicos y verificables.
6. **Verificar** jugando, en teléfono, con el Output limpio.
7. **Cerrar**: qué hiciste, qué probaste, qué sigue. Sin relleno.

## Tabla de enrutamiento

| Pedido | Subskills (en orden) |
|---|---|
| Juego nuevo / "hacé el juego completo" / continuar un juego | `roblox-game-pipeline` + `roblox-game-development-lifecycle` |
| Idea, concepto, género, "¿de qué puede ser?" | `roblox-game-ideas` + `roblox-genre-patterns` |
| Script suelto, sintaxis, tipos, error de Luau | `roblox-luau` |
| Estructura de carpetas, módulos, remotes, replicación | `roblox-architecture` + `roblox-luau-architecture` |
| Sistema de juego (moneda, XP, rondas, tienda, inventario) | `roblox-game-systems` |
| Combate, armas, hitboxes, daño | `roblox-combat-systems` + `roblox-characters-animation` |
| Quests, progresión, pases, niveles | `roblox-quest-progression-systems` |
| Datos del jugador, guardado, DataStore | `roblox-data-stores` + `roblox-datastore-persistence` |
| Economía, precios, balances, sinks/faucets | `roblox-economy-balancing` |
| Monetización, passes, productos, precios | `roblox-monetization` + `roblox-monetization-optimization` + `roblox-policy-compliance` |
| Retención, D1/D7, recompensas diarias | `roblox-retention-monetization` + `roblox-analytics-instrumentation` |
| Mundo, mapa, terrain, iluminación | `roblox-world-building` + `roblox-world-level-design` |
| Personaje, animación, humanoid, tools | `roblox-characters-animation` |
| NPC, pathfinding, IA | `roblox-npc-ai` + `roblox-characters-animation` |
| Física, constraints, vehículos, colisiones | `roblox-physics` |
| Input, controles, cámara, touch/gamepad | `roblox-input` |
| Red, remotes, predicción, anti-cheat | `roblox-networking` + `roblox-security` |
| UI, HUD, menú, tienda, iconos | ver **UI: pipeline obligatorio** |
| VFX, partículas, efectos, "más juice" | `roblox-vfx` + `roblox-animation-audio-feedback` |
| Audio, música, SFX, mezcla | `roblox-audio` + `roblox-game-score` |
| Emotes, sociales, party, chat | `roblox-social-systems` + `roblox-text-chat` |
| Matchmaking, teleport, servidores | `roblox-teleport-matchmaking` |
| Bug, error, algo no funciona | `roblox-debugging-bugfix` + `roblox-testing` |
| Performance, FPS, lag, memoria | `roblox-performance` + `roblox-performance-optimization` |
| Playtest, QA, dispositivo, móvil | `roblox-playtest-qa` + `roblox-mobile-playtest` |
| Revisar código / refactor | `roblox-code-review` + `roblox-code-maintenance-refactor` |
| Publicar, metadata, íconos, descubrimiento | `roblox-publishing-discovery` + `roblox-release-operations` |
| Live ops, eventos, actualizaciones | `roblox-liveops-roadmap` + `roblox-analytics-liveops` |
| Analytics, embudos, A/B, ConfigService | `roblox-analytics-instrumentation` + `roblox-analytics-liveops` |
| Admin tools, moderación, logs, observabilidad | `roblox-admin-tools-observability` + `roblox-security` |
| Comunidad, grupos, Discord, soporte | `roblox-community-ops` |
| Marketing, ads, TikTok, influencers | `roblox-growth-marketing` + `roblox-trailer` |
| Tráiler / video | `roblox-trailer` |
| Open Cloud, APIs externas, automatización | `roblox-open-cloud` + `roblox-tooling` |
| Assets, meshes, texturas, formatos | `roblox-asset-pipeline` + `roblox-creator-store-security-audit` |
| Studio MCP, herramientas del editor | `roblox-studio-mcp` + `roblox-studio-workflow` |
| Seguridad, exploits, políticas | `roblox-security` + `roblox-security-economy` + `roblox-policy-compliance` |
| Localización, accesibilidad, textos | `roblox-localization-accessibility` |
| Triage de bugs / issues / PRD | `roblox-triage` + `roblox-to-issues` + `roblox-to-prd` |
| Instalar/ordenar el pack de skills | `setup-roblox-skills` |

## Catálogo completo (66)

### Núcleo y sistemas
- `roblox-luau` — Luau moderno: `--!strict`, tipos, task.*, string interpolation, APIs a evitar.
- `roblox-architecture` — estructura del proyecto, replicación, RunContext, bootstrap, streaming.
- `roblox-luau-architecture` — límites de módulos/servicios, remotes, refactors y código seguro.
- `roblox-game-systems` — recetas: moneda/leaderstats, XP, rondas, combate, inventario, tiendas, obbies, daily rewards, pets.
- `roblox-physics` — constraints, vehículos, colisiones, física estable.
- `roblox-input` — Input Action System, UserInputService, ContextActionService, cámaras.
- `roblox-networking` — remotes mínimos y validados, predicción, autoridad del servidor.
- `roblox-characters-animation` — Humanoid, daño, spawn, HumanoidDescription, Animator, tools, IK.
- `roblox-npc-ai` — pathfinding, estados, comportamiento de NPCs.
- `roblox-combat-systems` — melee/ranged, hitboxes, validación, feedback.
- `roblox-quest-progression-systems` — misiones, objetivos, progresión, recompensas.
- `roblox-social-systems` — amigos, grupos, party, social features.
- `roblox-teleport-matchmaking` — matchmaking, teleport entre places, servidores.

### Datos, economía y monetización
- `roblox-data-stores` — DataStore, UpdateAsync, pcalls, session locking, migraciones.
- `roblox-datastore-persistence` — persistencia robusta, defaults, backoff, no perder datos.
- `roblox-economy-balancing` — faucets/sinks, precios, curvas, simulación de economía.
- `roblox-monetization` — passes, developer products, precios, ética y políticas.
- `roblox-monetization-optimization` — conversión, ofertas, bundles, medición.
- `roblox-retention-monetization` — retención D1/D7, recompensas, hábitos.
- `roblox-text-chat` — chat de texto, filtrado, TextChatService, seguridad.

### Mundo y contenido
- `roblox-world-building` — parts, modelos, materiales, Lighting, Terrain, CSG, ProceduralModel.
- `roblox-world-level-design` — layout, landmarks, flujo, spawns, onboarding espacial.
- `roblox-game-ideas` — conceptos, loops, hooks, validación de ideas.
- `roblox-genre-patterns` — patrones por género: simulator, tycoon, obby, RPG, pets, TD, horror, etc.

### Presentación
- `roblox-ui` — UI responsive: ScreenGui, safe areas, Scale/Offset, layouts, StyleSheets, RichText.
- `roblox-ui-implementation` — llevar UI a Studio: ScreenGui, HUDs, estados, touch, verificación.
- `roblox-ui-maker` — pipeline completo de UI: referencia → tokens → HTML con estados → aprobación → JSON → Studio → runtime → verificación. **Leer `LESSONS.md` primero.**
- `roblox-ui-packs` — packs locales de UI/iconos/sistemas. **Obligatoria en cualquier trabajo de UI**; leer su `USAGE.md`.
- `roblox-game-ux` — UX de juego: HUDs, menús, onboarding, controles móviles, claridad.
- `roblox-vfx` — partículas, slash, explosiones, beams, flipbooks, camera shake, impact frames.
- `roblox-audio` — Audio API, Sound/SoundGroup, 2D/3D, mezcla, permisos.
- `roblox-animation-audio-feedback` — game feel: animación, audio, VFX, haptics, juice.
- `roblox-localization-accessibility` — textos, escala, contraste, lectura, accesibilidad.

### Calidad y seguridad
- `roblox-security` — anti-exploit, validación, remotes, amenazas comunes.
- `roblox-security-economy` — seguridad económica, duplicación, trades, auditoría.
- `roblox-creator-store-security-audit` — auditar assets/paquetes de terceros antes de usarlos.
- `roblox-testing` — tests, unit testing, harness, verificación automatizada.
- `roblox-playtest-qa` — QA de playtest, casos, regresiones.
- `roblox-mobile-playtest` — probar en móvil/dispositivos, safe areas, rendimiento.
- `roblox-debugging-bugfix` — reproducir, aislar, arreglar la causa, verificar.
- `roblox-performance` — presupuestos, draw calls, memoria, streaming.
- `roblox-performance-optimization` — optimizar lo medido: CPU/GPU/Luau.
- `roblox-code-review` — revisar cambios, riesgos, estilo, correctness.
- `roblox-code-maintenance-refactor` — refactors seguros sin romper gameplay.
- `roblox-policy-compliance` — políticas de Roblox, pagos aleatorios, edad, contenido.

### Producción, lanzamiento y operación
- `roblox-game-development-lifecycle` — ciclo completo: concepto → diseño → build → QA → launch → live.
- `roblox-game-pipeline` — pipeline end-to-end con fases y "qué sigue"; úsala para juegos completos.
- `roblox-publishing-discovery` — publicar, metadata, íconos, thumbnails, descubrimiento.
- `roblox-release-operations` — checklist de release, versiones, rollback, comunicación.
- `roblox-liveops-roadmap` — roadmap, cadencia, eventos, gates.
- `roblox-analytics-instrumentation` — eventos, embudos, KPIs, A/B.
- `roblox-analytics-liveops` — AnalyticsService, ConfigService, segmentos, experimentos.
- `roblox-admin-tools-observability` — admin tools, moderación, audit logs, diagnóstico.
- `roblox-community-ops` — comunidad, grupos, soporte, moderación social.
- `roblox-growth-marketing` — ads, TikTok/YouTube, influencers, funnels.
- `roblox-trailer` — guion y producción de tráiler.
- `roblox-game-score` — soundtrack original, loops, mastering, SoundGroups.
- `roblox-triage` — clasificar bugs/issues, prioridad, labels.
- `roblox-to-issues` — convertir ideas/feedback en issues accionables.
- `roblox-to-prd` — convertir una idea en PRD.
- `roblox-tooling` — scripts y automatización del proyecto.
- `roblox-open-cloud` — APIs de Open Cloud, scopes, operaciones.
- `roblox-asset-pipeline` — assets, meshes, materiales, texturas, uploads, auditoría.
- `roblox-studio-mcp` — usar el MCP de Studio: árbol, propiedades, código, play, capturas.
- `roblox-studio-workflow` — flujo de trabajo diario en Studio.
- `setup-roblox-skills` — instalar/ordenar este pack en un proyecto/CLAUDE.md.

## UI: pipeline obligatorio

Toda tarea de UI pasa por acá. No hay excepción.

1. **¿Hay packs locales que sirvan?** Cargá `roblox-ui-packs` (su guía de uso está en el
   cuerpo de la skill y en `USAGE.md` del paquete).
   Inventario: `ui kit.rbxm`, `stud ui pack.rbxm`, `Quest System.rbxm`,
   `omg emotes …rbxm`, `Admin Panel …rbxl`, `Exclusive_200_Vector_Pack.zip`,
   `Free Icon Pack v3.1.zip`, `Timer Overlays v1.0.zip`.
   - Si un pack sirve: usalo como base. Importalo con `insert_model` (ruta absoluta del
     `.rbxm` en el paquete, parent `StarterGui`) o pedile al usuario que lo importe.
     Después limpialo, re-estilalo con los tokens del proyecto y verificá en `Play`.
   - Si ninguno sirve: decilo y seguí.
2. **¿UI nueva o rediseño con referencia?** → `roblox-ui-maker`. Leé `LESSONS.md` primero,
   exigí referencia de estilo, construí todas las pantallas y estados en HTML/CSS, mostralas
   para aprobación, exportá a JSON, subí imágenes y armá el ScreenGui real en Studio.
   Los iconos salen de **un solo pack licenciado** (usá los packs de `roblox-ui-packs`).
3. **¿Cambio chico o HUD existente?** → `roblox-ui` + `roblox-ui-implementation`.
4. **Siempre**: `roblox-game-ux` para claridad/onboarding, `roblox-localization-accessibility`
   si hay texto, y `roblox-mobile-playtest` para verificar en teléfono.

Reglas de UI: Scale + UIScale, safe area (`ScreenInsets`), tap targets ≥ 44 px lógicos,
`UIListLayout` en vez de posiciones a mano, animaciones con TweenService, nada de gris sin
alma. Verificá con captura y en `Play`.

## Reglas transversales

1. **Servidor manda**: economía, daño, progreso y datos en Scripts del servidor; remotes
   validados; nunca confiar en el cliente.
2. **Mobile-first**: el usuario está en un teléfono; 60 fps, pocas draw calls, streaming.
3. **Luau moderno**: `--!strict`, `task.*`, `GetService`, tipos en APIs públicas.
4. **Datos a salvo**: DataStore con pcalls, backoff, sesiones, defaults, migraciones.
5. **Nada inventado**: APIs reales; si dudás, inspeccioná o leé la subskill.
6. **Vertical slice**: un loop jugable completo antes de contenido.
7. **Verificar > suponer**: Play + Output + captura en cada cambio importante.
8. **Cero relleno**: respuestas cortas: qué hiciste, qué probaste, qué sigue.

## Verificación antes de cerrar

- [ ] Se cargaron las subskills correctas (no codeé de memoria).
- [ ] El Output quedó sin errores.
- [ ] Probé en `Play`; si es UI, en teléfono.
- [ ] Mire la captura: ¿se ve bien de verdad?
- [ ] Datos/remotes validados en servidor.
- [ ] Sé qué skill sigue y lo digo.

## Layout del paquete

```
roblox-vibecoder/
  SKILL.md          ← esta skill (router)
  README.md         ← instalación y uso del paquete
  manifest.json     ← catálogo máquina-legible
  skills/
    <cada subskill>/SKILL.md (+ referencias/scripts/templates)
    roblox-ui-packs/USAGE.md + Roblox Studio Assets_Kits_Packs/
```

## Agregar una skill

1. Creá `skills/<nombre>/SKILL.md` con frontmatter `name` + `description` (con trigger words).
2. Agregala a la tabla/catálogo de este router y a `manifest.json`.
3. Si es de UI, enlazala desde la sección UI.
4. Probala con un pedido real y ajustá la descripción para que el enrutamiento la elija.

## Anti-patrones

- Cargar 5 skills a la vez y no leer ninguna.
- Escribir UI a mano sin mirar los packs disponibles.
- Importar un pack y dejarlo tal cual (demo, datos de ejemplo, scripts de terceros).
- Usar 256 px de icono en un botón de 40 px, o mezclar outline + flat + golden.
- Poner lógica de economía en el cliente.
- Decir "listo" sin Play, sin Output y sin captura.
