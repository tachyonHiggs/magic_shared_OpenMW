
local effect_magnitude = {}

-- Units pulled from: https://github.com/OpenMW/openmw/blob/c322e245ee0924e47ccd6703a087077ca5a2affe/components/esm3/loadmgef.hpp#L69
---@enum effect_magnitude.Units
effect_magnitude.Units = {
    MDT_None = 0,
    MDT_Feet = 1,
    MDT_Level = 2,
    MDT_Percentage = 3, -- Common
    MDT_Points = 4, -- Common
    MDT_TimesInt = 5
}

local effect_magnitude_units_by_id = {
    ["absorbattribute"] = effect_magnitude.Units.MDT_Points,
    ["absorbfatigue"] = effect_magnitude.Units.MDT_Points,
    ["absorbhealth"] = effect_magnitude.Units.MDT_Points,
    ["absorbmagicka"] = effect_magnitude.Units.MDT_Points,
    ["absorbskill"] = effect_magnitude.Units.MDT_Points,
    ["almsiviintervention"] = effect_magnitude.Units.MDT_None,
    ["blind"] = effect_magnitude.Units.MDT_Percentage,
    ["boundbattleaxe"] = effect_magnitude.Units.MDT_None,
    ["boundboots"] = effect_magnitude.Units.MDT_None,
    ["boundcuirass"] = effect_magnitude.Units.MDT_None,
    ["bounddagger"] = effect_magnitude.Units.MDT_None,
    ["boundgloves"] = effect_magnitude.Units.MDT_None,
    ["boundhelm"] = effect_magnitude.Units.MDT_None,
    ["boundlongbow"] = effect_magnitude.Units.MDT_None,
    ["boundlongsword"] = effect_magnitude.Units.MDT_None,
    ["boundmace"] = effect_magnitude.Units.MDT_None,
    ["boundshield"] = effect_magnitude.Units.MDT_None,
    ["boundspear"] = effect_magnitude.Units.MDT_None,
    ["burden"] = effect_magnitude.Units.MDT_Points,
    ["calmcreature"] = effect_magnitude.Units.MDT_Level,
    ["calmhumanoid"] = effect_magnitude.Units.MDT_Level,
    ["chameleon"] = effect_magnitude.Units.MDT_Percentage,
    ["charm"] = effect_magnitude.Units.MDT_Points,
    ["commandcreature"] = effect_magnitude.Units.MDT_Level,
    ["commandhumanoid"] = effect_magnitude.Units.MDT_Level,
    ["corprus"] = effect_magnitude.Units.MDT_None,
    ["cureblightdisease"] = effect_magnitude.Units.MDT_None,
    ["curecommondisease"] = effect_magnitude.Units.MDT_None,
    ["curecorprusdisease"] = effect_magnitude.Units.MDT_None,
    ["cureparalyzation"] = effect_magnitude.Units.MDT_None,
    ["curepoison"] = effect_magnitude.Units.MDT_None,
    ["damageattribute"] = effect_magnitude.Units.MDT_Points,
    ["damagefatigue"] = effect_magnitude.Units.MDT_Points,
    ["damagehealth"] = effect_magnitude.Units.MDT_Points,
    ["damagemagicka"] = effect_magnitude.Units.MDT_Points,
    ["damageskill"] = effect_magnitude.Units.MDT_Points,
    ["demoralizecreature"] = effect_magnitude.Units.MDT_Level,
    ["demoralizehumanoid"] = effect_magnitude.Units.MDT_Level,
    ["detectanimal"] = effect_magnitude.Units.MDT_Feet,
    ["detectenchantment"] = effect_magnitude.Units.MDT_Feet,
    ["detectkey"] = effect_magnitude.Units.MDT_Feet,
    ["disintegratearmor"] = effect_magnitude.Units.MDT_Points,
    ["disintegrateweapon"] = effect_magnitude.Units.MDT_Points,
    ["dispel"] = effect_magnitude.Units.MDT_Percentage,
    ["divineintervention"] = effect_magnitude.Units.MDT_None,
    ["drainattribute"] = effect_magnitude.Units.MDT_Points,
    ["drainfatigue"] = effect_magnitude.Units.MDT_Points,
    ["drainhealth"] = effect_magnitude.Units.MDT_Points,
    ["drainmagicka"] = effect_magnitude.Units.MDT_Points,
    ["drainskill"] = effect_magnitude.Units.MDT_Points,
    ["extraspell"] = effect_magnitude.Units.MDT_None,
    ["feather"] = effect_magnitude.Units.MDT_Points,
    ["firedamage"] = effect_magnitude.Units.MDT_Points,
    ["fireshield"] = effect_magnitude.Units.MDT_Points,
    ["fortifyattack"] = effect_magnitude.Units.MDT_Points,
    ["fortifyattribute"] = effect_magnitude.Units.MDT_Points,
    ["fortifyfatigue"] = effect_magnitude.Units.MDT_Points,
    ["fortifyhealth"] = effect_magnitude.Units.MDT_Points,
    ["fortifymagicka"] = effect_magnitude.Units.MDT_Points,
    ["fortifymaximummagicka"] = effect_magnitude.Units.MDT_TimesInt,
    ["fortifyskill"] = effect_magnitude.Units.MDT_Points,
    ["frenzycreature"] = effect_magnitude.Units.MDT_Level,
    ["frenzyhumanoid"] = effect_magnitude.Units.MDT_Level,
    ["frostdamage"] = effect_magnitude.Units.MDT_Points,
    ["frostshield"] = effect_magnitude.Units.MDT_Points,
    ["invisibility"] = effect_magnitude.Units.MDT_None,
    ["jump"] = effect_magnitude.Units.MDT_Points,
    ["levitate"] = effect_magnitude.Units.MDT_Points,
    ["light"] = effect_magnitude.Units.MDT_Points,
    ["lightningshield"] = effect_magnitude.Units.MDT_Points,
    ["lock"] = effect_magnitude.Units.MDT_Points,
    ["mark"] = effect_magnitude.Units.MDT_None,
    ["nighteye"] = effect_magnitude.Units.MDT_Points,
    ["open"] = effect_magnitude.Units.MDT_Points,
    ["paralyze"] = effect_magnitude.Units.MDT_None,
    ["poison"] = effect_magnitude.Units.MDT_Points,
    ["rallycreature"] = effect_magnitude.Units.MDT_Level,
    ["rallyhumanoid"] = effect_magnitude.Units.MDT_Level,
    ["recall"] = effect_magnitude.Units.MDT_None,
    ["reflect"] = effect_magnitude.Units.MDT_Percentage,
    ["removecurse"] = effect_magnitude.Units.MDT_None,
    ["resistblightdisease"] = effect_magnitude.Units.MDT_Percentage,
    ["resistcommondisease"] = effect_magnitude.Units.MDT_Percentage,
    ["resistcorprusdisease"] = effect_magnitude.Units.MDT_Percentage,
    ["resistfire"] = effect_magnitude.Units.MDT_Percentage,
    ["resistfrost"] = effect_magnitude.Units.MDT_Percentage,
    ["resistmagicka"] = effect_magnitude.Units.MDT_Percentage,
    ["resistnormalweapons"] = effect_magnitude.Units.MDT_Percentage,
    ["resistparalysis"] = effect_magnitude.Units.MDT_Percentage,
    ["resistpoison"] = effect_magnitude.Units.MDT_Percentage,
    ["resistshock"] = effect_magnitude.Units.MDT_Percentage,
    ["restoreattribute"] = effect_magnitude.Units.MDT_Points,
    ["restorefatigue"] = effect_magnitude.Units.MDT_Points,
    ["restorehealth"] = effect_magnitude.Units.MDT_Points,
    ["restoremagicka"] = effect_magnitude.Units.MDT_Points,
    ["restoreskill"] = effect_magnitude.Units.MDT_Points,
    ["sanctuary"] = effect_magnitude.Units.MDT_Percentage,
    ["shield"] = effect_magnitude.Units.MDT_Points,
    ["shockdamage"] = effect_magnitude.Units.MDT_Points,
    ["silence"] = effect_magnitude.Units.MDT_None,
    ["slowfall"] = effect_magnitude.Units.MDT_Points,
    ["soultrap"] = effect_magnitude.Units.MDT_None,
    ["sound"] = effect_magnitude.Units.MDT_Points,
    ["spellabsorption"] = effect_magnitude.Units.MDT_Percentage,
    ["stuntedmagicka"] = effect_magnitude.Units.MDT_None,
    ["summonancestralghost"] = effect_magnitude.Units.MDT_None,
    ["summonbear"] = effect_magnitude.Units.MDT_None,
    ["summonbonelord"] = effect_magnitude.Units.MDT_None,
    ["summonbonewalker"] = effect_magnitude.Units.MDT_None,
    ["summonbonewolf"] = effect_magnitude.Units.MDT_None,
    ["summoncenturionsphere"] = effect_magnitude.Units.MDT_None,
    ["summonclannfear"] = effect_magnitude.Units.MDT_None,
    ["summoncreature04"] = effect_magnitude.Units.MDT_None,
    ["summoncreature05"] = effect_magnitude.Units.MDT_None,
    ["summondaedroth"] = effect_magnitude.Units.MDT_None,
    ["summondremora"] = effect_magnitude.Units.MDT_None,
    ["summonfabricant"] = effect_magnitude.Units.MDT_None,
    ["summonflameatronach"] = effect_magnitude.Units.MDT_None,
    ["summonfrostatronach"] = effect_magnitude.Units.MDT_None,
    ["summongoldensaint"] = effect_magnitude.Units.MDT_None,
    ["summongreaterbonewalker"] = effect_magnitude.Units.MDT_None,
    ["summonhunger"] = effect_magnitude.Units.MDT_None,
    ["summonscamp"] = effect_magnitude.Units.MDT_None,
    ["summonskeletalminion"] = effect_magnitude.Units.MDT_None,
    ["summonstormatronach"] = effect_magnitude.Units.MDT_None,
    ["summonwingedtwilight"] = effect_magnitude.Units.MDT_None,
    ["summonwolf"] = effect_magnitude.Units.MDT_None,
    ["sundamage"] = effect_magnitude.Units.MDT_Points,
    ["swiftswim"] = effect_magnitude.Units.MDT_Points,
    ["telekinesis"] = effect_magnitude.Units.MDT_Feet,
    ["turnundead"] = effect_magnitude.Units.MDT_Level,
    ["vampirism"] = effect_magnitude.Units.MDT_None,
    ["waterbreathing"] = effect_magnitude.Units.MDT_None,
    ["waterwalking"] = effect_magnitude.Units.MDT_None,
    ["weaknesstoblightdisease"] = effect_magnitude.Units.MDT_Percentage,
    ["weaknesstocommondisease"] = effect_magnitude.Units.MDT_Percentage,
    ["weaknesstocorprusdisease"] = effect_magnitude.Units.MDT_Percentage,
    ["weaknesstofire"] = effect_magnitude.Units.MDT_Percentage,
    ["weaknesstofrost"] = effect_magnitude.Units.MDT_Percentage,
    ["weaknesstomagicka"] = effect_magnitude.Units.MDT_Percentage,
    ["weaknesstonormalweapons"] = effect_magnitude.Units.MDT_Percentage,
    ["weaknesstopoison"] = effect_magnitude.Units.MDT_Percentage,
    ["weaknesstoshock"] = effect_magnitude.Units.MDT_Percentage,
}

---@param id string
---@return Units
effect_magnitude.get_unit_from_id = function(id)
    local unit = effect_magnitude_units_by_id[id]

    if unit == nil then
        unit = effect_magnitude.Units.MDT_None -- If no entry in dictionary, no units
    end

    return unit
end

---@param id string
---@return string
effect_magnitude.get_unit_string_from_id = function(id) 

    local string
    local magnitude_unit = effect_magnitude.get_unit_from_id(id)

    if magnitude_unit == effect_magnitude.Units.MDT_Feet then
        string = " ft"

    elseif magnitude_unit == effect_magnitude.Units.MDT_Level then
        string = " lvl"

    elseif magnitude_unit == effect_magnitude.Units.MDT_Percentage then
        string = " %"

    elseif magnitude_unit == effect_magnitude.Units.MDT_Points then
        string = " pt"

    elseif magnitude_unit == effect_magnitude.Units.MDT_TimesInt then -- TODO: this one might not work as expected
        string = " x"

    else -- effect_magnitude.Units.MDT_None
        string = ""
    end

    return string
end


---@param id string
---@return string
effect_magnitude.get_unit_plural = function(id) 

    local string
    local magnitude_unit = effect_magnitude.get_unit_from_id(id)

    if magnitude_unit == effect_magnitude.Units.MDT_Feet then
        string = "s"

    elseif magnitude_unit == effect_magnitude.Units.MDT_Level then
        string = "s"

    elseif magnitude_unit == effect_magnitude.Units.MDT_Percentage then
        string = ""

    elseif magnitude_unit == effect_magnitude.Units.MDT_Points then
        string = "s"

    elseif magnitude_unit == effect_magnitude.Units.MDT_TimesInt then -- TODO: this one might not work as expected
        string = ""

    else -- effect_magnitude.Units.MDT_None
        string = ""
    end

    return string
end

return effect_magnitude