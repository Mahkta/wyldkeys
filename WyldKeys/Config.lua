-- WyldKeys - keybind layout for WoW Forever
-- Copyright (C) 2026 Thomas Larsson
--
-- This program is free software: you can redistribute it and/or modify
-- it under the terms of the GNU General Public License as published by
-- the Free Software Foundation, either version 3 of the License, or
-- (at your option) any later version.
--
-- This program is distributed in the hope that it will be useful,
-- but WITHOUT ANY WARRANTY; without even the implied warranty of
-- MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
-- GNU General Public License for more details.
--
-- You should have received a copy of the GNU General Public License
-- along with this program.  If not, see <https://www.gnu.org/licenses/>.


-- Abilities per character. /kb apply puts them on the bars; keys left out
-- keep what is on them. A character without a section gets the keys only.
--
-- Format, one section per character:
--   ["Name"] = { ... }            or ["Name-Realm"] = { ... }; "Name-Realm" wins
--                                  (realm written without spaces, e.g. "Name-SomeRealm").
--   keys = { [key] = ability }     the ability on the button that key presses.
--   stealth / battle / defensive / cat / prowl / bear = { [key] = ability }
--                                  the bar that replaces the main bar in stealth
--                                  or in that stance; main bar keys only.
--                                  = "keys" means the same main bar abilities as keys.
--
-- Keys (see Layout.lua):
--   Main bar:      §  1  2  3  4  5  Q  E  R  F  T  G      (E is the interrupt)
--   Action Bar 2:  Shift+1 … Shift+5  Shift+Q (healing potion)  Shift+E  Shift+R
--                  Shift+F  Shift+§  Z  X
--   Action Bar 3:  Ctrl+1 … Ctrl+5  Shift+Z  Shift+X  Ctrl+Q
--                  Click 1-3 (buttons 10-12, no key)
--   F1 … F4:       Action Bar 5 buttons 9-12; stances, forms, auras or armors
--   Action Bar 4 and 5, no keys:  "Bar 4 1" … "Bar 4 12", "Bar 5 1" … "Bar 5 12".
--                  The shared slots are in Layout.lua (ns.UTILITY); a character
--                  sets the rest, and false leaves a shared slot alone.
--
-- Abilities:
--   "Spell Name"                   a spell, by its name in the spellbook
--   BEST_BOMB                      the best bomb in the bags at /kb apply
--   BEST_POTION                    the best healing potion in the bags at /kb apply
--   BEST_DRINK, BEST_FOOD          the best drink or food in the bags at /kb apply
--   BEST_BANDAGE                   the best bandage in the bags at /kb apply
--
-- The same on every character:
--   Abilities with a cooldown over 1 minute go behind Shift or Ctrl, never on
--   an unmodified key that is easy to hit by mistake
--   F1-F4      stances, forms or auras (warrior stances, druid forms, paladin
--              auras, mage armors); a healer can keep targeting there instead
--   Ctrl+1-5   long buffs and out-of-combat spells; casters: mana potion on Ctrl+2
--   Shift+Z/X  casters with mana: drink / food; others: food on Shift+Z
--   Ctrl+Q     bandages
--   Shift+Space  the damage mitigation used most often
--   Item(id, "Name")               one item, by item ID
--   First("A", "B")                the first of these spells the character knows
--   Best("kind")                   the best item of a kind in the bags at /kb apply
--   Empty()                        empties the button (an ability moved off this key)
--   Macro("Name", "label")         a macro by name; the label is for the overview only
--
-- Macros, optional:
--   macros = { ["Name"] = [[ macro text ]] }
--                                  made or updated for this character on /kb apply.
--                                  Name at most 16 letters, text at most 255 characters.
--
-- After a change: /reload, then /kb preview.

local addonName, ns = ...
local BEST_BOMB, BEST_POTION, Item, Macro = ns.BEST_BOMB, ns.BEST_POTION, ns.Item, ns.Macro
local BEST_DRINK, BEST_FOOD, BEST_BANDAGE = ns.BEST_DRINK, ns.BEST_FOOD, ns.BEST_BANDAGE
local First, Best, Empty = ns.First, ns.Best, ns.Empty

-- T fires the ranged weapon equipped, for every character that can use one.
-- Each of them lists PULL_MACRO under macros (the game keeps macros per character).
local PULL = Macro("WK Pull", "Ranged pull: fires the ranged weapon equipped")
local PULL_MACRO = [[
#showtooltip
/cast [equipped:Wands] Shoot; [equipped:Thrown] Throw; [equipped:Guns] Shoot Gun; [equipped:Crossbows] Shoot Crossbow; [equipped:Bows] Shoot Bow
]]

-- Click 1 (Action Bar 3, button 10): the coating for the weapon held.
-- Click: main hand, Shift+click: off hand.
local COAT = Macro("WK Coat", "Weapon coating for the weapon held: click main hand, Shift+click off hand")
local COAT_MACRO = [[
#showtooltip
/use [equipped:One-Handed Maces/Two-Handed Maces/Staves] {best:weightstone}; {best:stone}
/use [mod:shift] 17; 16
]]
local OIL = Macro("WK Oil", "Wizard oil on the weapon")
local OIL_MACRO = [[
#showtooltip
/use {best:oil}
/use 16
]]

ns.Config = {

  ["Galdorin"] = {
    keys = {
      ["§"] = "Charge",
      ["1"] = "Shield Block",
      ["2"] = "Revenge",
      ["3"] = "Heroic Strike",
      ["4"] = "Sunder Armor",
      ["5"] = "Victory Rush",
      ["Q"] = "Demoralizing Shout",
      ["E"] = "Shield Bash",
      ["R"] = "Cleave",
      ["F"] = "Taunt",
      ["T"] = PULL,
      ["G"] = "Disarm",
      ["Shift+1"] = "Last Stand",  -- emergency cooldown, next to Stoneform
      ["Shift+2"] = "Stoneform",   -- dwarf racial
      ["Shift+3"] = "Rend",
      -- Execute in Battle and Berserker Stance, Shield Wall (28) in Defensive.
      ["Shift+4"] = Macro("WK Execute", "Execute, or Shield Wall in Defensive Stance"),
      ["Shift+5"] = "Intimidating Shout",
      ["Shift+Q"] = BEST_POTION,
      ["Shift+E"] = "Bloodrage",
      ["Shift+R"] = "Thunder Clap",
      ["Shift+F"] = "Challenging Shout", -- level 26; area taunt, next to Taunt on F
      ["Z"] = "Battle Shout",
      -- Stances on Ctrl+1-3 (Berserker Stance at 30 gets Ctrl+3).
      ["F1"] = Macro("WK Arms", "Arms: Battle Stance and Arms set"),
      ["F2"] = Macro("WK Tank", "Tank: Defensive Stance and Tanking set"),
      ["Ctrl+3"] = "Retaliation",     -- Battle Stance only; 30 min cooldown, so behind Ctrl
      ["Shift+Z"] = BEST_FOOD,
      ["Ctrl+Q"] = BEST_BANDAGE,
      -- Bars without keys (shared slots in Layout.lua)
      ["Click 1"] = COAT,
      ["Bar 4 1"] = "Blacksmithing",
      ["Bar 4 2"] = First("Smelting", "Mining"),
      ["Bar 4 4"] = First("Find Minerals", "Find Treasure"),
      ["Bar 5 1"] = Best("strelixir"),
      ["Bar 5 3"] = false,              -- no mana
      ["Bar 5 4"] = Best("strscroll"),
    },
    -- Arms in Battle Stance: two-hander, no shield, so no interrupt on E.
    battle = {
      ["§"] = "Charge",
      ["1"] = "Overpower",
      ["2"] = "Rend",
      ["3"] = "Heroic Strike",
      ["4"] = "Slam",
      ["5"] = "Victory Rush",
      ["Q"] = "Demoralizing Shout",
      ["R"] = "Cleave",
      ["F"] = "Hamstring",
      ["T"] = PULL,
      ["G"] = "Mocking Blow",         -- taunt for when things go wrong in groups; 2 min cooldown, an exception
                                      -- to the Shift/Ctrl rule: G is easy to reach but seldom hit by mistake
    },
    defensive = "keys",
    -- Stance and gear switch with the equipment sets made in the game's
    -- Equipment Manager. In combat the set still swaps the weapons (tested
    -- 21 Nov 2026). Armour can't change in combat, so if the sets differ in
    -- armour, press the key again after the fight.
    macros = {
      ["WK Arms"] = [[
#showtooltip Battle Stance
/cast Battle Stance
/equipset Arms
]],
      -- Stance 2 is Defensive Stance.
      ["WK Execute"] = [[
#showtooltip
/cast [stance:2] Shield Wall; Execute
]],
      ["WK Coat"] = COAT_MACRO,
      ["WK Pull"] = PULL_MACRO,
      ["WK Tank"] = [[
#showtooltip Defensive Stance
/cast Defensive Stance
/equipset Tanking
]],
    },
  },

  ["Meagor"] = {
    keys = {
      ["§"] = "Stealth",
      ["1"] = "Garrote",              -- same key in stealth; from the front with his talent, solo
      ["2"] = "Sinister Strike",      -- the builder; Hemorrhage (talent, 30) replaces it
      ["3"] = "Eviscerate",
      ["4"] = "Slice and Dice",
      ["5"] = "Gouge",
      ["Q"] = "Ambush",               -- same key in stealth; out of stealth after Ghostly Strike (F)
      ["E"] = "Kick",
      ["R"] = BEST_BOMB,
      ["T"] = PULL,
      ["F"] = "Ghostly Strike",       -- Subtlety talent (25); on cooldown
      ["G"] = "Backstab",             -- seldom used: needs a dagger and you behind the target
      ["Shift+1"] = "Escape Artist",  -- gnome racial: breaks roots and snares, beside Sprint
      ["Shift+3"] = "Rupture",        -- bleed finisher, beside Eviscerate
      ["Shift+4"] = "Expose Armor",   -- level 14; finisher, beside Slice and Dice
      ["Shift+5"] = "Premeditation",  -- Subtlety talent; Shift keys stay the same in stealth
      ["Shift+E"] = "Shank",          -- level 24; energy and a combo point, on cooldown
      ["Shift+Q"] = BEST_POTION,
      ["Shift+R"] = "Eureka!",       -- gnome racial, 2 min burst cooldown
      ["Shift+Space"] = "Feint",      -- level 16; the most used mitigation goes on Shift+Space
      -- Weapon coatings, clicked out of combat. Click: main hand, Shift+click: off hand.
      ["Click 1"] = Macro("WK Stone", "Sharpening stone: click main hand, Shift+click off hand"),
      ["Click 2"] = Macro("WK Instant", "Instant Poison: click main hand, Shift+click off hand"),
      ["Click 3"] = Macro("WK Crippling", "Crippling Poison: click main hand, Shift+click off hand"),
      ["Shift+§"] = "Sprint",
      ["Z"] = Item(1178, "Explosive Rocket"),
      ["Shift+Z"] = BEST_FOOD,
      ["Ctrl+Q"] = BEST_BANDAGE,
      -- Bars without keys (shared slots in Layout.lua)
      ["Bar 4 1"] = "Engineering",
      ["Bar 4 2"] = First("Smelting", "Mining"),
      ["Bar 4 3"] = "Poisons",          -- the rogue's poison crafting window
      ["Bar 4 4"] = "Find Minerals",
      ["Bar 5 1"] = Best("agielixir"),
      ["Bar 5 3"] = false,              -- no mana
      ["Bar 5 4"] = Best("agiscroll"),
      ["Ctrl+1"] = "Pick Lock",
      ["Ctrl+3"] = "Evasion",         -- 5 min cooldown, so behind Ctrl
      ["Ctrl+4"] = "Vanish",          -- level 22; 5 min cooldown, so behind Ctrl
    },
    stealth = {
      ["§"] = "Stealth",
      ["1"] = "Garrote",              -- level 14; same key out of stealth
      ["2"] = "Sinister Strike",      -- same key out of stealth
      ["3"] = "Cheap Shot",           -- level 26
      ["4"] = "Pick Pocket",
      ["Q"] = "Ambush",               -- level 18; the opener, needs a dagger in the main hand
      ["E"] = "Kick",
      ["R"] = BEST_BOMB,
      ["F"] = "Sap",
      ["T"] = PULL,
      ["G"] = "Distract",             -- level 22
    },
    macros = {
      ["WK Pull"] = PULL_MACRO,
      -- {best:...} is the best such item in the bags at /kb apply; run it again after buying better ones.
      ["WK Stone"] = [[
#showtooltip
/use {best:stone}
/use [mod:shift] 17; 16
]],
      ["WK Instant"] = [[
#showtooltip
/use {best:instant}
/use [mod:shift] 17; 16
]],
      ["WK Crippling"] = [[
#showtooltip
/use {best:crippling}
/use [mod:shift] 17; 16
]],
    },
  },

  ["Thorim"] = {
    -- Enhancement shaman, damage first, with room to heal or tank now and then.
    -- Planned to 60 from Warcraft Tavern's WoW Forever shaman leveling guide.
    -- Heals on 4 and 5 with their Shift partners; each Call places its own set
    -- of four totems, chosen in the game: Elements for damage, Ancestors for
    -- healing, Spirits for tanking.
    keys = {
      ["§"] = "Ghost Wolf",            -- 20
      ["1"] = "Stormstrike",           -- 25, Enhancement talent; on cooldown
      ["2"] = "Lightning Bolt",        -- the pull, and at 5 stacks of Maelstrom Weapon
      ["3"] = "Flame Shock",
      ["4"] = "Healing Wave",
      ["5"] = "Lesser Healing Wave",   -- 20
      ["Q"] = First("Call of the Elements", "Searing Totem"), -- the damage totem set from 20
      ["E"] = "Earth Shock",           -- the interrupt
      ["R"] = "Fire Nova",
      ["F"] = "Frost Shock",           -- 20
      ["T"] = "Purge",                 -- removes a magic buff from the enemy
      ["G"] = "Searing Totem",         -- refresh the fire totem
      ["Shift+1"] = "Strength of Earth Totem",
      ["Shift+2"] = "Chain Lightning", -- 32
      ["Shift+3"] = "Stoneclaw Totem", -- draws mobs off you or a friend
      ["Shift+4"] = "Chain Heal",      -- 40
      ["Shift+5"] = "Cure Poison",     -- 16
      ["Shift+Q"] = BEST_POTION,
      ["Shift+E"] = "Lightning Shield",
      ["Shift+R"] = "Magma Totem",     -- 26
      ["Shift+§"] = "Totemic Recall",  -- 20; pick the totems up before moving on
      ["Z"] = First("Windfury Weapon", "Flametongue Weapon"), -- the damage imbue; Windfury at 30
      ["X"] = "Rockbiter Weapon",      -- the tank imbue
      ["Ctrl+1"] = "Rage of the Farseer", -- 40, Enhancement talent; 3 min cooldown
      ["Ctrl+2"] = Best("mana"),       -- mana potion; shares the cooldown with Shift+Q
      ["Ctrl+3"] = "Call of the Ancestors", -- 30; the healing totem set
      ["Ctrl+4"] = "Call of the Spirits",   -- 40; the tank totem set
      ["Ctrl+5"] = "Ancestral Spirit",
      ["Shift+Z"] = BEST_DRINK,
      ["Shift+X"] = BEST_FOOD,
      ["Ctrl+Q"] = BEST_BANDAGE,
      ["Shift+Space"] = "Stoneform",   -- dwarf racial, 2 min cooldown
      -- Bars without keys (shared slots in Layout.lua)
      ["Click 1"] = COAT,
      ["Click 2"] = "Earthbind Totem",
      ["Click 3"] = "Tremor Totem",    -- 18
      -- F1-F4 keep the game's targeting, for healing: yourself, party 1-3
      ["F1"] = Macro("WK Target Me", "Target yourself"),
      ["F2"] = Macro("WK Party 1", "Target party member 1"),
      ["F3"] = Macro("WK Party 2", "Target party member 2"),
      ["F4"] = Macro("WK Party 3", "Target party member 3"),
      ["Bar 4 1"] = "Leatherworking",
      ["Bar 4 2"] = "Skinning",
      ["Bar 4 4"] = "Find Treasure",
      ["Bar 5 1"] = Best("intelixir"),
      ["Bar 5 4"] = Best("intscroll"),
      ["Bar 5 7"] = "Cure Disease",    -- 22
      ["Bar 5 8"] = "Astral Recall",   -- 30; a second Hearthstone, 15 min cooldown
    },
    macros = {
      ["WK Coat"] = COAT_MACRO,
      ["WK Target Me"] = "/target player",
      ["WK Party 1"] = "/target party1",
      ["WK Party 2"] = "/target party2",
      ["WK Party 3"] = "/target party3",
    },
  },

  ["Leorn"] = {
    -- Arcane mage, planned to level 40 (20 Nov 2026). 1-4 are kept for arcane spells; free
    -- keys are kept for what comes later (see the keybinds overview).
    keys = {
      ["1"] = "Arcane Missiles",
      ["5"] = "Frostbolt",
      ["Q"] = "Fire Blast",
      ["R"] = "Arcane Explosion",      -- level 14
      ["Shift+R"] = "Flamestrike",     -- level 16; ground-targeted, beside Arcane Explosion
      ["F"] = "Polymorph",
      ["T"] = PULL,
      ["G"] = "Frost Nova",
      ["Shift+§"] = "Walk on Air",
      ["Shift+2"] = "Fireball",
      ["Shift+Q"] = BEST_POTION,
      ["X"] = "Dampen Magic",          -- level 12; group buff, Amplify Magic (18) goes on Z
      ["Ctrl+1"] = "Arcane Intellect",
      ["Ctrl+2"] = Best("mana"),        -- mana potion; shares the cooldown with Shift+Q
      ["F1"] = "Frost Armor",         -- Ice Armor (30) replaces it
      ["Ctrl+3"] = Macro("WK Conjure", "Conjure water, then food"),
      ["Shift+Z"] = BEST_DRINK,
      ["Shift+X"] = BEST_FOOD,
      ["Ctrl+Q"] = BEST_BANDAGE,
      -- Bars without keys (shared slots in Layout.lua)
      ["Click 1"] = OIL,
      ["Bar 4 1"] = "Tailoring",
      ["Bar 4 2"] = "Enchanting",
      ["Bar 4 3"] = "Disenchant",
      ["Bar 5 1"] = Best("intelixir"),
      ["Bar 5 4"] = Best("intscroll"),
      ["Ctrl+4"] = "Read Leyline",
      ["Ctrl+5"] = "Slow Fall",        -- level 12; mainly for the group, Walk on Air covers her
    },
    macros = {
      ["WK Oil"] = OIL_MACRO,
      ["WK Pull"] = PULL_MACRO,
      -- Press once for water, again for food; starts over after a minute.
      ["WK Conjure"] = [[
#showtooltip
/castsequence reset=60 Conjure Water, Conjure Food
]],
    },
  },

  -- Feral druid with Herbalism and Skinning; planned to level 40 on 23 Nov 2026
  -- (Warcraft Tavern's druid leveling guide). Abilities he hasn't learned yet are
  -- listed as "not learned" at /kb apply and placed once he has them.
  -- Forms on Ctrl+1-4 in the game's own form order. Travel and Aquatic Form use
  -- the main (caster) bar, so the gathering keys work in them.
  -- Theorin: human Retribution paladin with a two-handed weapon, planned from
  -- Warcraft Tavern's WoW Forever paladin leveling guide (abilities by level).
  ["Theorin"] = {
    keys = {
      ["§"] = Empty(),                -- Judgement moved to Q
      ["1"] = "Holy Strike",          -- 6; on cooldown with Judgement
      ["2"] = Empty(),                -- kept for Seal of Command (Ret talent, ~20), the main seal from then
      ["3"] = "Seal of the Crusader",
      ["4"] = "Holy Light",
      ["5"] = "Flash of Light",       -- 20
      ["Q"] = "Judgement",            -- 4; cast while running in, then on cooldown
      ["E"] = "Hammer of Justice",    -- 8; stun, also stops a cast (E interrupts on everyone)
      ["R"] = "Consecration",         -- 20; multi-target
      ["T"] = "Exorcism",             -- 20; ranged pull on undead and demons
      ["G"] = Empty(),                -- Blessing of Protection moved to Ctrl+3 (long cooldown)
      ["Shift+1"] = "Will to Survive", -- human racial: breaks stuns, like Escape Artist on Meagor
      ["Shift+2"] = "Seal of Righteousness", -- the seal until Seal of Command
      ["Shift+3"] = "Seal of Fury",   -- 10; the tank seal, its Judgement taunts
      ["Shift+4"] = "Hammer of Wrath", -- 44; execute, as Execute on Galdorin's Shift+4
      ["Shift+5"] = "Seal of Wisdom", -- 38; mana back from Judgement
      ["Shift+Q"] = BEST_POTION,
      ["Shift+E"] = "Divine Intervention", -- 30; save a party member
      ["Shift+R"] = "Perception",     -- human racial
      ["Shift+F"] = "Purify",         -- 8; Cleanse (42) replaces it
      ["Shift+§"] = "Blessing of Freedom", -- 18; breaks roots and snares
      ["Z"] = "Blessing of Might",    -- 4; the Retribution blessing
      ["X"] = "Blessing of Wisdom",   -- 14
      ["F1"] = "Devotion Aura",
      ["F2"] = "Retribution Aura", -- 16
      ["F3"] = "Concentration Aura", -- 22
      ["F4"] = "Righteous Fury",  -- threat, for tanking with a shield
      ["Ctrl+5"] = "Redemption",      -- 12 (class quest)
      ["Ctrl+1"] = "Lay on Hands",    -- 10; 1 h cooldown, so behind Ctrl
      ["Ctrl+3"] = "Blessing of Protection", -- 10; 5 min cooldown, so behind Ctrl
      ["Ctrl+2"] = Best("mana"),        -- mana potion; shares the cooldown with Shift+Q
      ["Shift+Z"] = BEST_DRINK,
      ["Shift+X"] = BEST_FOOD,
      ["Ctrl+Q"] = BEST_BANDAGE,
      ["Shift+Space"] = "Divine Protection", -- 6; the most used mitigation; Divine Shield (32) replaces it
      -- Bars without keys (shared slots in Layout.lua)
      ["Click 1"] = COAT,
      ["Click 2"] = "Blessing of Kings", -- 20
      ["Click 3"] = "Turn Undead",    -- clicked in a pinch; gets a key if used more
      ["Bar 5 7"] = "Seal of Light",  -- 30; clicked in a pinch
      ["Bar 5 8"] = "Blessing of Sacrifice", -- 46; clicked in a pinch
      ["Bar 4 1"] = "Blacksmithing",
      ["Bar 4 2"] = First("Smelting", "Mining"),
      ["Bar 4 4"] = "Find Minerals",
      ["Bar 5 1"] = Best("strelixir"),
      ["Bar 5 4"] = Best("strscroll"),
    },
    macros = {
      ["WK Coat"] = COAT_MACRO,
    },
  },
  ["Drealltar"] = {
    keys = {
      ["§"] = "Shadowmeld",           -- night elf racial: hide, drop threat
      ["1"] = "Wrath",
      ["2"] = "Moonfire",
      ["3"] = "Healing Touch",
      ["4"] = "Rejuvenation",
      ["5"] = "Regrowth",             -- 12
      ["E"] = "Entangling Roots",     -- 8
      ["Ctrl+1"] = "Innervate",       -- 40; 6 min cooldown, so behind Ctrl
      ["F"] = "Hibernate",            -- 18
      ["T"] = "Faerie Fire",          -- 18; pulls from range in every form
      ["G"] = "Nature's Grasp",       -- 10
      ["Shift+2"] = "Remove Curse",   -- 24
      ["Shift+Q"] = BEST_POTION,
      ["Shift+E"] = "Rebirth",        -- 20
      ["Shift+R"] = "Elune's Light",  -- night elf racial: burst
      ["Shift+F"] = "Cure Poison",    -- 14 (quest)
      ["Shift+§"] = "Dash",           -- 26, Cat Form
      ["Z"] = "Mark of the Wild",
      ["X"] = "Thorns",
      ["F1"] = "Bear Form",       -- 10 (quest)
      ["F2"] = "Aquatic Form",    -- 16 (quest)
      ["F3"] = "Cat Form",        -- 20 (quest)
      ["F4"] = "Travel Form",     -- 30; gathers herbs without leaving form
      ["Ctrl+5"] = "Revive",          -- 12
      ["Ctrl+2"] = Best("mana"),        -- mana potion; shares the cooldown with Shift+Q
      ["Ctrl+3"] = "Frenzied Regeneration", -- 36; bear only; 3 min cooldown, so behind Ctrl
      ["Shift+Z"] = BEST_DRINK,
      ["Shift+X"] = BEST_FOOD,
      ["Ctrl+Q"] = BEST_BANDAGE,
      -- Bars without keys (shared slots in Layout.lua)
      ["Bar 4 1"] = "Alchemy",
      ["Bar 4 2"] = "Herbalism",
      ["Bar 4 4"] = "Find Herbs",
      ["Bar 5 1"] = Best("agielixir"),
      ["Bar 5 4"] = Best("agiscroll"),
      ["Shift+Space"] = "Barkskin",   -- 44; the most used mitigation, same key in every form
    },
    bear = {
      ["§"] = "Feral Charge",         -- talent, 20
      ["1"] = "Maul",
      ["2"] = "Lacerate",             -- talent, 25
      ["3"] = "Primal Bite",          -- talent, 40
      ["4"] = "Enrage",               -- 12
      ["Q"] = "Demoralizing Roar",
      ["E"] = "Bash",                 -- 14
      ["R"] = "Swipe",                -- 16
      ["F"] = "Growl",
      ["T"] = "Faerie Fire",
      -- Frenzied Regeneration (36) is on Ctrl+3: long cooldown
    },
    cat = {
      ["§"] = "Prowl",
      ["1"] = "Claw",
      ["2"] = "Shred",
      ["3"] = "Ferocious Bite",       -- 24 or 32, sources differ
      ["4"] = "Rip",
      ["5"] = "Rake",                 -- 24
      ["Q"] = "Cower",                -- 28
      ["R"] = "Shifting Power",       -- talent, 40
      ["T"] = "Faerie Fire",
    },
    prowl = {
      ["§"] = "Prowl",
      ["1"] = "Ravage",               -- 32
      ["2"] = "Shred",
      ["3"] = "Pounce",               -- 36
      ["5"] = "Rake",
    },
  },
}
