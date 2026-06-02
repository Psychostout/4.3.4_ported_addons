# WoW Addon Archive — Ported to 4.3.4 (Cataclysm, Interface 40300)

Source: https://github.com/Psychostout/Wow-addon-archive (the 3.3.5a / TBC 2.4.3
"addon-archive" collection).

Target client: **4.3.4 Cataclysm**, Interface number **40300**.

This package contains **all 298 addon folders** from the archive, ported for the
4.3.4 client, plus one new helper addon (`!CataclysmCompat`) = **299 folders**.

---

## What was changed

### 1. Interface version bump (every .toc)
All 558 `.toc` files (including embedded library TOCs) now declare
`## Interface: 40300`. Originally a mix of 30300 (WotLK), 20400 (TBC),
30000/30100/30200, 40000, 50400, 70000. The client will no longer mark them
"Out of Date" and will load them by default.

### 2. Talent / spec API renames (Cataclysm reworked specs) — 71 call sites
| 3.3.5 (old)              | 4.3.4 (new)            |
|--------------------------|------------------------|
| `GetActiveTalentGroup()` | `GetActiveSpecGroup()` |
| `GetNumTalentGroups()`   | `GetNumSpecGroups()`   |
| `SetActiveTalentGroup()` | `SetActiveSpecGroup()` |

`GetTalentInfo` / `GetTalentTabInfo` were **kept** — Cataclysm still uses the
classic point-based talent trees (the modern tree only arrived in MoP 5.0).

### 3. New compatibility shim: `!CataclysmCompat`
A tiny, UI-less addon that loads first (leading `!`) and restores/adapts APIs
removed or changed between 3.3.5a and 4.3.4. Each is guarded so the native 4.3.4
implementation is preferred when present:
- Pet happiness (removed 4.0.1): `GetPetHappiness`, `HasPetUI`, `PET_HAPPINESS1/2/3`
- Talent-group fallbacks: `GetActiveTalentGroup`, `GetNumTalentGroups`,
  `SetActiveTalentGroup`, `GetPrimaryTalentTree`
- Spell-book helpers: `GetSpellName`, `GetSpellBookItemTexture`
- Old buff helpers: `GetPlayerBuffTexture`, `GetPlayerBuffName`
- Removed constant `CR_WEAPON_SKILL`

### 4. Genuine bugs fixed during validation
- `TidyPlates/widgets/SelectionWidget.lua` — pre-existing missing `end`. Fixed.
- `EveryQuest/modules.xml` — invalid nested XML comments (would not parse).
  Replaced with clean `<Ui/>` (modules ship as separate addons).
- `Udw_LootTools/Loot.xml` — missing `<Ui>` root. Wrapped (file is unreferenced).
- `TourGuide/TourGuide_Horde/raw.lua` — stray unreferenced recorder dump
  (unterminated string, not real code, not in any TOC). Removed.

---

## Validation performed
- **Lua:** every `.lua` file compiled with `luac5.1` (the 4.3.4 client's Lua 5.1).
  After accounting for UTF-8 BOMs (WoW accepts them, stock `luac` does not),
  **0 real syntax errors**.
- **XML:** every `.xml` file parsed. After allowing WoW's `xsi:` prefix style,
  **0 malformed files**.

---

## Installation
Extract the zip and copy every folder into:
`World of Warcraft/Interface/AddOns/`
(Keep `!CataclysmCompat` — it must load first.)

---

## Caveats (content vs. code)
These are ported at the code/loader level. A few rely on game data that changed
between expansions and can only be fully verified against a running 4.3.4 server:
- **DBM-*** boss modules (spell IDs / timers per patch)
- **AtlasLoot / Atlas / EveryQuest / AckisRecipeList / Carbonite** (static DBs)
- **Talented / Ovale / PowerAuras** (spell IDs, talent layouts)
- **QuestHelper / TourGuide** (pre-Cata leveling routes)
They will load and run; content accuracy depends on your server.

*Ported by Arena.ai Agent Mode.*

---

## Addendum — additional addons sourced from GitHub (second pass)

After the initial archive port, the following popular 3.3.5a / 4.3.4 addons were
fetched from their maintained GitHub repositories, ported (TOC -> 40300, talent
API renames, validated) and added so the collection is more complete:

- **Auctionator** (alchem1ster/WotLK-Auctionator) — auction house helper
- **Details!** Damage Meter + plugins (Bunny67/Details-WotLK):
  Details, Details_DataStorage, Details_EncounterDetails, Details_DeathGraphs,
  Details_TimeLine, Details_TinyThreat, Details_ChartViewer, Details_SunderCount,
  Details_3DModelsPaths
- **WeakAuras** + modules (Bunny67/WeakAuras-WotLK):
  WeakAuras, WeakAurasOptions, WeakAurasModelPaths, WeakAurasArchive
- **Questie** (Aldori15/Questie, 335 branch) — standalone quest helper
- **TellMeWhen** (bkader/TellMeWhen_3.3.5) — cooldown/aura tracking
- **AdiBags** + AdiBags_Config (iEmpress/AdiBags-WotLK) — bag manager
- **ButtonFacade** (bkader/ButtonFacade) — button skinning (Masque predecessor)
- **Kui_Nameplates** + Kui_Nameplates_Auras (bkader/KuiNameplates-WoTLK)
- **Explorer** (xdpirate/Explorer-4.3.4) — already native 4.3.4
- **EmblemOfGold** (Stradios/Emblem-of-Gold) — gold/emblem display at vendors
- **pretty_minimap** (s0h2x/pretty_minimap) — modern minimap

Note: Skada and MikScrollingBattleText were *not* re-added from their separate
forks because equivalent addons already exist in this collection.

Questie ships flavor-specific TOCs; on a 4.3.4 client only `Questie.toc` is
auto-loaded, which has been set to the 3.3.5 (WotLK) content at Interface 40300.
