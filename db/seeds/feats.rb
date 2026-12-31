# db/seeds/feats.rb
puts "Seeding D&D 3.5e Feats..."

core_feats = [
  {
    name: "Two-Weapon Fighting",
    key: "twff",
    category: "General",
    prerequisites: "Dex 15",
    description: "Reduces primary hand penalty by 2 and offhand penalty by 6 when fighting with two weapons.",
    modifiers: []
  },
  {
    name: "Improved Two-Weapon Fighting",
    key: "itwff",
    category: "General",
    prerequisites: "Dex 17, Two-Weapon Fighting, BAB +6",
    description: "Grants a second offhand attack at a -5 penalty during a full attack.",
    modifiers: []
  },
  {
    name: "Snap Kick",
    key: "snpk",
    category: "General",
    prerequisites: "Improved Unarmed Strike, BAB +6",
    description: "When making melee attacks, make one extra unarmed strike at highest BAB, taking a -2 penalty on all attacks.",
    modifiers: []
  },
  {
    name: "Dervish Dance",
    key: "dance",
    category: "Combat",
    prerequisites: "Dex 13, Weapon Finesse, Perform (dance) 2 ranks",
    description: "Grants a +2 bonus on melee attack rolls when fighting in a dervish dance.",
    modifiers: []
  },
  {
    name: "Weapon Finesse",
    key: "finesse",
    category: "General",
    prerequisites: "BAB +1",
    description: "Use Dexterity modifier instead of Strength modifier on attack rolls with light weapons and rapiers.",
    modifiers: []
  },
  {
    name: "Improved Initiative",
    key: "init",
    category: "General",
    prerequisites: nil,
    description: "Grants a +4 bonus on initiative checks.",
    modifiers: [ { "stat" => "initiative", "type" => "untyped", "value" => 4 } ]
  },
  {
    name: "Dodge",
    key: "dodge",
    category: "General",
    prerequisites: "Dex 13",
    description: "Grants a +1 dodge bonus to Armor Class.",
    modifiers: [ { "stat" => "armor_class", "type" => "dodge", "value" => 1 } ]
  },
  {
    name: "Power Attack",
    key: "powerAtk",
    category: "General",
    prerequisites: "Str 13",
    description: "Subtract a number from all melee attack rolls (up to your BAB) and add the same number to melee damage rolls (x2 for two-handed melee weapons; no bonus on light weapons).",
    modifiers: []
  },
  {
    name: "Combat Expertise",
    key: "combatExp",
    category: "General",
    prerequisites: "Int 13",
    description: "Subtract a number from all attack rolls (up to +5, not exceeding BAB) to add the same number as a dodge bonus to Armor Class.",
    modifiers: []
  },
  {
    name: "Great Fortitude",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Fortitude saving throws.",
    modifiers: [ { "stat" => "fortitude", "type" => "untyped", "value" => 2 } ]
  },
  {
    name: "Iron Will",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Will saving throws.",
    modifiers: [ { "stat" => "will", "type" => "untyped", "value" => 2 } ]
  },
  {
    name: "Lightning Reflexes",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Reflex saving throws.",
    modifiers: [ { "stat" => "reflex", "type" => "untyped", "value" => 2 } ]
  },
  {
    name: "Toughness",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You gain +3 hit points. You may gain this feat multiple times; its effects stack.",
    modifiers: [ { "stat" => "hp", "type" => "untyped", "value" => 3 } ]
  },
  {
    name: "Acrobatic",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Jump checks and Tumble checks.",
    modifiers: [
      { "stat" => "jump", "type" => "untyped", "value" => 2 },
      { "stat" => "tumble", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Agile",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Balance checks and Escape Artist checks.",
    modifiers: [
      { "stat" => "balance", "type" => "untyped", "value" => 2 },
      { "stat" => "escape_artist", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Alertness",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Listen checks and Spot checks.",
    modifiers: [
      { "stat" => "listen", "type" => "untyped", "value" => 2 },
      { "stat" => "spot", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Animal Affinity",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Handle Animal checks and Ride checks.",
    modifiers: [
      { "stat" => "handle_animal", "type" => "untyped", "value" => 2 },
      { "stat" => "ride", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Athletic",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Climb checks and Swim checks.",
    modifiers: [
      { "stat" => "climb", "type" => "untyped", "value" => 2 },
      { "stat" => "swim", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Deceitful",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Disguise checks and Forgery checks.",
    modifiers: [
      { "stat" => "disguise", "type" => "untyped", "value" => 2 },
      { "stat" => "forgery", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Deft Hands",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Sleight of Hand checks and Use Rope checks.",
    modifiers: [
      { "stat" => "sleight_of_hand", "type" => "untyped", "value" => 2 },
      { "stat" => "use_rope", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Diligent",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Appraise checks and Decipher Script checks.",
    modifiers: [
      { "stat" => "appraise", "type" => "untyped", "value" => 2 },
      { "stat" => "decipher_script", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Investigator",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Gather Information checks and Search checks.",
    modifiers: [
      { "stat" => "gather_information", "type" => "untyped", "value" => 2 },
      { "stat" => "search", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Magical Aptitude",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Spellcraft checks and Use Magic Device checks.",
    modifiers: [
      { "stat" => "spellcraft", "type" => "untyped", "value" => 2 },
      { "stat" => "use_magic_device", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Negotiator",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Diplomacy checks and Sense Motive checks.",
    modifiers: [
      { "stat" => "diplomacy", "type" => "untyped", "value" => 2 },
      { "stat" => "sense_motive", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Nimble Fingers",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Disable Device checks and Open Lock checks.",
    modifiers: [
      { "stat" => "disable_device", "type" => "untyped", "value" => 2 },
      { "stat" => "open_lock", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Persuasive",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Bluff checks and Intimidate checks.",
    modifiers: [
      { "stat" => "bluff", "type" => "untyped", "value" => 2 },
      { "stat" => "intimidate", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Self-Sufficient",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Heal checks and Survival checks.",
    modifiers: [
      { "stat" => "heal", "type" => "untyped", "value" => 2 },
      { "stat" => "survival", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Stealthy",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on all Hide checks and Move Silently checks.",
    modifiers: [
      { "stat" => "hide", "type" => "untyped", "value" => 2 },
      { "stat" => "move_silently", "type" => "untyped", "value" => 2 }
    ]
  },
  {
    name: "Greater Two-Weapon Fighting",
    key: "gtwff",
    category: "General",
    prerequisites: "Dex 19, Improved Two-Weapon Fighting, Two-Weapon Fighting, BAB +11",
    description: "You get a third attack with your off-hand weapon, albeit at a -10 penalty.",
    modifiers: []
  },
  {
    name: "Two-Weapon Defense",
    key: "twd",
    category: "General",
    prerequisites: "Dex 15, Two-Weapon Fighting",
    description: "When wielding a double weapon or two weapons (not including natural weapons or unarmed strikes), you gain a +1 shield bonus to your AC. When you are fighting defensively or using the total defense action, this shield bonus increases to +2.",
    modifiers: []
  },
  {
    name: "Weapon Focus",
    key: "wpnFocus",
    category: "General",
    prerequisites: "Proficiency with selected weapon, BAB +1",
    description: "You gain a +1 bonus on all attack rolls you make using the selected weapon. Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Weapon Specialization",
    key: "wpnSpec",
    category: "General",
    prerequisites: "Proficiency with selected weapon, Weapon Focus with selected weapon, fighter level 4th",
    description: "You gain a +2 bonus on all damage rolls you make using the selected weapon. Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Greater Weapon Focus",
    key: "gtWpnFocus",
    category: "General",
    prerequisites: "Proficiency with selected weapon, Weapon Focus with selected weapon, fighter level 8th",
    description: "You gain an additional +1 bonus on all attack rolls you make using the selected weapon (stacks with Weapon Focus). Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Greater Weapon Specialization",
    key: "gtWpnSpec",
    category: "General",
    prerequisites: "Proficiency with selected weapon, Greater Weapon Focus with selected weapon, Weapon Focus with selected weapon, Weapon Specialization with selected weapon, fighter level 12th",
    description: "You gain an additional +2 bonus on all damage rolls you make using the selected weapon (stacks with Weapon Specialization). Enter the chosen weapon name in Notes.",
    modifiers: []
  }, {
    name: "Point Blank Shot",
    key: "pbs",
    category: "General",
    prerequisites: nil,
    description: "You get a +1 bonus on attack and damage rolls with ranged weapons at ranges of up to 30 feet.",
    modifiers: []
  },
  {
    name: "Far Shot",
    key: "farShot",
    category: "General",
    prerequisites: "Point Blank Shot",
    description: "When you use a projectile weapon, such as a bow, its range increment increases by one-half (multiply by 1.5). When you use a thrown weapon, its range increment is doubled.",
    modifiers: []
  },
  {
    name: "Precise Shot",
    key: "preciseShot",
    category: "General",
    prerequisites: "Point Blank Shot",
    description: "You can shoot or throw ranged weapons at an opponent engaged in melee without taking the standard -4 penalty on your attack roll.",
    modifiers: []
  },
  {
    name: "Improved Precise Shot",
    key: "impPreciseShot",
    category: "General",
    prerequisites: "Dex 19, Point Blank Shot, Precise Shot, BAB +11",
    description: "Your ranged attacks ignore the AC bonus granted to targets by anything less than total cover, and the miss chance granted to targets by anything less than total concealment.",
    modifiers: []
  },
  {
    name: "Rapid Shot",
    key: "rapidShot",
    category: "General",
    prerequisites: "Dex 13, Point Blank Shot",
    description: "You can get one extra attack per round with a ranged weapon at your highest base attack bonus, but each attack you make in that round takes a -2 penalty.",
    modifiers: []
  },
  {
    name: "Manyshot",
    key: "manyshot",
    category: "General",
    prerequisites: "Dex 17, Point Blank Shot, Rapid Shot, BAB +6",
    description: "As a standard action, you may fire two arrows at a single opponent within 30 feet at a -4 penalty on each (plus one extra arrow per 5 points of BAB above +6, up to four arrows at BAB +16, taking an additional -2 penalty per arrow beyond the second).",
    modifiers: []
  },
  {
    name: "Shot On The Run",
    key: "shotOnRun",
    category: "General",
    prerequisites: "Dex 13, Dodge, Mobility, Point Blank Shot, BAB +4",
    description: "When using the attack action with a ranged weapon, you can move both before and after the attack, provided that your total distance moved is not greater than your speed.",
    modifiers: []
  },
  {
    name: "Rapid Reload",
    key: "rapidReload",
    category: "General",
    prerequisites: "Weapon Proficiency (crossbow type chosen)",
    description: "The time required for you to reload your chosen type of crossbow is reduced to a free action (for a hand or light crossbow) or a move action (for a heavy crossbow).",
    modifiers: []
  },
    {
    name: "Mobility",
    key: "mobility",
    category: "General",
    prerequisites: "Dex 13, Dodge",
    description: "You get a +4 dodge bonus to Armor Class against attacks of opportunity caused when you move out of or within a threatened area.",
    modifiers: []
  },
  {
    name: "Spring Attack",
    key: nil,
    category: "General",
    prerequisites: "Dex 13, Dodge, Mobility, BAB +4",
    description: "When using the attack action with a melee weapon, you can move both before and after the attack, provided that your total distance moved is not greater than your speed. Moving in this way does not provoke an attack of opportunity from the defender you attack.",
    modifiers: []
  },
  {
    name: "Combat Reflexes",
    key: "combatReflexes",
    category: "General",
    prerequisites: nil,
    description: "You may make a number of additional attacks of opportunity equal to your Dexterity bonus. With this feat, you may also make attacks of opportunity while flat-footed.",
    modifiers: []
  },
  {
    name: "Improved Unarmed Strike",
    key: "impUnarmed",
    category: "General",
    prerequisites: nil,
    description: "You are considered to be armed even when unarmed—that is, you do not provoke attacks of opportunity from armed opponents when you attack them while unarmed. Your unarmed strikes can deal lethal or nonlethal damage, at your option.",
    modifiers: []
  },
  {
    name: "Deflect Arrows",
    key: nil,
    category: "General",
    prerequisites: "Dex 13, Improved Unarmed Strike",
    description: "You must have at least one hand free (holding nothing) to use this feat. Once per round when you would normally be hit with a ranged weapon, you may deflect it so that you take no damage from it.",
    modifiers: []
  },
  {
    name: "Improved Grapple",
    key: "impGrapple",
    category: "General",
    prerequisites: "Dex 13, Improved Unarmed Strike",
    description: "You do not provoke an attack of opportunity when you make a touch attack to start a grapple. You also gain a +4 bonus on all grapple checks, regardless of whether you started the grapple.",
    modifiers: [ { "stat" => "grapple", "type" => "untyped", "value" => 4 } ]
  },
  {
    name: "Snatch Arrows",
    key: nil,
    category: "General",
    prerequisites: "Dex 15, Deflect Arrows, Improved Unarmed Strike",
    description: "When using the Deflect Arrows feat you may catch the weapon instead of just deflecting it. Thrown weapons can immediately be thrown back at the original attacker or kept for later use.",
    modifiers: []
  },
  {
    name: "Stunning Fist",
    key: nil,
    category: "General",
    prerequisites: "Dex 13, Wis 13, Improved Unarmed Strike, BAB +8",
    description: "You must declare that you are using this feat before you make your attack roll. A foe struck by your unarmed attack must succeed on a Fortitude saving throw (DC 10 + 1/2 your character level + your Wis modifier) or be stunned for 1 round. You may attempt a stunning attack once per day for every four levels you have attained, and no more than once per round.",
    modifiers: []
  },
  {
    name: "Improved Shield Bash",
    key: "impShieldBash",
    category: "General",
    prerequisites: "Shield Proficiency",
    description: "When you perform a shield bash, you may still apply the shield's shield bonus to your AC.",
    modifiers: []
  },
  {
    name: "Tower Shield Proficiency",
    key: "towerShieldProf",
    category: "General",
    prerequisites: "Shield Proficiency",
    description: "You are proficient with tower shields and do not suffer the shield's armor check penalty on attack rolls when using one.",
    modifiers: []
  },
    {
    name: "Cleave",
    key: nil,
    category: "General",
    prerequisites: "Str 13, Power Attack",
    description: "If you deal a creature enough damage to make it drop (typically by dropping it to below 0 hit points or killing it), you get an immediate, extra melee attack against another creature within reach. You cannot take a 5-foot step before making this extra attack. The extra attack is with the same weapon and at the same bonus as the attack that dropped the previous creature. You can use this ability once per round.",
    modifiers: []
  },
  {
    name: "Great Cleave",
    key: nil,
    category: "General",
    prerequisites: "Str 13, Cleave, Power Attack, BAB +4",
    description: "This feat works like Cleave, except that there is no limit to the number of times you can use it per round.",
    modifiers: []
  },
  {
    name: "Improved Bull Rush",
    key: nil,
    category: "General",
    prerequisites: "Str 13, Power Attack",
    description: "When you perform a bull rush you do not provoke an attack of opportunity from the defender. You also gain a +4 bonus on the opposed Strength check you make to push back the defender.",
    modifiers: []
  },
  {
    name: "Improved Disarm",
    key: nil,
    category: "General",
    prerequisites: "Int 13, Combat Expertise",
    description: "You do not provoke an attack of opportunity when you attempt to disarm an opponent, nor does the opponent have a chance to disarm you. You also gain a +4 bonus on the opposed attack roll you make to disarm your opponent.",
    modifiers: []
  },
  {
    name: "Improved Feint",
    key: nil,
    category: "General",
    prerequisites: "Int 13, Combat Expertise",
    description: "You can make a Bluff check to feint in combat as a move action.",
    modifiers: []
  },
  {
    name: "Improved Overrun",
    key: nil,
    category: "General",
    prerequisites: "Str 13, Power Attack",
    description: "When you attempt to overrun an opponent, the target may not choose to avoid you. You also gain a +4 bonus on your Strength check to knock down your opponent.",
    modifiers: []
  },
  {
    name: "Improved Sunder",
    key: nil,
    category: "General",
    prerequisites: "Str 13, Power Attack",
    description: "When you strike at an object held or carried by an opponent (such as a weapon or shield), you do not provoke an attack of opportunity. You also gain a +4 bonus on any attack roll made to attack an object held or carried by another character.",
    modifiers: []
  },
  {
    name: "Improved Trip",
    key: nil,
    category: "General",
    prerequisites: "Int 13, Combat Expertise",
    description: "You do not provoke an attack of opportunity when you attempt to trip an opponent while you are unarmed. You also gain a +4 bonus on your Strength check to trip your opponent. If you trip an opponent in melee combat, you immediately get a melee attack against that opponent as if you hadn't used your attack for the trip attempt.",
    modifiers: []
  },
  {
    name: "Whirlwind Attack",
    key: nil,
    category: "General",
    prerequisites: "Dex 13, Int 13, Combat Expertise, Dodge, Mobility, Spring Attack, BAB +4",
    description: "When you use the full attack action, you can give up your regular attacks and instead make one melee attack at your full base attack bonus against each opponent within reach. When you use the Whirlwind Attack feat, you also forfeit any bonus or extra attacks granted by other feats, spells, or abilities (such as Cleave or a haste spell).",
    modifiers: []
  },
  {
    name: "Mounted Combat",
    key: nil,
    category: "General",
    prerequisites: "Ride 1 rank",
    description: "Once per round when your mount is hit in combat, you may attempt a Ride check (as a reaction) to negate the hit. The hit is negated if your Ride check result is greater than the opponent's attack roll.",
    modifiers: []
  },
  {
    name: "Mounted Archery",
    key: nil,
    category: "General",
    prerequisites: "Ride 1 rank, Mounted Combat",
    description: "The penalty you take when using a ranged weapon while mounted is halved: -2 instead of -4 if your mount is taking a double move, and -4 instead of -8 if your mount is running.",
    modifiers: []
  },
  {
    name: "Ride-By Attack",
    key: nil,
    category: "General",
    prerequisites: "Ride 1 rank, Mounted Combat",
    description: "When you are mounted and use the charge action, you may move and attack as if with a standard charge and then move again (continuing the straight line of the charge). Your total movement for the round can't exceed double your mounted speed. You and your mount do not provoke an attack of opportunity from the opponent that you attack.",
    modifiers: []
  },
  {
    name: "Spirited Charge",
    key: nil,
    category: "General",
    prerequisites: "Ride 1 rank, Mounted Combat, Ride-By Attack",
    description: "When mounted and using the charge action, you deal double damage with a melee weapon (or triple damage with a lance).",
    modifiers: []
  },
  {
    name: "Trample",
    key: nil,
    category: "General",
    prerequisites: "Ride 1 rank, Mounted Combat",
    description: "When you attempt to overrun an opponent while mounted, your target may not choose to avoid you. Your mount may make one hoof attack against any target you knock down, gaining the standard +4 bonus on attack rolls against prone targets.",
    modifiers: []
  },
    {
    name: "Skill Focus",
    key: "skillFocus",
    category: "General",
    prerequisites: nil,
    description: "You get a +3 bonus on all checks involving the chosen skill. Enter the chosen skill name in Notes (e.g., Spot or Tumble).",
    modifiers: []
  },
  {
    name: "Improved Critical",
    key: "impCrit",
    category: "General",
    prerequisites: "Proficient with weapon, BAB +8",
    description: "When using the weapon you selected, your threat range is doubled. Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Armor Proficiency (Light)",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "When you wear a type of armor with which you are proficient, the armor check penalty for that armor applies only to Balance, Climb, Escape Artist, Hide, Jump, Move Silently, Sleight of Hand, Swim, and Tumble checks.",
    modifiers: []
  },
  {
    name: "Armor Proficiency (Medium)",
    key: nil,
    category: "General",
    prerequisites: "Armor Proficiency (Light)",
    description: "When you wear a type of armor with which you are proficient, the armor check penalty for that armor applies only to Balance, Climb, Escape Artist, Hide, Jump, Move Silently, Sleight of Hand, Swim, and Tumble checks.",
    modifiers: []
  },
  {
    name: "Armor Proficiency (Heavy)",
    key: nil,
    category: "General",
    prerequisites: "Armor Proficiency (Light), Armor Proficiency (Medium)",
    description: "When you wear a type of armor with which you are proficient, the armor check penalty for that armor applies only to Balance, Climb, Escape Artist, Hide, Jump, Move Silently, Sleight of Hand, Swim, and Tumble checks.",
    modifiers: []
  },
  {
    name: "Shield Proficiency",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You can use a shield and take only the standard penalties.",
    modifiers: []
  },
  {
    name: "Simple Weapon Proficiency",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You make attack rolls with simple weapons normally (without the -4 nonproficiency penalty).",
    modifiers: []
  },
  {
    name: "Martial Weapon Proficiency",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You make attack rolls with the selected martial weapon normally. Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Exotic Weapon Proficiency",
    key: nil,
    category: "General",
    prerequisites: "BAB +1 (plus Str 13 for bastard sword or dwarven waraxe)",
    description: "You make attack rolls with the selected exotic weapon normally. Enter the chosen weapon name in Notes.",
    modifiers: []
  },
  {
    name: "Blind-Fight",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "In melee, every time you miss because of concealment, you can reroll your miss chance percentile roll one time to see if you actually hit. An invisible attacker gets no advantages related to hitting you in melee, and you take only half the usual penalty to speed for being unable to see.",
    modifiers: []
  },
  {
    name: "Endurance",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You gain a +4 bonus on Swim checks made to resist nonlethal damage, Constitution checks made to continue running, avoid nonlethal damage from a forced march, hold your breath, or avoid nonlethal damage from starvation or thirst, and Fortitude saves made to avoid nonlethal damage from hot or cold environments or resist damage from suffocation. You may also sleep in light or medium armor without becoming fatigued.",
    modifiers: []
  },
  {
    name: "Diehard",
    key: nil,
    category: "General",
    prerequisites: "Endurance",
    description: "When reduced to between -1 and -9 hit points, you automatically become stable. You don't have to roll d% to see if you lose 1 hit point each round. When reduced to negative hit points, you may choose to act as if you were disabled, rather than dying.",
    modifiers: []
  },
  {
    name: "Leadership",
    key: nil,
    category: "General",
    prerequisites: "Character level 6th",
    description: "Having this feat enables you to attract loyal companions and devoted followers, subordinates who assist you based on your Leadership score.",
    modifiers: []
  },
  {
    name: "Quick Draw",
    key: nil,
    category: "General",
    prerequisites: "BAB +1",
    description: "You can draw a weapon as a free action instead of as a move action. You can draw a hidden weapon as a move action. A character who has selected this feat may throw weapons at his full normal rate of attacks.",
    modifiers: []
  },
  {
    name: "Run",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "When running, you move five times your normal speed (if wearing medium, light, or no armor and carrying no more than a medium load) or four times your normal speed (if wearing heavy armor or carrying a heavy load). You also gain a +4 bonus on Jump checks made after a running start.",
    modifiers: []
  },
  {
    name: "Track",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "To find tracks or to follow them for 1 mile requires a successful Survival check. You must move at half your normal speed (or at your normal speed with a -5 penalty on the check, or at up to twice your normal speed with a -20 penalty on the check).",
    modifiers: []
  },
    {
    name: "Spell Focus",
    key: "spellFocus",
    category: "General",
    prerequisites: nil,
    description: "Add +1 to the Difficulty Class for all saving throws against spells from the school of magic you select. Enter the chosen school in Notes.",
    modifiers: []
  },
  {
    name: "Greater Spell Focus",
    key: "gtSpellFocus",
    category: "General",
    prerequisites: "Spell Focus",
    description: "Add +1 to the Difficulty Class for all saving throws against spells from the school of magic you select (stacks with Spell Focus). Enter the chosen school in Notes.",
    modifiers: []
  },
  {
    name: "Spell Penetration",
    key: "spellPen",
    category: "General",
    prerequisites: nil,
    description: "You get a +2 bonus on caster level checks (1d20 + caster level) made to overcome a creature's spell resistance.",
    modifiers: []
  },
  {
    name: "Greater Spell Penetration",
    key: "gtSpellPen",
    category: "General",
    prerequisites: "Spell Penetration",
    description: "You get a +2 bonus on caster level checks (1d20 + caster level) made to overcome a creature's spell resistance (stacks with Spell Penetration for a total +4 bonus).",
    modifiers: []
  },
  {
    name: "Combat Casting",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You get a +4 bonus on Concentration checks made to cast a spell or use a spell-like ability while on the defensive or while you are grappling or pinned.",
    modifiers: []
  },
  {
    name: "Augment Summoning",
    key: nil,
    category: "General",
    prerequisites: "Spell Focus (Conjuration)",
    description: "Each creature you conjure with any summon spell gains a +4 enhancement bonus to Strength and Constitution for the duration of the spell that summoned it.",
    modifiers: []
  },
  {
    name: "Natural Spell",
    key: nil,
    category: "General",
    prerequisites: "Wis 13, wild shape ability",
    description: "You can complete the verbal and somatic components of spells while in a wild shape. You substitute various noises and gestures for the normal verbal and somatic components of a spell, and can use any material components or focuses you can hold.",
    modifiers: []
  },
  {
    name: "Eschew Materials",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "You can cast any spell that has a material component costing 1 gp or less without needing that component. (The casting of the spell still provokes attacks of opportunity as normal.)",
    modifiers: []
  },
  {
    name: "Improved Counterspell",
    key: nil,
    category: "General",
    prerequisites: nil,
    description: "When counterspelling, instead of using the exact spell you are trying to counter, you may use any spell of the same school that is one or more spell levels higher than the target spell.",
    modifiers: []
  },
  {
    name: "Improved Familiar",
    key: nil,
    category: "General",
    prerequisites: "Ability to acquire a new familiar, compatible alignment, sufficiently high level",
    description: "This feat allows you to acquire a powerful familiar, but only when you could normally acquire a new familiar.",
    modifiers: []
  },
  {
    name: "Spell Mastery",
    key: nil,
    category: "General",
    prerequisites: "Wizard level 1st",
    description: "Each time you take this feat, choose a number of spells equal to your Intelligence modifier that you already know. From that point on, you can prepare these spells without referring to a spellbook. Enter chosen spells in Notes.",
    modifiers: []
  },
  {
    name: "Extra Turning",
    key: nil,
    category: "General",
    prerequisites: "Ability to turn or rebuke creatures",
    description: "Each time you take this feat, you can use your ability to turn or rebuke creatures four more times per day than normal.",
    modifiers: []
  },
  {
    name: "Improved Turning",
    key: nil,
    category: "General",
    prerequisites: "Ability to turn or rebuke creatures",
    description: "You turn or rebuke creatures as if you were one level higher than you are in the class that grants you the ability.",
    modifiers: []
  },
  # ==========================================
  # ITEM CREATION FEATS (8)
  # ==========================================
  {
    name: "Brew Potion",
    key: nil,
    category: "Item Creation",
    prerequisites: "Caster level 3rd",
    description: "You can create a potion of any 3rd-level or lower spell that you know and that targets one or more creatures. Brewing a potion takes one day. When you create a potion, you set the caster level, which must be sufficient to cast the spell in question and no higher than your own level. The base price of a potion is its spell level × its caster level × 50 gp. To brew a potion, you must spend 1/25 of this base price in XP and use up raw materials costing one half this base price.",
    modifiers: []
  },
  {
    name: "Craft Magic Arms And Armor",
    key: nil,
    category: "Item Creation",
    prerequisites: "Caster level 5th",
    description: "You can create any magic weapon, armor, or shield whose prerequisites you meet. Enhancing a weapon, suit of armor, or shield takes 1 day for each 1,000 gp in the price of its magical features. To enhance a weapon, suit of armor, or shield, you must spend 1/25 of its features' total price in XP and use up raw materials costing one-half of this total price.",
    modifiers: []
  },
  {
    name: "Craft Rod",
    key: nil,
    category: "Item Creation",
    prerequisites: "Caster level 9th",
    description: "You can create any rod whose prerequisites you meet. Crafting a rod takes one day for each 1,000 gp in its base price. To craft a rod, you must spend 1/25 of its base price in XP and use up raw materials costing one-half of its base price.",
    modifiers: []
  },
  {
    name: "Craft Staff",
    key: nil,
    category: "Item Creation",
    prerequisites: "Caster level 12th",
    description: "You can create any staff whose prerequisites you meet. Crafting a staff takes one day for each 1,000 gp in its base price. To craft a staff, you must spend 1/25 of its base price in XP and use up raw materials costing one-half of its base price.",
    modifiers: []
  },
  {
    name: "Craft Wand",
    key: nil,
    category: "Item Creation",
    prerequisites: "Caster level 5th",
    description: "You can create a wand of any 4th-level or lower spell that you know. Crafting a wand takes one day for each 1,000 gp in its base price. The base price of a wand is its caster level × the spell level × 750 gp. To craft a wand, you must spend 1/25 of this base price in XP and use up raw materials costing one-half of this base price.",
    modifiers: []
  },
  {
    name: "Craft Wondrous Item",
    key: nil,
    category: "Item Creation",
    prerequisites: "Caster level 3rd",
    description: "You can create any wondrous item whose prerequisites you meet. Enchanting a wondrous item takes one day for each 1,000 gp in its price. To enchant a wondrous item, you must spend 1/25 of the item's price in XP and use up raw materials costing half of this price.",
    modifiers: []
  },
  {
    name: "Forge Ring",
    key: nil,
    category: "Item Creation",
    prerequisites: "Caster level 12th",
    description: "You can create any ring whose prerequisites you meet. Crafting a ring takes one day for each 1,000 gp in its base price. To craft a ring, you must spend 1/25 of its base price in XP and use up raw materials costing one-half of its base price.",
    modifiers: []
  },
  {
    name: "Scribe Scroll",
    key: nil,
    category: "Item Creation",
    prerequisites: "Caster level 1st",
    description: "You can create a scroll of any spell that you know. Scribing a scroll takes one day for each 1,000 gp in its base price. The base price of a scroll is its spell level × its caster level × 25 gp. To scribe a scroll, you must spend 1/25 of this base price in XP and use up raw materials costing one-half of this base price.",
    modifiers: []
  },

  # ==========================================
  # METAMAGIC FEATS (9)
  # ==========================================
  {
    name: "Empower Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "All variable, numeric effects of an empowered spell are increased by one-half. Saving throws and opposed rolls are not affected, nor are spells without random variables. An empowered spell uses up a spell slot two levels higher than the spell's actual level.",
    modifiers: []
  },
  {
    name: "Enlarge Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "You can alter a spell with a range of close, medium, or long to increase its range by 100%. An enlarged spell with a range of close now has a range of 50 ft. + 5 ft./level, while medium-range spells have a range of 200 ft. + 20 ft./level and long-range spells have a range of 800 ft. + 80 ft./level. An enlarged spell uses up a spell slot one level higher than the spell's actual level.",
    modifiers: []
  },
  {
    name: "Extend Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "An extended spell lasts twice as long as normal. A spell with a duration of concentration, instantaneous, or permanent is not affected by this feat. An extended spell uses up a spell slot one level higher than the spell's actual level.",
    modifiers: []
  },
  {
    name: "Heighten Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "A heightened spell has a higher spell level than normal (up to a maximum of 9th level). Unlike other metamagic feats, Heighten Spell actually increases the effective level of the spell that it modifies. All effects dependent on spell level (such as saving throw DCs and ability to penetrate a lesser globe of invulnerability) are calculated according to the heightened level.",
    modifiers: []
  },
  {
    name: "Maximize Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "All variable, numeric effects of a spell modified by this feat are maximized. Saving throws and opposed rolls are not affected, nor are spells without random variables. A maximized spell uses up a spell slot three levels higher than the spell's actual level.",
    modifiers: []
  },
  {
    name: "Quicken Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "Casting a quickened spell is a swift action. You can perform another action, even casting another spell, in the same round as you cast a quickened spell. You may cast only one quickened spell per round. A spell whose casting time is more than 1 full round action cannot be quickened. A quickened spell uses up a spell slot four levels higher than the spell's actual level. Casting a quickened spell doesn't provoke an attack of opportunity.",
    modifiers: []
  },
  {
    name: "Silent Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "A silent spell can be cast with no verbal components. Spells without verbal components are not affected. A silent spell uses up a spell slot one level higher than the spell's actual level. Bard spells cannot be enhanced by this metamagic feat.",
    modifiers: []
  },
  {
    name: "Still Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "A stilled spell can be cast with no somatic components. Spells without somatic components are not affected. A stilled spell uses up a spell slot one level higher than the spell's actual level.",
    modifiers: []
  },
  {
    name: "Widen Spell",
    key: nil,
    category: "Metamagic",
    prerequisites: nil,
    description: "You can alter a burst, emanation, line, or spread shaped spell to increase its area. Any numeric measurements of the spell's area increase by 100%. A widened spell uses up a spell slot three levels higher than the spell's actual level.",
    modifiers: []
  }
]

core_feats.each do |attrs|
  feat = Feat.find_or_initialize_by(name: attrs[:name])
  feat.update!(attrs)
end

puts "Feats seeded: #{Feat.count}"

# ==========================================
# ASSIGN STARTING FEATS TO PHEARON & AVERY
# ==========================================


if (phearon = Character.find_by(name: "Phearon"))
  phearon_starting_feats = [
    { name: "Weapon Finesse", notes: "Applies Dex to Rapier, Shortsword, and Dagger attacks" },
    { name: "Two-Weapon Fighting", notes: "Reduces dual-wielding penalties" },
    { name: "Improved Initiative", notes: "+4 Initiative bonus" },
    { name: "Dodge", notes: "+1 Dodge bonus to AC" }
  ]

  phearon_starting_feats.each do |entry|
    feat = Feat.find_by!(name: entry[:name])
    cf = phearon.character_feats.find_or_initialize_by(feat: feat)
    cf.update!(notes: entry[:notes])
  end
  puts "Assigned #{phearon.feats.count} starting feats to Phearon."
end

if (avery = Character.find_by(name: "Avery"))
  avery_starting_feats = [
    { name: "Weapon Finesse", notes: "Applies Dex to Rapier, Shortsword, and Dagger attacks" },
    { name: "Two-Weapon Fighting", notes: "Primary dual-wield style" },
    { name: "Improved Two-Weapon Fighting", notes: "Grants extra offhand attack at -5" },
    { name: "Snap Kick", notes: "Bonus unarmed strike during melee attacks" },
    { name: "Dervish Dance", notes: "Unlocks Dervish Dance combat stance (+2 melee attack)" }
  ]

  avery_starting_feats.each do |entry|
    feat = Feat.find_by!(name: entry[:name])
    cf = avery.character_feats.find_or_initialize_by(feat: feat)
    cf.update!(notes: entry[:notes])
  end
  puts "Assigned #{avery.feats.count} starting feats to Avery."
end
