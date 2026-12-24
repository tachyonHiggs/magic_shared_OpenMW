
local effect_magnitude = {}

-- Units pulled from: https://github.com/OpenMW/openmw/blob/c322e245ee0924e47ccd6703a087077ca5a2affe/components/esm3/loadmgef.hpp#L69
---@enum Units
local Units = {
    MDT_None = 0,
    MDT_Feet = 1,
    MDT_Level = 2,
    MDT_Percentage = 3, -- Common
    MDT_Points = 4, -- Common
    MDT_TimesInt = 5
}

local effect_magnitude_units_by_id = {
    ["absorbattribute"] = Units.MDT_Points,
    ["absorbfatigue"] = Units.MDT_Points,
    ["absorbhealth"] = Units.MDT_Points,
    ["absorbmagicka"] = Units.MDT_Points,
    ["absorbskill"] = Units.MDT_Points,
    ["almsiviintervention"] = Units.MDT_None,
    ["blind"] = Units.MDT_Percentage,
    ["boundbattleaxe"] = Units.MDT_None,
    ["boundboots"] = Units.MDT_None,
    ["boundcuirass"] = Units.MDT_None,
    ["bounddagger"] = Units.MDT_None,
    ["boundgloves"] = Units.MDT_None,
    ["boundhelm"] = Units.MDT_None,
    ["boundlongbow"] = Units.MDT_None,
    ["boundlongsword"] = Units.MDT_None,
    ["boundmace"] = Units.MDT_None,
    ["boundshield"] = Units.MDT_None,
    ["boundspear"] = Units.MDT_None,
    ["burden"] = Units.MDT_Points,
    ["calmcreature"] = Units.MDT_Level,
    ["calmhumanoid"] = Units.MDT_Level,
    ["chameleon"] = Units.MDT_Percentage,
    ["charm"] = Units.MDT_Points,
    ["commandcreature"] = Units.MDT_Level,
    ["commandhumanoid"] = Units.MDT_Level,
    ["corprus"] = Units.MDT_None,
    ["cureblightdisease"] = Units.MDT_None,
    ["curecommondisease"] = Units.MDT_None,
    ["curecorprusdisease"] = Units.MDT_None,
    ["cureparalyzation"] = Units.MDT_None,
    ["curepoison"] = Units.MDT_None,
    ["damageattribute"] = Units.MDT_Points,
    ["damagefatigue"] = Units.MDT_Points,
    ["damagehealth"] = Units.MDT_Points,
    ["damagemagicka"] = Units.MDT_Points,
    ["damageskill"] = Units.MDT_Points,
    ["demoralizecreature"] = Units.MDT_Level,
    ["demoralizehumanoid"] = Units.MDT_Level,
    ["detectanimal"] = Units.MDT_Feet,
    ["detectenchantment"] = Units.MDT_Feet,
    ["detectkey"] = Units.MDT_Feet,
    ["disintegratearmor"] = Units.MDT_Points,
    ["disintegrateweapon"] = Units.MDT_Points,
    ["dispel"] = Units.MDT_Percentage,
    ["divineintervention"] = Units.MDT_None,
    ["drainattribute"] = Units.MDT_Points,
    ["drainfatigue"] = Units.MDT_Points,
    ["drainhealth"] = Units.MDT_Points,
    ["drainmagicka"] = Units.MDT_Points,
    ["drainskill"] = Units.MDT_Points,
    ["extraspell"] = Units.MDT_None,
    ["feather"] = Units.MDT_Points,
    ["firedamage"] = Units.MDT_Points,
    ["fireshield"] = Units.MDT_Points,
    ["fortifyattack"] = Units.MDT_Points,
    ["fortifyattribute"] = Units.MDT_Points,
    ["fortifyfatigue"] = Units.MDT_Points,
    ["fortifyhealth"] = Units.MDT_Points,
    ["fortifymagicka"] = Units.MDT_Points,
    ["fortifymaximummagicka"] = Units.MDT_TimesInt,
    ["fortifyskill"] = Units.MDT_Points,
    ["frenzycreature"] = Units.MDT_Level,
    ["frenzyhumanoid"] = Units.MDT_Level,
    ["frostdamage"] = Units.MDT_Points,
    ["frostshield"] = Units.MDT_Points,
    ["invisibility"] = Units.MDT_None,
    ["jump"] = Units.MDT_Points,
    ["levitate"] = Units.MDT_Points,
    ["light"] = Units.MDT_Points,
    ["lightningshield"] = Units.MDT_Points,
    ["lock"] = Units.MDT_Points,
    ["mark"] = Units.MDT_None,
    ["nighteye"] = Units.MDT_Points,
    ["open"] = Units.MDT_Points,
    ["paralyze"] = Units.MDT_None,
    ["poison"] = Units.MDT_Points,
    ["rallycreature"] = Units.MDT_Level,
    ["rallyhumanoid"] = Units.MDT_Level,
    ["recall"] = Units.MDT_None,
    ["reflect"] = Units.MDT_Percentage,
    ["removecurse"] = Units.MDT_None,
    ["resistblightdisease"] = Units.MDT_Percentage,
    ["resistcommondisease"] = Units.MDT_Percentage,
    ["resistcorprusdisease"] = Units.MDT_Percentage,
    ["resistfire"] = Units.MDT_Percentage,
    ["resistfrost"] = Units.MDT_Percentage,
    ["resistmagicka"] = Units.MDT_Percentage,
    ["resistnormalweapons"] = Units.MDT_Percentage,
    ["resistparalysis"] = Units.MDT_Percentage,
    ["resistpoison"] = Units.MDT_Percentage,
    ["resistshock"] = Units.MDT_Percentage,
    ["restoreattribute"] = Units.MDT_Points,
    ["restorefatigue"] = Units.MDT_Points,
    ["restorehealth"] = Units.MDT_Points,
    ["restoremagicka"] = Units.MDT_Points,
    ["restoreskill"] = Units.MDT_Points,
    ["sanctuary"] = Units.MDT_Percentage,
    ["shield"] = Units.MDT_Points,
    ["shockdamage"] = Units.MDT_Points,
    ["silence"] = Units.MDT_None,
    ["slowfall"] = Units.MDT_Points,
    ["soultrap"] = Units.MDT_None,
    ["sound"] = Units.MDT_Points,
    ["spellabsorption"] = Units.MDT_Percentage,
    ["stuntedmagicka"] = Units.MDT_None,
    ["summonancestralghost"] = Units.MDT_None,
    ["summonbear"] = Units.MDT_None,
    ["summonbonelord"] = Units.MDT_None,
    ["summonbonewalker"] = Units.MDT_None,
    ["summonbonewolf"] = Units.MDT_None,
    ["summoncenturionsphere"] = Units.MDT_None,
    ["summonclannfear"] = Units.MDT_None,
    ["summoncreature04"] = Units.MDT_None,
    ["summoncreature05"] = Units.MDT_None,
    ["summondaedroth"] = Units.MDT_None,
    ["summondremora"] = Units.MDT_None,
    ["summonfabricant"] = Units.MDT_None,
    ["summonflameatronach"] = Units.MDT_None,
    ["summonfrostatronach"] = Units.MDT_None,
    ["summongoldensaint"] = Units.MDT_None,
    ["summongreaterbonewalker"] = Units.MDT_None,
    ["summonhunger"] = Units.MDT_None,
    ["summonscamp"] = Units.MDT_None,
    ["summonskeletalminion"] = Units.MDT_None,
    ["summonstormatronach"] = Units.MDT_None,
    ["summonwingedtwilight"] = Units.MDT_None,
    ["summonwolf"] = Units.MDT_None,
    ["sundamage"] = Units.MDT_Points,
    ["swiftswim"] = Units.MDT_Points,
    ["telekinesis"] = Units.MDT_Feet,
    ["turnundead"] = Units.MDT_Level,
    ["vampirism"] = Units.MDT_None,
    ["waterbreathing"] = Units.MDT_None,
    ["waterwalking"] = Units.MDT_None,
    ["weaknesstoblightdisease"] = Units.MDT_Percentage,
    ["weaknesstocommondisease"] = Units.MDT_Percentage,
    ["weaknesstocorprusdisease"] = Units.MDT_Percentage,
    ["weaknesstofire"] = Units.MDT_Percentage,
    ["weaknesstofrost"] = Units.MDT_Percentage,
    ["weaknesstomagicka"] = Units.MDT_Percentage,
    ["weaknesstonormalweapons"] = Units.MDT_Percentage,
    ["weaknesstopoison"] = Units.MDT_Percentage,
    ["weaknesstoshock"] = Units.MDT_Percentage,
}

---@param id string
---@return Units
effect_magnitude.get_unit_from_id = function(id)
    local unit = effect_magnitude_units_by_id[id]

    if unit == nil then
        unit = Units.MDT_None -- If no entry in dictionary, no units
    end

    return unit
end

---@param id string
---@return string
effect_magnitude.get_unit_string_from_id = function(id) 

    local string
    local magnitude_unit = effect_magnitude.get_unit_from_id(id)

    if magnitude_unit == Units.MDT_Feet then
        string = " ft"

    elseif magnitude_unit == Units.MDT_Level then
        string = " lvl"

    elseif magnitude_unit == Units.MDT_Percentage then
        string = " %"

    elseif magnitude_unit == Units.MDT_Points then
        string = " pt"

    elseif magnitude_unit == Units.MDT_TimesInt then -- TODO: this one might not work as expected
        string = " x"

    else -- Units.MDT_None
        string = ""
    end

    return string
end


---@param id string
---@return string
effect_magnitude.get_unit_plural = function(id) 

    local string
    local magnitude_unit = effect_magnitude.get_unit_from_id(id)

    if magnitude_unit == Units.MDT_Feet then
        string = "s"

    elseif magnitude_unit == Units.MDT_Level then
        string = "s"

    elseif magnitude_unit == Units.MDT_Percentage then
        string = ""

    elseif magnitude_unit == Units.MDT_Points then
        string = "s"

    elseif magnitude_unit == Units.MDT_TimesInt then -- TODO: this one might not work as expected
        string = ""

    else -- Units.MDT_None
        string = ""
    end

    return string
end

return effect_magnitude