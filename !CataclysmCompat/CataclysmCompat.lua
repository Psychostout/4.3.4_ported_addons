--[[--------------------------------------------------------------------------
    !CataclysmCompat
    -------------------------------------------------------------------------
    A compatibility shim that lets older (TBC 2.4.3 / WotLK 3.3.5) addons run
    on the 4.3.4 Cataclysm client (Interface 40300).

    It restores / re-implements API functions, globals and constants that were
    changed or removed when the game moved from 3.3.5a to 4.x, so that legacy
    addon code which still calls them keeps working instead of erroring out.

    This addon has no UI and no SavedVariables. It only patches the global
    environment as early as possible (it is named with a leading "!" so the
    client loads it before all normal addons).

    Everything is guarded with existence checks so that, if Blizzard already
    provides a working implementation under 4.3.4, the native one is kept.
----------------------------------------------------------------------------]]

local _G = _G

-- Helper: only define a global if it does not already exist on this client.
local function ensure(name, fn)
    if _G[name] == nil then
        _G[name] = fn
    end
end

--==========================================================================--
-- 1. Pet happiness (removed in 4.0.1 when hunter pets stopped needing food)
--==========================================================================--
ensure("GetPetHappiness", function()
    return 3, 1, 0   -- 3 = happy, full damage
end)

ensure("HasPetUI", function()
    local hasPet = UnitExists and UnitExists("pet")
    return hasPet and true or false, false
end)

if _G.PET_HAPPINESS1 == nil then _G.PET_HAPPINESS1 = "Unhappy" end
if _G.PET_HAPPINESS2 == nil then _G.PET_HAPPINESS2 = "Content" end
if _G.PET_HAPPINESS3 == nil then _G.PET_HAPPINESS3 = "Happy" end

--==========================================================================--
-- 2. Talent / spec API changes (Cataclysm reworked the talent / spec system)
--==========================================================================--
ensure("GetActiveTalentGroup", function(...)
    if _G.GetActiveSpecGroup then return GetActiveSpecGroup(...) end
    return 1
end)

ensure("GetNumTalentGroups", function(...)
    if _G.GetNumSpecGroups then return GetNumSpecGroups(...) end
    return 1
end)

ensure("SetActiveTalentGroup", function(...)
    if _G.SetActiveSpecGroup then return SetActiveSpecGroup(...) end
end)

ensure("GetPrimaryTalentTree", function()
    if not _G.GetNumTalentTabs or not _G.GetTalentTabInfo then return nil end
    local best, bestPoints = nil, -1
    for tab = 1, (GetNumTalentTabs() or 0) do
        local _, _, pointsSpent = GetTalentTabInfo(tab)
        if pointsSpent and pointsSpent > bestPoints then
            bestPoints = pointsSpent
            best = tab
        end
    end
    return best
end)

--==========================================================================--
-- 3. Combat ratings / stats constants that moved in 4.x
--==========================================================================--
if _G.CR_WEAPON_SKILL == nil then _G.CR_WEAPON_SKILL = 0 end

--==========================================================================--
-- 4. Buff / debuff helpers removed in 3.x but still referenced by very old
--    (2.4.3) addons.
--==========================================================================--
ensure("GetPlayerBuffTexture", function(id)
    local _, _, icon = UnitBuff("player", id)
    return icon
end)
ensure("GetPlayerBuffName", function(id)
    local name = UnitBuff("player", id)
    return name
end)

--==========================================================================--
-- 5. SpellID / spell book helpers
--==========================================================================--
ensure("GetSpellName", function(index, bookType)
    if _G.GetSpellBookItemName then return GetSpellBookItemName(index, bookType) end
    return GetSpellInfo(index, bookType)
end)

ensure("GetSpellBookItemTexture", function(index, bookType)
    if _G.GetSpellTexture then return GetSpellTexture(index, bookType) end
end)

-- Done. This file intentionally does nothing visible in-game.
