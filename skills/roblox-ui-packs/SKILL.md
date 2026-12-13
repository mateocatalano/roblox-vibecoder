---
name: roblox-ui-packs
description: Local collection of Roblox Studio UI kits, icon packs, vector assets, quest/admin/emote systems, and timer overlays stored in this skill folder. Use when the user asks to use, inspect, or import their local UI packs, icons, stud UI, or starter UI kits into Roblox Studio. MANDATORY for any UI work when a local pack may fit.
---

# Roblox UI Packs & Assets

Colección local de packs de UI, iconos y sistemas listos para importar en **Roblox Studio**:

```
skills/roblox-ui-packs/Roblox Studio Assets_Kits_Packs/
```

Ruta absoluta: `<ruta-al-repo>/skills/roblox-ui-packs/Roblox Studio Assets_Kits_Packs/`.

## Regla de uso (obligatoria)

**Antes de construir o tocar una UI, un HUD, un menú, una tienda, una quest, un panel de
admin, un timer o iconos, tenés que abrir `USAGE.md`** (en esta misma carpeta) y decidir
explícitamente si alguno de los packs sirve.

- Si sirve: usalo como base/esqueleto, importalo, re-estilalo con los tokens del proyecto y
  verificá en `Play`.
- Si no sirve: decilo en una línea ("ningún pack encaja, hago la UI desde cero con
  roblox-ui-maker") y seguí.
- Nunca ignorar esta skill en silencio.

## Contenido

| Archivo | Qué es | Cuándo |
|---|---|---|
| `USAGE.md` | Guía completa: inventario, importación, workflows, auditoría | **Leer siempre primero** |
| `ui kit.rbxm` | Kit general (ScreenGui, ImageLabel, CanvasGroup, UIStroke, UIScale) | HUD/menú/panel base |
| `stud ui pack.rbxm` | UI estilo stud retro | Juego con estética clásica |
| `Quest System.rbxm` | UI + lógica de misiones | Quests/objetivos |
| `omg emotes woww its mangos.rbxm` | Sistema/UI de emotes | Emote wheel |
| `Admin Panel Made By ntdggie!.rbxl` | Place con panel de admin | Referencia/auditoría |
| `Exclusive_200_Vector_Pack (1) (2).zip` | ~200 iconos vectoriales | Iconos de HUD/tienda |
| `Free Icon Pack v3.1 (Basic).zip` | 2.446 iconos (64/256, outline/golden) | Set de iconos consistente |
| `Timer Overlays v1.0.zip` | 12 overlays de tiempo | Rondas/eventos |

## Cómo importarlos (resumen)

1. `View → Explorer`, seleccioná el destino (`StarterGui` para UI).
2. `File → Insert from File…` o arrastrá el `.rbxm` al viewport/Explorer.
3. Los `.zip` se descomprimen: subí solo los PNG que uses como *Image* y referencialos con
   `rbxassetid://…`.
4. El `.rbxl` se abre como place aparte (File → Open) para copiar lo que sirva.
5. Auditá scripts de terceros (`require`, `HttpService`, `loadstring`, remotes) antes de
   producción.

Detalle completo, checklist, licencias y solución de problemas: **`USAGE.md`**.
