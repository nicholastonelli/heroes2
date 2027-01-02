# db/seeds/character_classes/book_of_vile_darkness.rb
book_of_vile_darkness_classes = [
  {
    name: "Cancer Mage",
    key: "cancer_mage",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 6,
    class_skills: %w[
      bluff concentration craft disguise hide intimidate
      knowledge_nature listen move_silently profession sense_motive spot
    ],
    prerequisites: "Any evil alignment, Hide 5 ranks, Move Silently 5 ranks, Great Fortitude, Toughness, ability to cast Contagion (or must have contracted a supernatural disease)",
    description: "Plague-cultist (5/10 arcane or divine spellcasting) who becomes immune to the debilitating penalties of diseases while retaining their bizarre symptoms, nurtures a sentient Cancerous Companion tumor, and spreads contagion on melee hits.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Disease Host (suffer no negative effects from diseases) & Contagion (1/day)", "name" => "Disease Host & Contagion" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Tainted Strike (inflict disease on melee hit)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Cancerous Companion (sentient tumor familiar/spellcaster)", "name" => "Cancerous Companion" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Poison Immunity & Virulent Aura (10-ft. disease aura)", "name" => "Poison Immunity & Virulent Aura" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Insect Plague (1/day)", "name" => "Insect Plague" },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Children of the Night (summon swarms) & Plague Master", "name" => "Plague Master" }
    ]
  },
  {
    name: "Demonologist",
    key: "demonologist",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft diplomacy gather_information intimidate
      knowledge_arcana knowledge_planes profession sense_motive speak_language spellcraft
    ],
    prerequisites: "Chaotic Evil, Knowledge (the planes) 8 ranks, Spellcraft 8 ranks, Evil Brand, Spell Focus (conjuration), Speak Abyssal, ability to cast Summon Monster III",
    description: "Abyssal summoner with accelerated 1st- to 4th-level demonic spellcasting (Cha-based) who calls powerful tanar'ri demons, binds a quasit familiar, and unleashes Summoning Mastery.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Accelerated Demonic Casting (1st–4th level), Quasit Familiar, & Summoning Mastery (+1 CL)", "name" => "Demonic Casting & Quasit Familiar" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Charisma Boost (+1/+2/+3 inherent Cha)", "name" => "Charisma Boost +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Summon Demon (1/day — Dretch/Quasit/Babau/Vrock/Hezrou/Glabrezu/Marilith)", "name" => "Summon Demon (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Augment Summoning (Bonus Feat) & Charisma Boost +2", "name" => "Augment Summoning & Cha +2" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Demon (2/day)", "name" => "Summon Demon (2/day)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Charisma Boost +3", "name" => "Charisma Boost +3" },
      { "level" => 10, "stat" => "specAbil", "value" => "Balor Summoning (Summon Demon 3/day — call a Balor)", "name" => "Balor Summoning" }
    ]
  },
  {
    name: "Diabolist",
    key: "diabolist",
    category: "Prestige",
    hit_die: 4,
    bab_progression: "half",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft diplomacy forgery gather_information intimidate
      knowledge_arcana knowledge_planes profession sense_motive speak_language spellcraft
    ],
    prerequisites: "Lawful Evil, Knowledge (the planes) 8 ranks, Spellcraft 8 ranks, Evil Brand, Spell Focus (enchantment or evocation), Speak Infernal, ability to cast 3rd-level arcane or divine spells",
    description: "Infernal pact-mage (8/10 arcane or divine spellcasting) who channels hellfire damage through spells, binds an imp familiar, and summons baatezu devils from the Nine Hells.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Diabolism (+1d6/+2d6/+3d6 vile/hellfire damage on spells) & Imp Familiar", "name" => "Diabolism (+1d6) & Imp Familiar" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Infernal Lore (+2 Bluff/Diplomacy/Knowledge [planes] with devils)", "name" => "Infernal Lore" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Summon Devil (1/day — Imp/Barbazu/Osyluth/Hamatula/Cornugon/Gelugon)", "name" => "Summon Devil (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Diabolism (+2d6 vile/hellfire damage on spells)", "name" => "Diabolism (+2d6)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Devil (2/day) & Fire Resistance 10", "name" => "Summon Devil (2/day) & Fire Res 10" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Diabolism (+3d6 vile/hellfire damage on spells)", "name" => "Diabolism (+3d6)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Pit Fiend Pact (Summon Devil 3/day — call a Pit Fiend)", "name" => "Pit Fiend Pact" }
    ]
  },
  {
    name: "Disciple of Asmodeus",
    key: "disciple_of_asmodeus",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise bluff concentration craft diplomacy forgery gather_information
      intimidate knowledge_arcana knowledge_nobility knowledge_planes
      knowledge_religion profession sense_motive spellcraft
    ],
    prerequisites: "Lawful Evil, Patron: Asmodeus, Bluff 8 ranks, Diplomacy 8 ranks, Knowledge (religion) 4 ranks, Evil Brand, Leadership, Violate Spell",
    description: "Arch-manipulator of Nessus (5/10 arcane or divine spellcasting) who commands absolute obedience with Word of Obedience, dominates mortals, and summons cornugons.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Command (at will) & Devil's Favor (+2 Bluff/Diplomacy/Intimidate/Sense Motive)", "name" => "Command & Devil's Favor" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Aura of Lawful Evil & Suggestion (1/day)", "name" => "Suggestion (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Word of Obedience (Greater Command 1/day) & Discern Lies (at will)", "name" => "Word of Obedience & Discern Lies" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Dominate Person (1/day) & Hellfire Blast (1/day)", "name" => "Dominate Person & Hellfire Blast" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Summon Cornugon (1/day)", "name" => "Summon Cornugon" },
      { "level" => 10, "stat" => "specAbil", "value" => "Lord of Nessus's Favor (Dominate Monster 1/day & Blasphemy 1/day)", "name" => "Lord of Nessus's Favor" }
    ]
  },
  {
    name: "Disciple of Baalzebul",
    key: "disciple_of_baalzebul",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise bluff climb concentration craft diplomacy disguise
      escape_artist forgery gather_information hide intimidate
      knowledge_local knowledge_planes listen move_silently profession
      search sense_motive sleight_of_hand spot
    ],
    prerequisites: "Lawful Evil, Patron: Baalzebul, Bluff 8 ranks, Disguise 4 ranks, Gather Information 4 ranks, Sense Motive 4 ranks, Deceitful, Evil Brand",
    description: "Silver-tongued schemer of Maladomini who weaves compulsive lies, commands swarms of biting flies, masks their alignment, and twists allies against one another.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Silver Tongue (+4 Bluff/Diplomacy) & Undetectable Alignment", "name" => "Silver Tongue & Undetectable Alignment" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Suggestion (1/day)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Summon Swarm (at will — biting flies) & Glibness (1/day)", "name" => "Summon Swarm & Glibness" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Insect Plague (1/day) & False Vision (at will)", "name" => "Insect Plague & False Vision" },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Lord of Flies (Insect Form & Mass Suggestion 1/day)", "name" => "Lord of Flies" }
    ]
  },
  {
    name: "Disciple of Dispater",
    key: "disciple_of_dispater",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      appraise climb craft intimidate jump knowledge_architecture
      knowledge_planes profession search
    ],
    prerequisites: "Lawful Evil, Patron: Dispater, BAB +6, Craft (armorsmithing or weaponsmithing) 5 ranks, Disciple of Darkness, Evil Brand, Power Attack",
    description: "Iron-clad warlord of Dis with full BAB and d10 Hit Dice who doubles and triples weapon critical threat ranges (Iron Power), rusts foes' armor on touch, and calls iron golems.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Iron Power (+1 attack/damage with iron/steel weapons) & Supply Master", "name" => "Iron Power +1" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Rusting Grasp (1/day) & Iron Skin (+1/+2/+3 natural armor)", "name" => "Rusting Grasp & Iron Skin +1" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Iron Power (double critical threat range with iron/steel weapons — stacks with Improved Critical)", "name" => "Iron Power (Double Crit Range)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Iron Skin (+2 natural armor) & Summon Erinyes (1/day)", "name" => "Iron Skin +2 & Summon Erinyes" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Iron Power (triple critical threat range with iron/steel weapons) & Iron Skin (+3)", "name" => "Iron Power (Triple Crit Range)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Iron Body (1/day) & Summon Iron Golem (1/day)", "name" => "Iron Body & Summon Iron Golem" }
    ]
  },
  {
    name: "Disciple of Mammon",
    key: "disciple_of_mammon",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 6,
    class_skills: %w[
      appraise bluff climb diplomacy disable_device disguise escape_artist
      forgery gather_information hide intimidate knowledge_local
      knowledge_planes listen move_silently open_lock profession search
      sense_motive sleight_of_hand spot
    ],
    prerequisites: "Lawful Evil, Patron: Mammon, Appraise 8 ranks, Bluff 8 ranks, Forgery 4 ranks, Open Lock 4 ranks, Evil Brand, Skill Focus (Appraise)",
    description: "Avaricious master-thief of Minauros who steals magic items mid-combat, locates gold and gems instinctively, strikes with Sneak Attack, and turns enemies into solid gold.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Avarice (+4 Appraise/Forgery/Open Lock/Sleight of Hand) & Detect Gold/Gems", "name" => "Avarice & Detect Gold/Gems" },
      { "level" => 2,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +1d6 & Steal Item (Sleight of Hand in combat)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Nondetection (permanent) & Greed's Reward (+2 luck saves)", "name" => "Nondetection & Greed's Reward" },
      { "level" => 5,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +2d6" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Osyluth (1/day) & Glamour of Wealth (Mass Charm Monster 1/day)", "name" => "Summon Osyluth & Glamour of Wealth" },
      { "level" => 8,  "stat" => "sneak_attack", "type" => "untyped", "value" => 1, "name" => "Sneak Attack +3d6" },
      { "level" => 10, "stat" => "specAbil", "value" => "Touch of Mammon (1/day, Flesh to Gold / petrification)", "name" => "Touch of Mammon" }
    ]
  },
  {
    name: "Disciple of Mephistopheles",
    key: "disciple_of_mephistopheles",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft diplomacy intimidate jump
      knowledge_arcana knowledge_planes profession spellcraft
    ],
    prerequisites: "Lawful Evil, Patron: Mephistopheles, BAB +6, Concentration 4 ranks, Knowledge (the planes) 4 ranks, Evil Brand, Improved Unarmed Strike, Toughness",
    description: "Hellfire-wielding archdevil disciple with full BAB who ignites unarmed and melee strikes with unholy Hellfire (ignoring normal fire resistance), gains Fire Immunity, and summons Gelugons.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Hellfire Grasp (1d6/level hellfire touch attack) & Fire Resistance 10", "name" => "Hellfire Grasp & Fire Resistance 10" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Flame Blade / Hellfire Weapon (+1d6 hellfire damage on melee attacks)", "name" => "Hellfire Weapon (+1d6)" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Fire Shield (1/day) & Fire Resistance 20", "name" => "Fire Shield & Fire Resistance 20" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Hellfire Blast (30-ft. cone of hellfire dealing 1d6/level)", "name" => "Hellfire Blast" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Summon Hamatula / Gelugon (1/day) & Fire Immunity", "name" => "Summon Devil & Fire Immunity" },
      { "level" => 10, "stat" => "specAbil", "value" => "Hellfire Storm (1/day, Fire Storm dealing pure hellfire damage)", "name" => "Hellfire Storm" }
    ]
  },
  {
    name: "Mortal Hunter",
    key: "mortal_hunter",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "poor",
    skill_points_per_level: 4,
    class_skills: %w[
      bluff climb concentration disguise hide intimidate jump
      knowledge_nature listen move_silently search sense_motive spot survival
    ],
    prerequisites: "Any evil alignment, Outsider or Undead type (or half-fiend/tiefling), BAB +5, Hide 6 ranks, Move Silently 6 ranks, Survival 4 ranks, Alertness, Track",
    description: "Fiendish stalker with full BAB, d10 Hit Dice, and independent 1st- to 4th-level spells who tracks living humanoids with Favored Enemy (Mortals), assumes mortal skins, and deals Mortalbane strikes.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Favored Enemy (Mortals) +2 & Detect Mortals (at will)", "name" => "Favored Enemy (Mortals) +2" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Mortal Skin (Alter Self / Polymorph into humanoid form)", "name" => "Mortal Skin" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Mortalbane (+2d6 damage vs living mortals)", "name" => "Mortalbane (+2d6)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Favored Enemy (Mortals) +4 & Spurn Mortal Magic (+4 saves vs mortal spells)", "name" => "Favored Enemy +4 & Spurn Mortal Magic" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Claws of the Fiend (weapons count as evil/cold iron/silver)", "name" => "Claws of the Fiend" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Favored Enemy (Mortals) +6 & Mortalbane (+4d6)", "name" => "Favored Enemy +6 & Mortalbane (+4d6)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Slay Mortal (1/day, Slay Living / Finger of Death on hit)", "name" => "Slay Mortal" }
    ]
  },
  {
    name: "Soul Eater",
    key: "soul_eater",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff concentration craft disguise hide intimidate
      knowledge_arcana knowledge_planes listen move_silently spot
    ],
    prerequisites: "Any evil alignment, non-humanoid type (monstrous humanoid, outsider, aberration, dragon, fey, giant, magical beast, or undead), BAB +5, Knowledge (arcana) 2 ranks, Alertness, Weapon Focus (any natural weapon)",
    description: "Life-draining monster-predator with full BAB and all good saves who inflicts negative levels with every natural attack (Energy Drain), absorbs victims' Strength and spell power, and assumes slain targets' shapes.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Energy Drain (1 negative level on natural weapon touch/hit)", "name" => "Energy Drain (1 Negative Level)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Soul Strength (+4 enhancement Str for 24h after draining a soul)", "name" => "Soul Strength" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Soul Blast (1/day, 1d6/level negative energy cone)", "name" => "Soul Blast" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Soul Enhancement (+2 enhancement Dex/Con/Wis/Cha after draining a soul)", "name" => "Soul Enhancement" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Soul Endurance (+4 enhancement Con) & Soul Radiance (assume slain victim's form)", "name" => "Soul Endurance & Soul Radiance" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Greater Energy Drain (inflict 2 negative levels per natural weapon hit)", "name" => "Greater Energy Drain (2 Levels)" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Soul Power (cast victim's prepared/known spells)", "name" => "Soul Power" },
      { "level" => 10, "stat" => "specAbil", "value" => "Soul Slave (slain victims rise as wights under your command)", "name" => "Soul Slave" }
    ]
  },
  {
    name: "Thrall of Demogorgon",
    key: "thrall_of_demogorgon",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      bluff climb concentration craft intimidate jump
      knowledge_arcana knowledge_planes knowledge_religion spellcraft swim
    ],
    prerequisites: "Chaotic Evil, Patron: Demogorgon, BAB +4, Knowledge (the planes) 2 ranks, Knowledge (religion) 2 ranks, Evil Brand, Thrall to Demon, Willing Deformity",
    description: "Two-souled Abyssal warlord (4/10 arcane or divine spellcasting) with full BAB and d10 Hit Dice who splits their mind to take Dual Actions, radiates Hypnotic Gaze, and calls a Marilith.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Damned & Touch of Fear (1/day, Cause Fear)", "name" => "Damned & Touch of Fear" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Reaching Touch (+5 ft. melee reach) & Natural Armor +1", "name" => "Reaching Touch & Natural Armor +1" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Rotting Touch (1/day, Contagion / bestows rot)", "name" => "Rotting Touch" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Dual Actions (1/day — take two full rounds of actions in a single turn)", "name" => "Dual Actions (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Hypnotic Gaze (1/day, Hypnotism gaze attack) & Natural Armor +2", "name" => "Hypnotic Gaze & Natural Armor +2" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Summon Demon (1/day — Vrock or Hezrou)", "name" => "Summon Demon" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Dual Actions (2/day) & Natural Armor +3", "name" => "Dual Actions (2/day) & Natural Armor +3" },
      { "level" => 10, "stat" => "specAbil", "value" => "Summon Marilith (1/day) & Prince of Demons' Blessing", "name" => "Summon Marilith" }
    ]
  },
  {
    name: "Thrall of Graz'zt",
    key: "thrall_of_grazzt",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "poor",
    ref_progression: "good",
    will_progression: "good",
    skill_points_per_level: 4,
    class_skills: %w[
      appraise bluff concentration craft diplomacy disguise gather_information
      hide intimidate knowledge_arcana knowledge_nobility knowledge_planes
      knowledge_religion move_silently perform profession sense_motive spellcraft
    ],
    prerequisites: "Chaotic Evil, Patron: Graz'zt, Bluff 8 ranks, Diplomacy 4 ranks, Knowledge (the planes) 2 ranks, Evil Brand, Thrall to Demon, ability to cast 2nd-level arcane or divine spells",
    description: "Seductive Abyssal sorcerer-courtier (8/10 arcane or divine spellcasting) pledged to the Dark Prince of Azzagrat who steals spells from enemies via Spellrend, dominates minds, and summons succubi.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Damned & Thrall's Charm (+2 Bluff/Diplomacy & Charm Person at will)", "name" => "Damned & Thrall's Charm" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Spellrend (1/day, Dispel Magic & siphon dispelled spell slot)", "name" => "Spellrend (1/day)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Dark Prince's Boon (+2 Cha checks & +1 DC enchantment/illusion spells)", "name" => "Dark Prince's Boon" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Summon Succubus (1/day) & Abyssal Acid Resistance 10", "name" => "Summon Succubus & Acid Res 10" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Spellrend (2/day) & Dominate Person (1/day)", "name" => "Spellrend (2/day) & Dominate Person" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Summon Glabrezu (1/day)", "name" => "Summon Glabrezu" },
      { "level" => 10, "stat" => "specAbil", "value" => "Azzagrat's Regency (Mass Charm Monster 1/day & +2 DC enchantment/illusion)", "name" => "Azzagrat's Regency" }
    ]
  },
  {
    name: "Thrall of Juiblex",
    key: "thrall_of_juiblex",
    category: "Prestige",
    hit_die: 8,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft escape_artist hide intimidate
      knowledge_dungeoneering knowledge_planes move_silently swim
    ],
    prerequisites: "Chaotic Evil, Patron: Juiblex, Escape Artist 4 ranks, Knowledge (the planes) 2 ranks, Evil Brand, Thrall to Demon, Willing Deformity",
    description: "Gelatinous Abyssal mutator who dissolves into an amorphous Ooze Form, hurls corrosive acid globules, summons Black Puddings and Ochre Jellies, and becomes immune to critical hits and poison.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Damned & Alter Self (at will — amorphous/ooze-like mutations)", "name" => "Damned & Alter Self" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Acid Resistance 10 & Corrosive Touch (1d6/2 levels acid damage)", "name" => "Acid Resistance 10 & Corrosive Touch" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Summon Ooze (1/day — Ochre Jelly or Gelatinous Cube)", "name" => "Summon Ooze (1/day)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Ooze Form (transform into Large Ooze with Blindsight 60 ft. and Engulf)", "name" => "Ooze Form" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Acid Immunity & Summon Black Pudding (1/day)", "name" => "Acid Immunity & Summon Black Pudding" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Amorphous Body (immunity to critical hits, sneak attacks, poison, and flanking)", "name" => "Amorphous Body" },
      { "level" => 10, "stat" => "specAbil", "value" => "Faceless Lord's Blessing (Elder Black Pudding summon & Split defense)", "name" => "Faceless Lord's Blessing" }
    ]
  },
  {
    name: "Thrall of Orcus",
    key: "thrall_of_orcus",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft intimidate jump knowledge_planes
      knowledge_religion ride spellcraft
    ],
    prerequisites: "Chaotic Evil, Patron: Orcus, BAB +5, Knowledge (the planes) 2 ranks, Knowledge (religion) 4 ranks, Evil Brand, Thrall to Demon, Weapon Focus (heavy mace)",
    description: "Death-knight warlord of Thanatos (4/10 divine spellcasting) with full BAB and d10 Hit Dice who channels the Touch of Fear and Death Touch, grows demonic wings, and summons undead legions.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Damned & Touch of Fear (1/day, Cause Fear)", "name" => "Damned & Touch of Fear" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Demon Wings (Fly 30 ft., average) & Rebuke Undead Stack", "name" => "Demon Wings & Rebuke Undead" },
      { "level" => 4,  "stat" => "specAbil", "value" => "Carrion Stench (sickening aura) & Necrotic Weapon (+1d6 negative energy on heavy mace)", "name" => "Carrion Stench & Necrotic Weapon" },
      { "level" => 6,  "stat" => "specAbil", "value" => "Death Touch (1/day — 1d6/level instant death roll)", "name" => "Death Touch" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Summon Undead / Bodak (1/day) & Negative Energy Immunity", "name" => "Summon Undead & Negative Energy Immunity" },
      { "level" => 10, "stat" => "specAbil", "value" => "Prince of Undead's Champion (Finger of Death 1/day & Undead Apotheosis)", "name" => "Prince of Undead's Champion" }
    ]
  },
  {
    name: "Vermin Lord",
    key: "vermin_lord",
    category: "Prestige",
    hit_die: 6,
    bab_progression: "three_quarters",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "good",
    skill_points_per_level: 2,
    class_skills: %w[
      climb concentration craft handle_animal hide knowledge_nature
      listen move_silently profession spellcraft spot survival
    ],
    prerequisites: "Any evil alignment, Knowledge (nature) 8 ranks, Evil Brand, Verminfriend, ability to cast Giant Vermin (or 3rd-level divine spells)",
    description: "Chitinous hive-priest (8/10 divine spellcasting) who commands swarms of insects and spiders, grows extra insectoid limbs and natural chitin armor, and forms a Hivemind.",
    features: [
      { "level" => 1,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Chitin (+1 Natural Armor) & Rebuke/Command Vermin" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Spew Vermin (1/day, Summon Swarm) & Vermin Servant", "name" => "Spew Vermin & Vermin Servant" },
      { "level" => 3,  "stat" => "natural_armor", "type" => "untyped", "value" => 1, "name" => "Chitin (+2 Natural Armor) & Spider Climb (at will)" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Insect Wings (Fly 60 ft., good) & Poison Immunity", "name" => "Insect Wings & Poison Immunity" },
      { "level" => 7,  "stat" => "natural_armor", "type" => "untyped", "value" => 2, "name" => "Chitin (+4 Natural Armor) & Extra Arms (2 extra claw attacks)" },
      { "level" => 9,  "stat" => "specAbil", "value" => "Creeping Doom (1/day)", "name" => "Creeping Doom" },
      { "level" => 10, "stat" => "specAbil", "value" => "Hivemind (Vermin type, Darkvision 60 ft., telepathic swarm network)", "name" => "Hivemind" }
    ]
  },
  {
    name: "Warrior of Darkness",
    key: "warrior_of_darkness",
    category: "Prestige",
    hit_die: 10,
    bab_progression: "full",
    fort_progression: "good",
    ref_progression: "poor",
    will_progression: "poor",
    skill_points_per_level: 2,
    class_skills: %w[
      climb craft handle_animal intimidate jump knowledge_arcana
      knowledge_planes ride swim
    ],
    prerequisites: "Any evil alignment, BAB +5, Craft (alchemy) 5 ranks, Knowledge (arcana) 1 rank, Evil Brand, Iron Will",
    description: "Dark-ritual anti-paladin with full BAB and d10 Hit Dice who brews forbidden Black Magic Elixirs to permanently infuse their body with demon-forged natural armor, darkvision, spell resistance, and unholy weapons.",
    features: [
      { "level" => 1,  "stat" => "specAbil", "value" => "Black Magic Oil (imbue weapon with +1/+2/+3 unholy/vile power)", "name" => "Black Magic Oil (1st)" },
      { "level" => 2,  "stat" => "specAbil", "value" => "Black Magic Elixir (1st — Darkvision 60 ft. or +2 natural armor)", "name" => "Black Magic Elixir (1st)" },
      { "level" => 3,  "stat" => "specAbil", "value" => "Repentance Denied (+4 saves vs good spells/effects) & Bonus Vile Feat", "name" => "Repentance Denied & Bonus Feat" },
      { "level" => 5,  "stat" => "specAbil", "value" => "Black Magic Elixir (2nd — Energy Resistance 10 or +2 Str/Con)", "name" => "Black Magic Elixir (2nd)" },
      { "level" => 7,  "stat" => "specAbil", "value" => "Aura of Despair (-2 enemy saves/attacks within 10 ft.) & Bonus Vile Feat", "name" => "Aura of Despair & Bonus Feat" },
      { "level" => 8,  "stat" => "specAbil", "value" => "Black Magic Elixir (3rd — Spell Resistance 15 + class level)", "name" => "Black Magic Elixir (3rd)" },
      { "level" => 10, "stat" => "specAbil", "value" => "Dark Apotheosis (DR 10/good & permanent Unholy Weapon)", "name" => "Dark Apotheosis" }
    ]
  }
]

CharacterClassSeeder.seed_book("Book of Vile Darkness", book_of_vile_darkness_classes)
