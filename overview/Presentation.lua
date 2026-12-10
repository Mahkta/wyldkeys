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


-- Details that only the keybinds overview needs. The abilities themselves come
-- from WyldKeys/Config.lua, so the overview always shows what /kb apply sets.
-- Nothing here changes the addon.
--
-- Views are named by character in lower case ("meagor"), and a stance or stealth
-- bar of its own adds its section name ("meagor-stealth"). Keys are written as in
-- Config.lua ("§", "1", "G", "Shift+E", "Ctrl+3").

return {

  -- Shorter labels for the key caps, by ability name. Optional; without one the
  -- full name is shown. A soft hyphen (U+00AD) marks where a long word may break.
  short = {
    ["Seal of Righteousness"] = "Righteous\194\173ness",
    ["Seal of the Crusader"] = "Crusader",
    ["Seal of Fury"] = "Fury",
    ["Seal of Wisdom"] = "Seal of Wisdom",
    ["Hammer of Justice"] = "HoJ",
    ["Hammer of Wrath"] = "Hammer of Wrath",
    ["Blessing of Protection"] = "BoP",
    ["Blessing of Freedom"] = "Freedom",
    ["Blessing of Might"] = "Might",
    ["Blessing of Wisdom"] = "Wisdom",
    ["Blessing of Kings"] = "Kings",
    ["Devotion Aura"] = "Devotion",
    ["Retribution Aura"] = "Ret. Aura",
    ["Concentration Aura"] = "Concen\194\173tration",
    ["Righteous Fury"] = "Righteous Fury",
    ["Divine Protection"] = "Divine Prot.",
    ["Divine Intervention"] = "Divine Interv.",
    ["Will to Survive"] = "Will to Survive",
    ["Consecration"] = "Conse\194\173cration",
    ["Sunder Armor"] = "Sunder",
    ["Demoralizing Shout"] = "Demo Shout",
    ["Defensive Stance"] = "Def. Stance",
    ["Bloodrage"] = "Blood\194\173rage",
    ["Sinister Strike"] = "Sin. Strike",
    ["Backstab"] = "Back\194\173stab",
    ["Ambush / Sinister Strike"] = "Ambush / Sin. Strike",
    ["Garrote / Backstab"] = "Garrote / Back\194\173stab",
    ["Eviscerate"] = "Evis\194\173cerate",
    ["Slice and Dice"] = "Slice & Dice",
    ["Lightning Bolt"] = "L. Bolt",
    ["Healing Wave"] = "Heal Wave",
    ["Strength of Earth Totem"] = "SoE Totem",
    ["Stoneclaw Totem"] = "Stone\194\173claw",
    ["Lightning Shield"] = "L. Shield",
    ["Stoneskin Totem"] = "Stone\194\173skin",
    ["Earthbind Totem"] = "Earth\194\173bind",
    ["Rockbiter Weapon"] = "Rock\194\173biter",
    ["Flametongue Weapon"] = "Flame\194\173tongue",
    ["Ancestral Spirit"] = "Ances\194\173tral",
    ["Lesser Healing Wave"] = "Lesser Heal",
    ["Call of the Elements or Searing Totem"] = "Elements",
    ["Call of the Elements"] = "Elements",
    ["Call of the Ancestors"] = "Ances\194\173tors",
    ["Call of the Spirits"] = "Spirits",
    ["Searing Totem"] = "Searing",
    ["Magma Totem"] = "Magma",
    ["Tremor Totem"] = "Tremor",
    ["Totemic Recall"] = "Recall",
    ["Windfury Weapon or Flametongue Weapon"] = "Wind\194\173fury",
    ["Rage of the Farseer"] = "Farseer",
    ["Stormstrike"] = "Storm\194\173strike",
    ["Chain Lightning"] = "Chain Light\194\173ning",
    ["Engineering bomb (best in bags)"] = "Bomb",
    ["Healing potion (best in bags)"] = "Potion",
    ["Explosive Rocket"] = "Rocket",
    ["Arms: Battle Stance and Arms set"] = "Arms",
    ["Ranged pull: fires the ranged weapon equipped"] = "Pull",
    ["Execute, or Shield Wall in Defensive Stance"] = "Execute / Wall",
    ["Tank: Defensive Stance and Tanking set"] = "Tank",
    ["Victory Rush"] = "Victory Rush",
    ["Retaliation"] = "Retal\194\173iation",
    ["Intimidating Shout"] = "Intim. Shout",
    ["Reply to whisper"] = "Reply",
    ["Arcane Missiles"] = "Arc. Missiles",
    ["Arcane Explosion"] = "Arc. Explosion",
    ["Challenging Shout"] = "Chall. Shout",
    ["Mark of the Wild"] = "Mark of the Wild",
    ["Entangling Roots"] = "Entangling Roots",
    ["Frenzied Regeneration"] = "Frenzied Regen.",
    ["Demoralizing Roar"] = "Demo. Roar",
    ["Arcane Intellect"] = "Arc. Intellect",
    ["Polymorph"] = "Poly\194\173morph",
    ["Conjure water, then food"] = "Conjure",
    ["Walk on Air"] = "Walk on Air",
    ["Read Leyline"] = "Leyline",
    ["Dampen Magic"] = "Dampen",
    ["Drink (best in bags)"] = "Drink",
    ["Food (best in bags)"] = "Food",
    ["Bandage (best in bags)"] = "Bandage",
    ["Sheathe weapon"] = "Sheathe",
    ["Sit / swim down"] = "Sit / swim",
  },

  -- What a free key is meant for later, per view. "Name (level N)" shows "Name"
  -- on the key; write { "long text", "Key text" } to choose the key text.
  later = {
    theorin = {
      ["F"] = { "Repentance (Retribution talent, when taken)", "Repentance" },
      ["2"] = { "Seal of Command (Retribution talent, about level 20), the main seal", "Command" },
    },
    galdorin = {
      ["F3"] = { "Berserker Stance (level 30)", "Berserker" },
    },
    ["galdorin-battle"] = {
      ["E"] = { "Pummel (level 38, Berserker Stance); Shield Bash needs a shield", "Pummel" },
    },
    meagor = {
      ["Shift+2"] = { "Death Mark (talent, about level 40)", "Death Mark" },
      ["Shift+F"] = { "Kidney Shot (level 30)", "Kidney Shot" },
      ["Ctrl+2"] = "Blind (level 34)",
      ["Ctrl+5"] = { "Preparation (talent, level 30): resets your cooldowns, Shank included", "Preparation" },
    },
    ["meagor-stealth"] = {
    },
    leorn = {
      ["F2"] = { "Mage Armor (level 34)", "Mage Armor" },
      ["§"] = "Blink (level 20)",
      ["2"] = { "Arcane Blast (Arcane talent, level 20)", "Arc. Blast" },
      ["3"] = { "Arcane Wrath (Arcane talent, level 25)", "Arc. Wrath" },
      ["4"] = { "an arcane spell with a short cooldown (none planned yet)", "Arcane" },
      ["E"] = { "Counterspell (level 24)", "Counter\194\173spell" },
      ["Shift+1"] = "Blizzard (level 20)",
      ["Shift+3"] = { "Cone of Cold (level 26)", "Cone of Cold" },
      ["Shift+4"] = { "Remove Lesser Curse (level 18)", "Decurse" },
      ["Shift+5"] = { "Arcane Power (Arcane talent, level 40)", "Arc. Power" },
      ["Shift+Space"] = { "Mana Shield (level 20), the most-used mitigation", "Mana Shield" },
      ["Z"] = { "Amplify Magic (level 18), group buff", "Amplify" },
      ["Shift+E"] = { "Presence of Mind (Arcane talent, level 30)", "PoM" },
      ["Shift+F"] = { "Evocation (level 20)", "Evo\194\173cation" },
    },
  },

  -- Colour category for a key, per view, where the usual one for that key
  -- doesn't fit (for example stances on Ctrl keys).
  categories = {
    meagor = { ["Ctrl+2"] = "util", ["Ctrl+3"] = "def", ["Ctrl+4"] = "def", ["Ctrl+5"] = "big", F = "core", Q = "core", G = "core" },
    ["meagor-stealth"] = { Q = "open" },
    galdorin = { ["Ctrl+3"] = "def" },
    ["galdorin-battle"] = { G = "util" },
    leorn = { ["Ctrl+2"] = "def", ["Shift+R"] = "aoe" },
    theorin = { ["Ctrl+2"] = "def", ["Ctrl+1"] = "def", ["Ctrl+3"] = "def" },
    drealltar = { ["Ctrl+2"] = "def", ["Ctrl+1"] = "big", ["Ctrl+3"] = "def" },
    thorim = { F1 = "rare", F2 = "rare", F3 = "rare", F4 = "rare", ["Ctrl+2"] = "def", ["Ctrl+1"] = "big", ["Ctrl+3"] = "alt", ["Ctrl+4"] = "alt", ["Shift+5"] = "util", ["Shift+3"] = "def", G = "core", ["Shift+E"] = "rare", T = "util", ["Shift+R"] = "aoe", ["Shift+2"] = "aoe" },
  },

  -- An extra line in the key's details, per view.
  hints = {
    thorim = {
      ["Ctrl+2"] = "Mana potion, the best in the bags at /kb apply. Shares its cooldown with the healing potion on Shift + Q.",
      ["Q"] = "Call of the Elements (20) places your damage set of four totems at once; you choose the set in the game. Until 20, Searing Totem.",
      ["T"] = "Purge: removes a magic buff from the enemy, such as a shield or a heal over time.",
      ["G"] = "Searing Totem: puts the fire totem back when it runs out or the fight moves. Fire Nova (R) explodes from it.",
      ["1"] = "Stormstrike (Enhancement talent, 25): on cooldown, every 8 seconds.",
      ["2"] = "Lightning Bolt: the pull, and in the fight at 5 stacks of Maelstrom Weapon, when it is instant. The only Lightning Bolt key.",
      ["E"] = "Earth Shock: interrupts a cast, and holds threat when tanking. E interrupts on every character.",
      ["F"] = "Frost Shock (20): slows a target that runs or that you kite.",
      ["4"] = "Healing Wave: the normal heal. Heals sit on 4 and 5 like Theorin's.",
      ["5"] = "Lesser Healing Wave (20): the fast heal, for emergencies.",
      ["Shift+4"] = "Chain Heal (40): heals three grouped players.",
      ["Shift+5"] = "Cure Poison (16). Cure Disease (22) is a click button on Action Bar 5.",
      ["Shift+3"] = "Stoneclaw Totem: draws nearby mobs off you or a friend, for a moment.",
      ["Shift+§"] = "Totemic Recall (20): picks your totems up and gives some mana back, before you move on. Ghost Wolf is on §.",
      ["Z"] = "The damage imbue: Flametongue Weapon, Windfury Weapon from 30.",
      ["X"] = "Rockbiter Weapon: the tank imbue.",
      ["Ctrl+1"] = "Rage of the Farseer (Enhancement talent, 40): faster attacks for a while. 3-minute cooldown, so behind Ctrl.",
      ["Ctrl+3"] = "Call of the Ancestors (30): your second totem set, for healing.",
      ["Ctrl+4"] = "Call of the Spirits (40): your third totem set, for tanking.",
      ["Shift+Space"] = "Stoneform: dwarf racial, removes poison and bleeds and adds armor. 2-minute cooldown.",
    },
    theorin = {
      ["Ctrl+2"] = "Mana potion, the best in the bags at /kb apply. Shares its cooldown with the healing potion on Shift + Q.",
      ["Q"] = "Judgement: cast while running in, then on cooldown with Holy Strike. Does not use up the seal.",
      ["Shift+2"] = "Seal of Righteousness, the seal until Seal of Command (about level 20) arrives on 2.",
      ["E"] = "Hammer of Justice stuns, which also stops a cast: E interrupts on every character.",
      ["T"] = "Exorcism (20): the ranged pull, on undead and demons only.",
      ["Ctrl+1"] = "Lay on Hands: a full heal that uses all your mana. One-hour cooldown, so it sits behind Ctrl where it is not pressed by mistake.",
      ["Ctrl+3"] = "Blessing of Protection: 5-minute cooldown, behind Ctrl like Lay on Hands.",
      ["Shift+1"] = "Will to Survive: breaks stuns. Human racial, on the same key as Meagor's Escape Artist.",
      ["Shift+3"] = "Seal of Fury: the tank seal. Its Judgement taunts, handy to pull a mob off a friend.",
      ["Shift+4"] = "Hammer of Wrath (44): execute on low-health targets, the same key as Execute on Galdorin.",
      ["Shift+F"] = "Cleanse (42) replaces Purify.",
      ["Shift+Space"] = "Divine Shield (32) replaces Divine Protection; they share a cooldown.",
      ["F4"] = "Righteous Fury: more threat, for tanking with a shield. Not needed as Retribution.",
    },
    drealltar = {
      ["Ctrl+2"] = "Mana potion, the best in the bags at /kb apply. Shares its cooldown with the healing potion on Shift + Q.",
      ["§"] = "Shadowmeld: hide while standing still, also to drop threat. Night elf racial.",
      ["T"] = "Faerie Fire pulls from range without leaving a form; the same key in every form.",
      ["Shift+R"] = "Elune's Light: +10% crit for 15 seconds. Night elf racial, like Meagor's Eureka! on the same key.",
      ["Shift+F"] = "Abolish Poison (26) replaces Cure Poison.",
      ["F1"] = "Dire Bear Form (40) replaces Bear Form.",
      ["F4"] = "Travel Form gathers herbs without leaving the form.",
    },
    ["drealltar-cat"] = {
      ["3"] = "Damage finisher, like Eviscerate on Meagor's 3. Sources disagree on 24 or 32.",
      ["4"] = "Bleed finisher at 4-5 combo points.",
    },
    ["drealltar-prowl"] = {
      ["1"] = "Opener; until Ravage, open with Shred on 2.",
      ["3"] = "Stun opener, like Cheap Shot on Meagor's stealth 3.",
    },
    ["drealltar-bear"] = {
      ["§"] = "Like Galdorin's Charge on §. Talent.",
      ["F"] = "Taunt, like Galdorin's Taunt on F.",
      ["E"] = "Stun and interrupt on the interrupt key.",
    },
    galdorin = { ["Shift+4"] = "Execute in Battle and Berserker Stance; Shield Wall (level 28) in Defensive Stance." },
    meagor = {
      ["1"] = "Garrote: the same key in stealth. Solo it works from the front thanks to his talent; out of stealth it needs Ghostly Strike first.",
      ["Q"] = "Ambush: the same key in stealth. Out of stealth it needs Ghostly Strike (F) first, a dagger and you behind the target.",
      ["2"] = "Sinister Strike, the builder. Hemorrhage (talent, level 30) replaces it.",
      ["G"] = "Backstab: seldom used, needs a dagger and you behind the target.",
      ["F"] = "Ghostly Strike: then Q for Ambush or 1 for Garrote within 7 sec, without Stealth.",
      ["Shift+E"] = "Shank gives energy and an extra combo point; use it on cooldown.",
      ["Shift+5"] = "Premeditation: two combo points on the target, in or out of stealth. Spend them within 10 seconds.",
      ["Shift+1"] = "Escape Artist: gnome racial, frees you from roots and snares. Next to Sprint on Shift + §.",
      ["Shift+Space"] = "Shift + Space is for the mitigation you use most, quick to reach.",
    },
    ["meagor-stealth"] = {
      ["Q"] = "Ambush: the opener of this build, the same key out of stealth. Needs a dagger in the main hand.",
      ["1"] = "Garrote, the same key out of stealth.",
    },
    leorn = {
      ["Shift+2"] = "Frostfire Bolt (level 40) can take this key if it beats Fireball.",
      ["Shift+§"] = "Skyborne racial: free, steerable slow fall.",
      ["Ctrl+4"] = "Skyborne racial: +50% health and mana regeneration for 15 sec, between fights.",
      ["F1"] = "Ice Armor (30) replaces Frost Armor. Only one armor is active at a time, like a stance.",
      ["Shift+R"] = "Flamestrike: place it with the mouse, then click. Pairs with Arcane Explosion on R for groups of mobs.",
      ["Ctrl+2"] = "Mana potion, the best in the bags at /kb apply. Shares its cooldown with the healing potion on Shift + Q.",
      ["Ctrl+3"] = "Press once for water, again for food.",
    },
  },

  -- A note under each view.
  notes = {
    theorin = "Retribution paladin with a two-handed weapon, planned to level 60 from Warcraft Tavern's WoW Forever paladin leveling guide. Dashed keys are abilities not reached yet; /kb apply places them once learned. The loop: seal before the pull, Judgement while running in, Holy Strike, both on cooldown, refresh the seal. Seals: Righteousness on Shift + 2 (Seal of Command on 2 from about 20), Crusader on 3, Fury on Shift + 3, heals on 4 and 5, auras on F1–F3 and Righteous Fury on F4, blessings on Z and X; Clicked in a pinch, without keys: Blessing of Kings (20) and Turn Undead on Action Bar 3, Seal of Light (30) and Blessing of Sacrifice (46) on Action Bar 5; they get keys if used more. Note: his talent points are Deflection 3 (Retribution) and Redoubt 2 (Protection, works only with a shield).",
    drealltar = "Feral druid focused on gathering (Herbalism, with Alchemy), planned to level 40 from Warcraft Tavern's druid leveling guide. Dashed keys are abilities not reached yet; /kb apply places them once learned. Forms sit on F1–F4 in the game's own form order. Travel Form (30) and Aquatic Form (16) keep this caster bar, so roots, Shadowmeld and heals work while gathering; Dash (Shift + §) and Prowl get you to nodes past mobs. Buffs on Z and X; drink and food on Shift + Z and Shift + X.",
    ["drealltar-cat"] = "Cat Form (20): build with Claw, or Shred from behind; Rake and Rip bleed, Ferocious Bite finishes. Prowl on § switches to the prowl bar.",
    ["drealltar-prowl"] = "While prowling, this bar replaces the cat bar. Shift and Ctrl keys stay as on the normal bar.",
    ["drealltar-bear"] = "Bear Form (10), laid out like Galdorin's tanking keys: Demoralizing Roar on Q, Bash on the interrupt key E, Swipe on R, Growl on F.",
    galdorin = "Tank layout, used in Defensive Stance. F1 (Arms) and F2 (Tank) switch stance and equipment set, and F3 is kept for Berserker Stance; see the Battle Stance view for the arms bar. Retaliation (Battle Stance only) sits behind Ctrl on Ctrl + 3 for its long cooldown. Mocking Blow, a taunt for when things go wrong in a group, is on G in Battle Stance: an exception to the cooldown rule, since G is easy to reach but seldom hit by mistake.",
    ["galdorin-battle"] = "Arms in Battle Stance with the two-hander. Only the main bar keys § 1–5 Q E R F T G change with the stance; Shift, Z, X and Ctrl keys stay as on the tank layout.",
    meagor = "Planned for the Subtlety Ambush build (Warcraft Tavern's rogue leveling guide): open with Ambush from stealth, build with Hemorrhage from 30, Ghostly Strike (F) lets the next Ambush or Garrote skip Stealth,: Ambush on Q and Garrote on 1, the same keys in and out of stealth; Sinister Strike on 2, Backstab on G. Dashed keys are kept free for what comes later. Finishers sit on 3 and 4 with their Shift partners (Rupture, Expose Armor); Kidney Shot, a stun finisher, goes on Shift + F at 30. Death Mark, the last Subtlety talent (about level 40), goes on Shift + 2 for burst in combat with Slice and Dice; Preparation, used before a fight, goes on Ctrl + 5. Long cooldowns sit behind Ctrl: Evasion on Ctrl + 3, Vanish on Ctrl + 4. Racials: Escape Artist on Shift + 1, Eureka! on Shift + R. Stealth switches to the stealth bar automatically; see the stealth view.",
    ["meagor-stealth"] = "In stealth, the stealth bar replaces the main bar keys § 1–5 Q E R F T G. Shift and Ctrl keys stay as on the normal bar.",
    leorn = "Arcane mage, planned to level 40, with 1–4 kept for arcane spells. Dashed keys are kept free for what comes later. Drink and food on Shift + Z and Shift + X and bandages on Ctrl + Q are the best in the bags at /kb apply; run it again after conjuring a better rank. Amplify and Dampen Magic (group buffs, used situationally) sit on Z and X; Arcane Intellect on Ctrl + 1; the armors on F1 and F2 (Mage Armor, 34), one at a time like stances. Area spells on R (Arcane Explosion) and Shift + R (Flamestrike); teleports and portals stay in the spellbook.",
    thorim = "Enhancement shaman, damage first, with room to heal or tank now and then; planned to level 60 from Warcraft Tavern's WoW Forever shaman leveling guide. Dashed keys are abilities not reached yet; /kb apply places them once learned. Damage: Stormstrike on 1, Lightning Bolt on 2 (also the pull), Purge on T, Flame Shock on 3, Earth Shock on E, Frost Shock on F, Fire Nova on R and Magma Totem on Shift + R. Heals on 4 and 5 with Chain Heal and Cure Poison on Shift + 4 and Shift + 5; F1–F4 target yourself and the party. Totems: the three Calls each place a set of four totems you choose in the game (Elements on Q for damage, Ancestors on Ctrl + 3 for healing, Spirits on Ctrl + 4 for tanking), Searing Totem on G refreshes the fire totem, Totemic Recall on Shift + §. Imbues on Z (damage) and X (Rockbiter, for tanking). Clicked, without keys: Earthbind and Tremor Totem on Action Bar 3, Cure Disease and Astral Recall on Action Bar 5; the rest of the totems stay in the spellbook. At 40, dual specialization could add a Restoration spec; the keys can then follow the spec.",
  },

  -- View titles for stance and stealth bars.
  barTitles = { stealth = "in stealth", battle = "in Battle Stance", defensive = "in Defensive Stance",
                cat = "in Cat Form", prowl = "in Cat Form, prowling", bear = "in Bear Form" },

  -- Each character's level, and the level (or a note) at which an ability in
  -- Config.lua arrives. Keys for abilities above the level are drawn dashed.
  level = { drealltar = 14, theorin = 14, thorim = 14 },
  learnedAt = {
    thorim = {
      ["Cure Poison"] = 16, ["Tremor Totem"] = 18, ["Ghost Wolf"] = 20, ["Lesser Healing Wave"] = 20,
      ["Frost Shock"] = 20, ["Totemic Recall"] = 20, ["Cure Disease"] = 22, Stormstrike = 25,
      ["Magma Totem"] = 26, ["Call of the Ancestors"] = 30, ["Astral Recall"] = 30,
      ["Chain Lightning"] = 32, ["Chain Heal"] = 40, ["Call of the Spirits"] = 40, ["Rage of the Farseer"] = 40,
    },
    theorin = {
      ["Redemption"] = 12, ["Blessing of Wisdom"] = 14, ["Retribution Aura"] = 16,
      ["Blessing of Freedom"] = 18, ["Blessing of Kings"] = 20, Consecration = 20, Exorcism = 20,
      ["Flash of Light"] = 20, ["Concentration Aura"] = 22, ["Divine Intervention"] = 30,
      ["Seal of Wisdom"] = 38, ["Hammer of Wrath"] = 44,
    },
    drealltar = {
      ["Entangling Roots"] = 8, ["Nature's Grasp"] = 10, Regrowth = 12, Revive = 12,
      ["Cure Poison"] = 14, ["Faerie Fire"] = 18, Hibernate = 18, Rebirth = 20,
      ["Remove Curse"] = 24, Dash = 26, Innervate = 40, Barkskin = 44,
      ["Bear Form"] = 10, ["Aquatic Form"] = 16, ["Cat Form"] = 20, ["Travel Form"] = 30,
      Maul = 10, ["Demoralizing Roar"] = 10, Growl = 10, Enrage = 12, Bash = 14, Swipe = 16,
      ["Feral Charge"] = 20, Lacerate = 25, ["Primal Bite"] = 40, ["Frenzied Regeneration"] = 36,
      Prowl = 20, Claw = 20, Shred = 20, Rip = 20, Rake = 24, ["Ferocious Bite"] = 24,
      Cower = 28, ["Shifting Power"] = 40, Ravage = 32, Pounce = 36,
    },
  },

  -- Placed by hand on every character with a section (shown, not set by the addon).
  -- Empty now: food, drink and bandages are set by the addon from Config.lua.
  manual = {},

  -- The buttons without keys, the same on every character. Action Bar 3 buttons 10-12 (Click 1-3), Action Bar 4 and
  -- Action Bar 5. Each slot: { what it is for, kind }. Kinds: prof, buff, coat,
  -- travel, tool, extra, fkey, free. A free slot a character fills shows as extra. Free slots are never touched by /kb apply.
  utility = {
    slots = {
      bar3 = {
        [10] = { "Weapon coating: stone, weightstone or oil for the weapon held (Shift+click: off hand)", "coat" },
        [11] = { "Class extra (rogue: poison 1), else free", "extra" },
        [12] = { "Class extra (rogue: poison 2), else free", "extra" },
      },
      bar4 = {
        { "Crafting profession", "prof" },
        { "Second profession (craft, or the gathering window)", "prof" },
        { "Profession action (Disenchant, Poisons)", "prof" },
        { "Tracking (Find Minerals, Find Herbs, Find Treasure)", "prof" },
        { "Cooking", "prof" },
        { "First Aid", "prof" },
        { "Fishing", "prof" },
        { "/reload", "tool" }, { "/kb preview", "tool" }, { "/kb apply", "tool" },
        { "Hearthstone", "travel" },
        { "Mount (when you have one)", "travel" },
      },
      bar5 = {
        { "Battle elixir (best in bags for the class)", "buff" },
        { "Guardian elixir (Defense, Fortitude)", "buff" },
        { "Mana potion (best in bags)", "buff" },
        { "Scroll for the main stat", "buff" },
        { "Buff food (Well Fed)", "buff" },
        { "Anti-Venom (First Aid)", "buff" },
        { "Free", "free" }, { "Free", "free" },
        { "F1: stance, form, aura or armor", "fkey" }, { "F2: stance, form, aura or armor", "fkey" },
        { "F3: stance, form, aura or armor", "fkey" }, { "F4: stance, form, aura or armor", "fkey" },
      },
    },
    -- What each character gets is read from Config.lua by build.lua.
  },
}
