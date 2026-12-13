local I = require('openmw.interfaces')

local shared_settings = {}

shared_settings.General = {
    {
        key = 'allow_negative_effects',
        renderer = 'checkbox',
        name = 'Allow Negative Effects on Self Enchantments',
        description = "When enabled, 'Harmful' effects will negatively contribute to Spells targeted to 'On Self', allowing even more powerful Spells with drawbacks! Only works on On-Self effects and contributes negatively half as much, ie -'Effect Cost'/2. Can also decrease the value of the item. The harmful effects ignore their position in the list, ie ignore compounding effect index, and instead are automatically sorted to the bottom.",
        default = false,
        argument = {
            disabled = false,
        }
    },
}

shared_settings.Effect_Cost = {
    {
        key = 'remove_compound_effect_cost',
        renderer = 'checkbox',
        name = 'Remove compounding cost of multiple effects',
        description = 'When enabled, makes added effects past the first one have the same cost instead of the Vanilla implementation (Vanilla uses compounding effects costs after the first effect)',
        default = false,
        argument = {
            disabled = false,
        }
    },
    {
        key = 'make_fortify_skill_interactions_costlier',
        renderer = 'checkbox',
        name = 'Make Fortify Skill Interactions Costlier',
        description = 'When enabled, forces interaction based fortify skill effects to have a significantly higher enchanting cost, 100x the base cost. IE alchemy, speechcraft, mercantile, enchant, and armorer. This is to discourage the creation of "Fortify Speechcraft 100 points for 1 second" type effects.',
        default = false,
        argument = {
            disabled = false,
        }
    },
    {
        key = 'allow_duplicate_effects',
        renderer = 'checkbox',
        name = 'Allow Duplicate Effects',
        description = 'When enabled, effects can be added multiple times to the same enchantment',
        default = false,
        argument = {
            disabled = false,
        }
    },
}

shared_settings.Cheats = {
    {
        key = 'free_spells_from_vendors',
        renderer = 'checkbox',
        name = 'Free Spells from Vendors',
        description = 'When enabled, Spells created by Vendors are free and cost 0 gold',
        default = false,
        argument = {
            disabled = false,
        }
    },
    {
        key = 'show_all_magic_effects',
        renderer = 'checkbox',
        name = 'Show all Magic effects',
        description = 'When enabled, the Spellmaking menu will feature all possible magic effects instead of only player known ones.',
        default = false,
        argument = {
            disabled = false,
        }
    },
}

return shared_settings