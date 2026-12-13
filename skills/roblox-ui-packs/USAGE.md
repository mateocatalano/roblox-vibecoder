# UI Packs — guía de uso obligatoria

Esta skill es el **depósito local de packs de UI, iconos y sistemas** del proyecto. No es
decorativa: si estás haciendo una UI, un HUD, un menú, una tienda, una quest, un panel de
admin, un timer o necesitás iconos, **tenés que abrir esta guía y decidir explícitamente si
alguno de los packs sirve**. Si ninguno sirve, decilo en una línea y seguí con
`roblox-ui-maker` / `roblox-ui`.

Carpeta base (relativa a la raíz del paquete):

```
skills/roblox-ui-packs/Roblox Studio Assets_Kits_Packs/
```

Ruta absoluta: `<ruta-al-repo>/skills/roblox-ui-packs/Roblox Studio Assets_Kits_Packs/`.
Si esa ruta no existe (por ejemplo en el teléfono), **no inventes**: pedile al usuario que
importe el `.rbxm` al place (arrastrarlo al Explorer) y después inspeccionalo con
`get_tree` / `get_properties`.

## Inventario

| Archivo | Tipo | Tamaño | Qué es | Usalo cuando |
|---|---|---|---|---|
| `ui kit.rbxm` | Modelo Roblox | 38 KB | Kit general de componentes: `ScreenGui`, `ImageLabel`, `TextLabel`, `CanvasGroup`, `UIGradient`, `UIStroke`, `UIScale` | Base rápida de HUD, menú, panel o botonera |
| `stud ui pack.rbxm` | Modelo Roblox | 77 KB | UI estilo *stud* retro: `ScreenGui`, `ImageButton`, `ScrollingFrame`, `UICorner`, `UIGridLayout`, `UIListLayout`, `UIStroke` | Juego con estética stud/clásica, tienda, inventario |
| `Quest System.rbxm` | Modelo Roblox | 83 KB | Sistema de misiones: `ScreenGui`, `BillboardGui`, `ProximityPrompt`, `RemoteFunction`, `ModuleScript`, `Highlight` | Quests, objetivos, NPCs con misión, progreso |
| `omg emotes woww its mangos.rbxm` | Modelo Roblox | 56 KB | Emotes: `ImageButton`/`ImageLabel`, `LocalScript`, animaciones | Rueda/menú de emotes, cosméticos sociales |
| `Admin Panel Made By ntdggie!.rbxl` | Place | 104 KB | Place de ejemplo con panel de administración | Referencia de admin/mod tools; copiar UI y auditar scripts |
| `Exclusive_200_Vector_Pack (1) (2).zip` | Iconos PNG | 2,3 MB | ~200 vectores (231 entradas), incluye coronas y variantes | Iconos de HUD, tienda, monedas, botones |
| `Free Icon Pack v3.1 (Basic).zip` | Iconos PNG | 6,1 MB | 2.446 entradas por categoría (Animal, etc.), 64/256 px, outline y “Golden” | Iconos consistentes de pets, botones, inventario |
| `Timer Overlays v1.0.zip` | Overlays PNG | 199 KB | 12 overlays: `Now!`, `15/30/45Mins`, `1–24Hours` + PDF | Temporizadores de ronda, evento o oferta |

## Regla: cómo se usan (y que se usen)

### 1. HUD/menú/tienda nuevo → base + estilo
1. Leé `roblox-ui-maker` (si es UI nueva con referencia de estilo) **o** `roblox-ui` +
   `roblox-ui-implementation` (si es un cambio chico).
2. Elegí UN pack base:
   - estética stud/retro → `stud ui pack.rbxm`
   - estética neutra/moderna → `ui kit.rbxm`
3. Importá el `.rbxm` a `StarterGui` (ver “Importar” abajo).
4. Inspeccioná el árbol (`get_tree`) y **quedate solo con los componentes que vas a usar**.
   Borrá demos, datos de ejemplo, scripts de prueba y conexiones que no correspondan.
5. Re-estilá con los tokens del proyecto (paleta, fuente, corner radius, stroke). No dejes
   la UI del pack “tal cual”: el pack es el esqueleto, no el resultado final.
6. Verificá en `Play` en teléfono (safe area, tap targets ≥ 44 px lógicos, texto legible).

### 2. Icons (vector pack / free icon pack)
1. **Elegí UN solo pack y UN solo estilo** (flat, outline o golden). Mezclar estilos se ve
   barato.
2. Descomprimí solo los iconos que vas a usar a `ui/icons/` del proyecto. No subas los
   2.446 PNG a Roblox.
3. Subilos como *Image* en el Asset Manager y usá `rbxassetid://…` en `ImageLabel` /
   `ImageButton`.
4. Para HUD usá **64 px**; para tienda/hero usá **256 px**. No uses 256 px en un botón de
   40 px.
5. Nombres: `icon_<categoria>_<accion>.png` (por ejemplo `icon_shop_coin.png`) para que el
   código y el `icons.json` de `roblox-ui-maker` coincidan.
6. Si el pipeline es HTML → JSON (UI maker), copiá únicamente los PNG elegidos y armá
   `ui/icons.json` con nombre → ruta; no metas el pack entero en el repo.

### 3. Timer overlays
1. Descomprimí `Timer Overlays v1.0.zip`. Son imágenes de estado (`Now!`, `15Mins`…), no un
   sistema.
2. Usalos como `ImageLabel` superpuesto, con un `TextLabel` de cuenta regresiva encima
   (o cambiá la imagen según el umbral).
3. Lógica en el servidor si el timer afecta la ronda; el cliente solo dibuja.
4. Precargá las imágenes (`ContentProvider:PreloadAsync`) para que no parpadeen.

### 4. Sistemas completos (Quest / Emotes / Admin)
Son **puntos de partida con lógica**, no cajas negras.
1. Importá el `.rbxm` a `ReplicatedStorage`/`ServerStorage`/`StarterGui` según el caso.
2. **Auditá los scripts antes de usarlos en producción**: buscá `require` externos,
   `HttpService`, `loadstring`, `InsertService`, teleports y remotes sin validar.
3. Migrá los datos a la capa del proyecto (`DataStore`/Profile del juego), no dejes el
   almacenamiento de ejemplo.
4. Revisá remotes: validación de tipos, rate-limit, autoridad del servidor.
5. Re-estilá la UI con los tokens del proyecto y probá el flujo completo en `Play`.
6. `Admin Panel …rbxl` es un **place**: abrilo aparte (File → Open) o insertalo como modelo
   para copiar el panel. Nunca lo dejes como segundo lugar en producción.

## Importar en Roblox Studio

**Método manual (siempre funciona)**
1. `View → Explorer`.
2. Seleccioná el destino (`StarterGui` para UI, `ServerStorage` para lógica oculta).
3. `File → Insert from File…` o arrastrá el `.rbxm` desde el Explorador de Windows al
   viewport/Explorer.
4. Para `.rbxl`: `File → Open…` (abre otro place). Copiá lo que necesites al place del
   proyecto.

**Con el MCP de rustudio (recomendado)**
La herramienta `insert_model` inserta un `.rbxm`/`.rbxmx` por ruta absoluta debajo de un
padre. Ejemplo:

```json
{"file": "<ruta-al-repo>\\skills\\roblox-ui-packs\\Roblox Studio Assets_Kits_Packs\\ui kit.rbxm", "parent": "StarterGui"}
```

Después de importar: `get_tree` para verificar nombres/clases, `get_source` para auditar
scripts, `get_properties` para sizing. Si la ruta no existe (por ejemplo en el teléfono),
pedile al usuario que importe el `.rbxm` a mano; no inventes el contenido.

**Con el MCP de Studio (comunidad)**
Usá su herramienta de importación de `.rbxm` si está disponible, o `insert_asset` solo para
assets por ID. Nada de asumir: si el import falló, el árbol no va a mostrar el modelo.

## Checklist post-import (obligatorio)

- [ ] El pack está en el lugar correcto (`StarterGui`, `ReplicatedStorage`, `ServerStorage`).
- [ ] Borré demos, datos de ejemplo y scripts sin usar.
- [ ] Audité scripts de terceros (require/HttpService/loadstring/remotes).
- [ ] La UI usa tokens del proyecto (paleta, fuente, radius, stroke).
- [ ] Mobile: safe area respetada, tap targets ≥ 44 px, texto legible.
- [ ] Escala correcta (`UIScale`/`UIAspectRatioConstraint`), sin offsets frágiles.
- [ ] Probado en `Play`; Output sin errores; captura revisada.
- [ ] Sé qué pack usé y por qué (o por qué no usé ninguno).

## Licencias y seguridad

- Los packs “Free” suelen permitir uso en tu juego, pero **siempre leé su licencia**.
- Packs pagados: no redistribuir, no revender, no incluir en asset packs; si la licencia
  prohíbe entrenamiento de IA, **no mandes sus PNG a modelos de imagen**.
- No commitees packs pagados al repo; commiteá solo el `icons.json` y el script de copia
  si la licencia lo permite.
- Cualquier script de un `.rbxm`/`.rbxl` de terceros se audita antes de producción.
- Créditos: si el pack los pide, agregalos en el README del juego.

## Errores comunes

| Síntoma | Causa | Fix |
|---|---|---|
| La UI se ve gigante/chica en el teléfono | Offsets fijos | `UIScale` + `Scale`, `UIAspectRatioConstraint` |
| Iconos borrosos | 64 px estirado | Usá 256 px en áreas grandes |
| Mezcla visual fea | Pack + estilo propio | Un pack, un estilo, tokens del proyecto |
| El timer no aparece | Imagen no precargada | `PreloadAsync` y `ImageLabel` con `ZIndex` correcto |
| Scripts del pack fallan | Dependencias/datos de ejemplo | Migrá a la capa de datos del proyecto |
| Remote explotable | Validación solo en cliente | Validar y limitar en el servidor |
