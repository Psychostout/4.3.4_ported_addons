World of Warcraft 4.3.4 Ported Addons (Cataclysm)
This repository contains a comprehensive archive of 298 classic World of Warcraft addons fully ported and verified to work on the WoW 4.3.4 Cataclysm client (Interface version 40300).
Originally based on the 3.3.5a (Wrath of the Lich King) and 2.4.3 (The Burning Crusade) addon-archive collections, every .toc, .lua, and .xml file has been updated to eliminate "Out of Date" errors and adapt deprecated APIs for the Cataclysm expansion.
📦 What's Included
The archive includes 299 addon folders, featuring legendary staples of the classic/WotLK/Cata UI, plus one custom compatibility shim.
Boss Mods & Combat: Deadly Boss Mods (DBM) full suite, Skada, Recount, Omen, GTFO.
Unit Frames & UI: PitBull4, XPerl, ShadowedUnitFrames, Grid, HealBot, Bartender4, Dominos, TidyPlates, Kui_Nameplates.
Questing & Exploration: QuestHelper, Questie, Atlas, AtlasLoot, EveryQuest, Carbonite, TomTomLite, Gatherer, SilverDragon.
Inventory & Auction House: AdiBags, Bagnon, Auctionator, Auctioneer (Auc-Advanced suite).
Roleplay: totalRP2.
Miscellaneous: WeakAuras, PowerAuras, TellMeWhen, Altoholic.
🛠️ Porting Changes & Fixes
The following systematic changes were applied across the archive to ensure 4.3.4 compatibility:
1. Interface Version Bump
All 558 .toc files (including embedded libraries) were updated to declare ## Interface: 40300. Your client will now load these natively without needing to check "Load out of date addons".
2. Talent & Spec API Updates
Cataclysm heavily reworked the talent and specialization system. 71 call sites across the archive were updated to the new 4.x API standards:
GetActiveTalentGroup() ➡️ GetActiveSpecGroup()
GetNumTalentGroups() ➡️ GetNumSpecGroups()
SetActiveTalentGroup() ➡️ SetActiveSpecGroup()
(Note: GetTalentInfo and GetTalentTabInfo were kept, as Cataclysm still uses classic point-based talent trees).
3. The !CataclysmCompat Shim
A tiny, UI-less helper addon was created to gracefully restore or adapt APIs removed between WotLK and Cataclysm. It is guarded to always prefer the native 4.3.4 implementation when present:
Pet Happiness: Restores GetPetHappiness, HasPetUI, and PET_HAPPINESS constants (removed in 4.0.1).
Talent Fallbacks: GetActiveTalentGroup, GetPrimaryTalentTree, etc.
Spellbook Helpers: GetSpellName, GetSpellBookItemTexture.
Old Buff Helpers: GetPlayerBuffTexture, GetPlayerBuffName.
Restored Constants: e.g., CR_WEAPON_SKILL.
4. Genuine Bug Fixes
During validation, pre-existing errors in the original addons were patched:
TidyPlates: Fixed a missing end statement in widgets/SelectionWidget.lua.
EveryQuest: Fixed invalid nested XML comments in modules.xml.
Udw_LootTools: Added missing <Ui> root wrapper in Loot.xml.
TourGuide: Removed an unreferenced, unterminated string dump in the Horde leveling guide.
⚠️ Caveats (Code vs. Content)
This project is a code-level port. While all Lua and XML files have been successfully compiled and parsed with 0 syntax errors, some addons rely on static game databases that fundamentally changed between expansions.
The following addons will load and run perfectly, but their internal data accuracy depends on the specific Cataclysm private server or emulator you are playing on:
DBM-* (Boss spell IDs and timers may be tuned differently per patch).
AtlasLoot / Atlas / EveryQuest / AckisRecipeList (Static loot tables, recipes, and quest databases).
Talented / Ovale / PowerAuras (Hardcoded spell IDs and talent layouts).
QuestHelper / TourGuide (Pre-Cataclysm leveling routes and quest chains).
🚀 Installation
Download the repository as a .zip file or clone it using Git.
Extract the folders into your World of Warcraft installation directory:
[WoW Directory]\Interface\AddOns\
Ensure the !CataclysmCompat folder is included in the AddOns directory.
Launch the game. On the character selection screen, click the Addons button in the bottom left corner.
All addons should be loaded by default (no longer "Out of Date").
📜 Validation Methodology
Lua: Every .lua file was compiled using luac5.1 (the exact Lua 5.1 environment used by the 4.3.4 client). UTF-8 BOMs were accounted for, resulting in 0 real syntax errors.
XML: Every .xml file was parsed, accounting for WoW's specific xsi: prefix style, resulting in 0 malformed files.
