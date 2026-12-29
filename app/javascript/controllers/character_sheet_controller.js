// app/javascript/controllers/character_sheet_controller.js
import { Controller } from "@hotwired/stimulus"

const STACKABLE_TYPES = ["dodge", "circumstance", "racial", "untyped"]

export default class extends Controller {
    static values = {
        data: Object,
        itemsCatalog: Object,
        feats: Array,
        coinWeight: { type: Number, default: 0 },
        encumbrance: { type: Object, default: { tier: "light", max_dex: null, acp: 0 } }
    }

    static targets = [
        "slotSelect", "extraWeaponRow", "sneakRow", "specAbilRow",
        "recordSheetBody", "recordSheetChevron",
        "backpackBody", "backpackChevron", "featToggle", "combatToggle", "name", "results",
        "fullHit", "strikeDetail", "mainHit", "sideHit", "hideHit", "longHit",
        "sneakDice", "sneakDie", "AC", "bab", "abil",
        "str", "dex", "con", "int", "wis", "cha", "specAbil",
        "saves", "skills", "equippedValue", "assetsBody", "assetsChevron", "vehiclesBody",
        "vehiclesChevron", "npcsBody", "npcsChevron"
    ]

    toggleExtraWeapons(event) {
        const show = event.currentTarget.checked

        // Sync any twin "Show Side / Hidden / Long Weapons" checkboxes on the page
        this.element
            .querySelectorAll('input[data-action*="character-sheet#toggleExtraWeapons"]')
            .forEach((cb) => (cb.checked = show))

        this.extraWeaponRowTargets.forEach((row) => {
            row.classList.toggle("hidden", !show)
        })
    }

    syncSlotSelectStyling(select) {
        const isEmpty = !select.value
        select.classList.toggle("text-gray-400", isEmpty)
        select.classList.toggle("text-gray-900", !isEmpty)
        select.classList.toggle("font-semibold", !isEmpty)
    }

    toggleVehicles() {
        const isHidden = this.vehiclesBodyTarget.classList.toggle("hidden")
        this.vehiclesChevronTarget.textContent = isHidden ? "Show ▼" : "Hide ▲"
    }

    toggleAssets() {
        const isHidden = this.assetsBodyTarget.classList.toggle("hidden")
        this.assetsChevronTarget.textContent = isHidden ? "Show ▼" : "Hide ▲"
    }

    toggleRecordSheet() {
        if (!this.hasRecordSheetBodyTarget) return

        const isNowHidden = this.recordSheetBodyTarget.classList.toggle("hidden")
        if (this.hasRecordSheetChevronTarget) {
            this.recordSheetChevronTarget.textContent = isNowHidden ? "Show ▼" : "Hide ▲"
        }
    }

    toggleBackpack() {
        if (!this.hasBackpackBodyTarget) return

        const isNowHidden = this.backpackBodyTarget.classList.toggle("hidden")
        if (this.hasBackpackChevronTarget) {
            this.backpackChevronTarget.textContent = isNowHidden ? "Show ▼" : "Hide ▲"
        }
    }

    toggleNpcs() {
        const isHidden = this.npcsBodyTarget.classList.toggle("hidden")
        this.npcsChevronTarget.textContent = isHidden ? "Show ▼" : "Hide ▲"
    }

    showStrikeDetail(event) {
        if (!this.hasStrikeDetailTarget) return

        const btn = event.currentTarget
        const detail = btn.dataset.detail
        const isSameActive = btn.dataset.active === "true"

        this.fullHitTargets.forEach((container) => {
            container.querySelectorAll("button[data-detail]").forEach((b) => {
                b.dataset.active = "false"
                b.classList.remove("bg-amber-200", "font-bold")
            })
        })

        if (isSameActive) {
            this.strikeDetailTargets.forEach((t) => {
                t.textContent = ""
                t.classList.add("hidden")
            })
        } else {
            btn.dataset.active = "true"
            btn.classList.add("bg-amber-200", "font-bold")
            this.strikeDetailTargets.forEach((t) => {
                t.textContent = detail
                t.classList.remove("hidden")
            })
        }
    }

    connect() {
        if (this.hasNameTarget) {
            this.nameTarget.textContent = this.dataValue.name
        }

        // Automatically activate permanent combat feats owned by this character
        const ownedKeys = (this.featsValue || []).map((f) => f.key).filter(Boolean)
        this.feats = {
            twf: false,
            fightDef: false,
            totalDef: false,
            dance: false,
            snpk: false,
            powerAtk: 0,
            combatExp: 0,
            twff: ownedKeys.includes("twff"),
            itwff: ownedKeys.includes("itwff"),
            finesse: ownedKeys.includes("finesse")
        }

        this.setupRowVisibilityObserver()
        this.syncTwoHandedLock()
        this.tabulate()
        this.syncConditionalRows()
    }

    disconnect() {
        if (this.rowObserver) {
            this.rowObserver.disconnect()
        }
    }

    setupRowVisibilityObserver() {
        if (this.rowObserver) this.rowObserver.disconnect()

        this.rowObserver = new MutationObserver(() => {
            this.syncConditionalRows()
        })

        // Observe the characterCard (or root) so both text updates and Turbo partial replacements trigger a sync
        const cardEl = this.element.querySelector("#characterCard") || this.element
        this.rowObserver.observe(cardEl, {
            childList: true,
            subtree: true,
            characterData: true
        })
    }

    syncConditionalRows() {
        const toggleRow = (cellTargets, rowTargets) => {
            if (cellTargets.length === 0) return
            const hasContent = cellTargets.some((cell) => cell.textContent.trim().length > 0)

            if (rowTargets.length > 0) {
                rowTargets.forEach((row) => row.classList.toggle("hidden", !hasContent))
            } else {
                cellTargets.forEach((cell) => cell.closest("tr")?.classList.toggle("hidden", !hasContent))
            }
        }

        toggleRow(this.sneakDiceTargets, this.sneakRowTargets)
        toggleRow(this.specAbilTargets, this.specAbilRowTargets)
    }

    async equipSlot(event) {
        const select = event.currentTarget
        const slotId = select.dataset.slotId
        const slotName = select.dataset.slotName
        const characterItemId = select.value || null
        const selectedItem = characterItemId ? this.itemsCatalogValue[characterItemId] : null

        // 1. Block equipping a two-handed weapon directly into Offhand
        if (slotName === "Offhand" && selectedItem?.weaponStats?.twoHanded) {
            alert(`${selectedItem.name} is a two-handed weapon and must be equipped in Primary Hand.`)
            this.slotSelectTargets
                .filter((s) => s.dataset.slotName === "Offhand")
                .forEach((s) => {
                    s.value = ""
                    this.syncSlotSelectStyling(s)
                })
            return
        }

        // 2. Sync all twin dropdowns representing this exact same slot
        this.slotSelectTargets.forEach((otherSelect) => {
            if (otherSelect.dataset.slotName === slotName) {
                otherSelect.value = characterItemId || ""
                this.syncSlotSelectStyling(otherSelect)
            }
        })

        // 3. Clear any DIFFERENT slot holding the exact same physical item and track its ID
        const clearedSlotIds = new Set()
        if (characterItemId) {
            this.slotSelectTargets.forEach((otherSelect) => {
                if (otherSelect.dataset.slotName !== slotName && otherSelect.value === characterItemId) {
                    otherSelect.value = ""
                    this.syncSlotSelectStyling(otherSelect)
                    if (otherSelect.dataset.slotId) {
                        clearedSlotIds.add(otherSelect.dataset.slotId)
                    }
                }
            })
        }

        // 4. Lock/unlock Offhand if Primary Hand changed to/from a two-handed weapon
        const offhandCleared = this.syncTwoHandedLock()
        if (offhandCleared) {
            const offhandSelect = this.slotSelectTargets.find((s) => s.dataset.slotName === "Offhand")
            if (offhandSelect?.dataset.slotId) {
                clearedSlotIds.add(offhandSelect.dataset.slotId)
            }
        }

        // 5. Recalculate all stats, AC, and attacks immediately
        this.tabulate()

        // 6. Clear emptied slots in Rails FIRST so unique item constraints don't collide
        for (const clearedId of clearedSlotIds) {
            await this.persistSlotChange(clearedId, null)
        }

        // 7. Save the newly equipped slot in Rails
        if (slotId) {
            await this.persistSlotChange(slotId, characterItemId)
        }
    }

    syncTwoHandedLock() {
        const primaryWeapon = this.itemInSlot("Primary Hand")
        const offhandSelects = this.slotSelectTargets.filter((s) => s.dataset.slotName === "Offhand")
        if (offhandSelects.length === 0) return false

        const isTwoHanded = Boolean(primaryWeapon?.weaponStats?.twoHanded)
        let offhandWasCleared = false

        offhandSelects.forEach((offhandSelect) => {
            if (isTwoHanded) {
                if (offhandSelect.value !== "") {
                    offhandSelect.value = ""
                    this.syncSlotSelectStyling(offhandSelect)
                    offhandWasCleared = true
                }
                offhandSelect.disabled = true
                offhandSelect.classList.add("opacity-50", "cursor-not-allowed", "bg-gray-100")
                offhandSelect.title = "Locked while wielding a two-handed weapon"
            } else {
                offhandSelect.disabled = false
                offhandSelect.classList.remove("opacity-50", "cursor-not-allowed", "bg-gray-100")
                offhandSelect.title = ""
            }
        })

        return offhandWasCleared
    }

    toggleFeat(event) {
        const input = event.currentTarget
        const featKey = input.dataset.feat || input.id

        if (input.type === "checkbox") {
            this.feats[featKey] = input.checked

            // Fight Defensively and Total Defense are mutually exclusive standard actions
            if (featKey === "fightDef" && input.checked) {
                this.feats.totalDef = false
                this.combatToggleTargets.forEach((cb) => { if (cb.dataset.feat === "totalDef") cb.checked = false })
            } else if (featKey === "totalDef" && input.checked) {
                this.feats.fightDef = false
                this.combatToggleTargets.forEach((cb) => { if (cb.dataset.feat === "fightDef") cb.checked = false })
            }
        } else if (input.tagName === "SELECT") {
            this.feats[featKey] = Number(input.value) || 0
        }
        this.tabulate()
    }

    tabulate() {
        const equippedItems = this.currentlyEquippedItems()
        const slotlessItems = Object.values(this.itemsCatalogValue).filter((item) => item.slotless)
        const passiveFeats = (this.featsValue || []).filter((f) => (f.modifiers || []).length > 0)
        const activeItems = [...equippedItems, ...slotlessItems, ...passiveFeats]

        this.strength = Number(this.dataValue.strength) + this.stackedBonus(activeItems, "strength")
        this.dexterity = Number(this.dataValue.dexterity) + this.stackedBonus(activeItems, "dexterity")
        this.constitution = Number(this.dataValue.constitution) + this.stackedBonus(activeItems, "constitution")
        this.intelligence = Number(this.dataValue.intelligence) + this.stackedBonus(activeItems, "intelligence")
        this.wisdom = Number(this.dataValue.wisdom) + this.stackedBonus(activeItems, "wisdom")
        this.charisma = Number(this.dataValue.charisma) + this.stackedBonus(activeItems, "charisma")
        this.bab = Number(this.dataValue.bab)

        this.calculateAbilityMods()
        this.displayAbilityScores()

        this.specAbil = this.collectSpecialAbilities(activeItems)
        this.specAbilTargets.forEach((t) => (t.textContent = this.specAbil.join(", ")))

        const baseSneakDice = Number(this.dataValue.sneak_attack_dice || 0)
        const bonusSneakDice = this.stackedBonus(activeItems, "sneak_attack")
        const totalSneakDice = baseSneakDice + bonusSneakDice
        const sneakText = totalSneakDice > 0 ? `+${totalSneakDice}d6` : ""
        this.sneakDiceTargets.forEach((t) => (t.textContent = sneakText))

        this.updateArmorClass(activeItems)
        this.updateSaves(activeItems)
        this.updateSkills(activeItems)
        this.updateWeaponsAndAttacks(activeItems)
        this.updateGearValue(equippedItems)
    }


    updateSaves(activeItems) {
        const baseFort = Number(this.dataValue.fortitude || 0)
        const baseRef = Number(this.dataValue.reflex || 0)
        const baseWill = Number(this.dataValue.will || 0)

        const totalFort = baseFort + this.conMod + this.stackedBonus(activeItems, "fortitude")
        const totalRef = baseRef + this.dexMod + this.stackedBonus(activeItems, "reflex")
        const totalWill = baseWill + this.wisMod + this.stackedBonus(activeItems, "will")

        const fmt = (n) => (n >= 0 ? `+${n}` : `${n}`)
        const savesText = `Fort ${fmt(totalFort)}, Ref ${fmt(totalRef)}, Will ${fmt(totalWill)}`

        this.savesTargets.forEach((t) => (t.textContent = savesText))
    }

    updateSkills(activeItems) {
        const acp = this.armorCheckPenalty || 0
        const chaCheckBonus = this.stackedBonus(activeItems, "charisma_checks")
        const ranksMap = this.dataValue.skill_ranks || {}

        const skillDefs = [
            { key: "climb", label: "Climb", mod: this.strMod, acpFactor: 1 },
            { key: "escape_artist", label: "Escape Artist", mod: this.dexMod, acpFactor: 1 },
            { key: "hide", label: "Hide", mod: this.dexMod, acpFactor: 1 },
            { key: "jump", label: "Jump", mod: this.strMod, acpFactor: 1 },
            { key: "move_silently", label: "Move Silently", mod: this.dexMod, acpFactor: 1 },
            { key: "open_lock", label: "Open Lock", mod: this.dexMod, acpFactor: 0 },
            { key: "search", label: "Search", mod: this.intMod, acpFactor: 0 },
            { key: "spot", label: "Spot", mod: this.wisMod, acpFactor: 0 },
            { key: "survival", label: "Survival", mod: this.wisMod, acpFactor: 0 },
            { key: "swim", label: "Swim", mod: this.strMod, acpFactor: 2 },
            { key: "diplomacy", label: "Diplomacy", mod: this.chaMod + chaCheckBonus, acpFactor: 0 }
        ]

        const fmt = (n) => (n >= 0 ? `+${n}` : `${n}`)
        const skillsText = skillDefs
            .map((s) => {
                const ranks = Number(ranksMap[s.key] || 0)
                const gearBonus = this.stackedBonus(activeItems, s.key)
                const total = ranks + s.mod + gearBonus + (acp * s.acpFactor)
                return `${s.label} ${fmt(total)}`
            })
            .join(", ")

        this.skillsTargets.forEach((t) => (t.textContent = skillsText))
    }

    updateGearValue(equippedItems) {
        if (!this.hasEquippedValueTarget) return

        const totalGp = equippedItems.reduce((sum, item) => sum + (Number(item.totalCost) || 0), 0)
        const formatted = Number.isInteger(totalGp)
            ? `${totalGp.toLocaleString("en-US")} gp`
            : `${totalGp.toLocaleString("en-US", { minimumFractionDigits: 2, maximumFractionDigits: 2 })} gp`

        this.equippedValueTargets.forEach((t) => (t.textContent = formatted))
    }


    calculateAbilityMods() {
        this.strMod = Math.floor((this.strength - 10) / 2)
        this.dexMod = Math.floor((this.dexterity - 10) / 2)
        this.conMod = Math.floor((this.constitution - 10) / 2)
        this.intMod = Math.floor((this.intelligence - 10) / 2)
        this.wisMod = Math.floor((this.wisdom - 10) / 2)
        this.chaMod = Math.floor((this.charisma - 10) / 2)
    }

    displayAbilityScores() {
        this.strTargets.forEach((t) => (t.textContent = `${this.strength} (${this.strMod})`))
        this.dexTargets.forEach((t) => (t.textContent = `${this.dexterity} (${this.dexMod})`))
        this.conTargets.forEach((t) => (t.textContent = `${this.constitution} (${this.conMod})`))
        this.intTargets.forEach((t) => (t.textContent = `${this.intelligence} {${this.intMod}}`))
        this.wisTargets.forEach((t) => (t.textContent = `${this.wisdom} {${this.wisMod}}`))
        this.chaTargets.forEach((t) => (t.textContent = `${this.charisma} {${this.chaMod}}`))
        const abilText = `Str ${this.strength}, Dex ${this.dexterity}, Con ${this.constitution}, Int ${this.intelligence}, Wis ${this.wisdom}, Cha ${this.charisma}`
        this.abilTargets.forEach((t) => (t.textContent = abilText))
    }

    encumbranceValueChanged() {
        if (!this.feats) return
        this.tabulate()
    }


    updateArmorClass(activeItems) {
        const maxDexCaps = activeItems
            .flatMap((item) => item.modifiers || [])
            .filter((m) => m.stat === "maxDex")
            .map((m) => Number(m.value))

        const loadMaxDex = this.encumbranceValue?.max_dex
        if (loadMaxDex !== null && loadMaxDex !== undefined) {
            maxDexCaps.push(Number(loadMaxDex))
        }

        this.maxDex = maxDexCaps.length > 0 ? Math.min(...maxDexCaps) : 100

        this.armorBonus =
            this.stackedBonus(activeItems, "armor_class", "armor") +
            this.stackedBonus(activeItems, "armor_class", "armor_enhancement")

        this.shieldBonus =
            this.stackedBonus(activeItems, "armor_class", "shield") +
            this.stackedBonus(activeItems, "armor_class", "shield_enhancement")

        this.sizeBonus = this.stackedBonus(activeItems, "armor_class", "size")
        this.naturalBonus = this.stackedBonus(activeItems, "armor_class", "natural_armor")
        this.deflectBonus = this.stackedBonus(activeItems, "armor_class", "deflection")

        const tumbleRanks = Number((this.dataValue.skill_ranks || {}).tumble || 0)
        const hasTumbleSynergy = tumbleRanks >= 5
        let stanceDodge = 0
        if (this.feats.totalDef) {
            stanceDodge = hasTumbleSynergy ? 6 : 4
        } else if (this.feats.fightDef) {
            stanceDodge = hasTumbleSynergy ? 3 : 2
        }

        const combatExpDodge = Number(this.feats.combatExp) || 0
        this.miscBonus = this.stackedBonusExcludingTypes(
            activeItems,
            "armor_class",
            ["armor", "armor_enhancement", "shield", "shield_enhancement", "size", "natural_armor", "deflection"]
        ) + stanceDodge + combatExpDodge

        const armorAcp = this.stackedBonus(activeItems, "armorCheckPenalty")
        const loadAcp = Number(this.encumbranceValue?.acp || 0)
        this.armorCheckPenalty = Math.min(armorAcp, loadAcp)

        const effectiveDex = this.dexMod < this.maxDex ? this.dexMod : this.maxDex
        this.armorClass = 10 + effectiveDex + this.armorBonus + this.shieldBonus + this.sizeBonus + this.naturalBonus + this.miscBonus + this.deflectBonus

        const acText = `${this.armorClass} ( ${this.sizeBonus === 0 ? "" : ` + ${this.sizeBonus} size`} ${this.armorBonus === 0 ? "" : ` + ${this.armorBonus} armor`} ${this.shieldBonus === 0 ? "" : ` + ${this.shieldBonus} shield`} +${effectiveDex} Dex ${this.naturalBonus === 0 ? "" : ` + ${this.naturalBonus} natural`} ${this.miscBonus === 0 ? "" : ` + ${this.miscBonus} misc`} ${this.deflectBonus === 0 ? "" : ` + ${this.deflectBonus} deflect`}) ${this.armorCheckPenalty === 0 ? "" : ` ${this.armorCheckPenalty} Armor Check Penalty`}`
        this.ACTargets.forEach((t) => (t.textContent = acText))
    }

    updateWeaponsAndAttacks(activeItems) {
        let babText = `+ ${this.bab}`
        if (this.bab > 5 && this.bab <= 10) babText = `+${this.bab} / +${this.bab - 5}`
        else if (this.bab > 10 && this.bab < 15) babText = `+ ${this.bab} / +${this.bab - 5} / +${this.bab - 10}`
        else if (this.bab > 14) babText = `+ ${this.bab} / +${this.bab - 5} / +${this.bab - 10} / +${this.bab - 15}`
        this.babTargets.forEach((t) => (t.textContent = babText))

        if (this.feats.totalDef) {
            const noAtkMsg = "Cannot attack (Total Defense)"
            this.mainHitTargets.forEach((t) => (t.textContent = noAtkMsg))
            this.fullHitTargets.forEach((t) => (t.textContent = noAtkMsg))
            this.sideHitTargets.forEach((t) => (t.textContent = ""))
            this.hideHitTargets.forEach((t) => (t.textContent = ""))
            this.longHitTargets.forEach((t) => (t.textContent = ""))
            if (this.hasStrikeDetailTarget) {
                this.strikeDetailTargets.forEach((t) => {
                    t.textContent = ""
                    t.classList.add("hidden")
                })
            }
            return
        }

        const fightDefPenalty = this.feats.fightDef ? 4 : 0
        const powerAtkPts = Number(this.feats.powerAtk) || 0
        const combatExpPts = Number(this.feats.combatExp) || 0
        const meleeAtkPenalty = fightDefPenalty + powerAtkPts + combatExpPts
        const rangedAtkPenalty = fightDefPenalty + combatExpPts

        const primaryWeapon = this.itemInSlot("Primary Hand")
        const offhandWeapon = this.itemInSlot("Offhand")
        const sideWeapon = this.itemInSlot("Side Weapon")
        const hideWeapon = this.itemInSlot("Hidden Weapon")
        const longWeapon = this.itemInSlot("Long Weapon")

        const equippedWeapons = [primaryWeapon, offhandWeapon, sideWeapon, hideWeapon, longWeapon].filter(Boolean)
        const nonWeaponItems = activeItems.filter((item) => !equippedWeapons.includes(item))
        const globalAtkBonus = this.stackedBonus(nonWeaponItems, "attack_roll")
        const globalDmgBonus = this.stackedBonus(nonWeaponItems, "damage_roll")

        const mainEnh = primaryWeapon ? this.stackedBonus([primaryWeapon], "attack_roll") : 0
        const mainDie = primaryWeapon?.weaponStats?.damageDie || "1d4 bludgeoning"
        const mainFin = Boolean(primaryWeapon?.weaponStats?.finesse)

        const offEnh = offhandWeapon ? this.stackedBonus([offhandWeapon], "attack_roll") : 0
        const offFin = Boolean(offhandWeapon?.weaponStats?.finesse)

        const sideEnh = sideWeapon ? this.stackedBonus([sideWeapon], "attack_roll") : 0
        const sideDie = sideWeapon?.weaponStats?.damageDie || ""
        const sideFin = Boolean(sideWeapon?.weaponStats?.finesse)

        const hideEnh = hideWeapon ? this.stackedBonus([hideWeapon], "attack_roll") : 0
        const hideDie = hideWeapon?.weaponStats?.damageDie || ""
        const hideFin = hideWeapon ? Boolean(hideWeapon.weaponStats?.finesse ?? true) : true

        const longEnh = longWeapon ? this.stackedBonus([longWeapon], "attack_roll") : 0
        const longDie = longWeapon?.weaponStats?.damageDie || ""
        const longFin = longWeapon ? Boolean(longWeapon.weaponStats?.finesse ?? true) : true

        const mainAbil = mainFin ? this.dexMod : this.strMod
        const offAbil = offFin ? this.dexMod : this.strMod
        const sideAbil = sideFin ? this.dexMod : this.strMod
        const hideAbil = hideFin ? this.dexMod : this.strMod
        const longAbil = longFin ? this.dexMod : this.strMod

        const formatExtra = (weapon) => {
            const extras = weapon?.weaponStats?.extraDamage || []
            return extras.length > 0 ? ` ${extras.join(" ")}` : ""
        }

        const isTwoHandedMelee = Boolean(primaryWeapon?.weaponStats?.twoHanded) && !mainFin
        const mainStrDmg = isTwoHandedMelee ? Math.floor(this.strMod * 1.5) : this.strMod

        const powerAtkDmgFor = (weapon, isTwoHanded) => {
            if (powerAtkPts <= 0) return 0
            if (!weapon || weapon.name === "Unarmed Strike") return powerAtkPts
            if (isTwoHanded) return powerAtkPts * 2
            if (weapon.weaponStats?.finesse) return 0
            return powerAtkPts
        }

        const mainPowerDmg = powerAtkDmgFor(primaryWeapon, isTwoHandedMelee)
        const sidePowerDmg = powerAtkDmgFor(sideWeapon, false)
        const hidePowerDmg = powerAtkDmgFor(hideWeapon, false)
        const offPowerDmg = powerAtkDmgFor(offhandWeapon, false)

        this.mainHitTargets.forEach((t) => {
            t.textContent = `+${mainAbil + this.bab + mainEnh + globalAtkBonus - meleeAtkPenalty} melee (${mainDie} + ${mainStrDmg + mainEnh + globalDmgBonus + mainPowerDmg}${formatExtra(primaryWeapon)})`
        })

        this.sideHitTargets.forEach((t) => {
            t.textContent = sideDie
                ? `+${sideAbil + this.bab + sideEnh + globalAtkBonus - meleeAtkPenalty} melee (${sideDie} + ${this.strMod + sideEnh + globalDmgBonus + sidePowerDmg}${formatExtra(sideWeapon)})`
                : ""
        })

        this.hideHitTargets.forEach((t) => {
            t.textContent = hideDie
                ? `+${hideAbil + this.bab + hideEnh + globalAtkBonus - meleeAtkPenalty} melee (${hideDie} + ${this.strMod + hideEnh + globalDmgBonus + hidePowerDmg}${formatExtra(hideWeapon)})`
                : ""
        })

        this.longHitTargets.forEach((t) => {
            t.textContent = longDie
                ? `+${longAbil + this.bab + longEnh + globalAtkBonus - rangedAtkPenalty} ranged (${longDie} + ${longEnh + globalDmgBonus}${formatExtra(longWeapon)})`
                : ""
        })
        // Full Attack Routine with per-strike hover & tap tooltips
        const offhandIsWeapon = Boolean(offhandWeapon?.weaponStats?.damageDie)
        const activeTwf = this.feats.twf && offhandIsWeapon

        let OHPenalty = 0
        let MHPenalty = 0
        const snapKickPenalty = this.feats.snpk ? 2 : 0
        const danceBonus = this.feats.dance ? 2 : 0

        if (activeTwf && !this.feats.twff) {
            OHPenalty = 8
            MHPenalty = 4
        } else if (activeTwf && this.feats.twff) {
            OHPenalty = 2
            MHPenalty = 2
        }

        const fmtMod = (n) => (n >= 0 ? `+${n}` : `${n}`)
        const escapeAttr = (str) => String(str).replace(/&/g, "&amp;").replace(/"/g, "&quot;").replace(/</g, "&lt;")

        const mainName = primaryWeapon?.name || "Unarmed Strike"
        const mainDmgTotal = mainStrDmg + mainEnh + globalDmgBonus + mainPowerDmg
        const mainDmgStr = `${mainDie} ${fmtMod(mainDmgTotal)}${formatExtra(primaryWeapon)}`

        const offName = offhandWeapon?.name || "Offhand Weapon"
        const offDie = offhandWeapon?.weaponStats?.damageDie || "1d4 bludgeoning"
        const offStrDmg = this.strMod > 0 ? Math.floor(this.strMod * 0.5) : this.strMod
        const offDmgTotal = offStrDmg + offEnh + globalDmgBonus + offPowerDmg
        const offDmgStr = `${offDie} ${fmtMod(offDmgTotal)}${formatExtra(offhandWeapon)}`

        const mainBon = this.bab + mainEnh + globalAtkBonus + mainAbil - MHPenalty - snapKickPenalty - meleeAtkPenalty + danceBonus
        const sideBon = this.bab + offEnh + globalAtkBonus + offAbil - OHPenalty - snapKickPenalty - meleeAtkPenalty + danceBonus

        const strikes = []

        const numMainAttacks = this.bab > 14 ? 4 : this.bab > 10 ? 3 : this.bab > 5 ? 2 : 1
        for (let i = 0; i < numMainAttacks; i++) {
            strikes.push({
                bonus: mainBon - (i * 5),
                separator: i === 0 ? "" : " / ",
                tooltip: `Primary Hand (${mainName}): ${mainDmgStr}`
            })
        }

        if (activeTwf) {
            strikes.push({
                bonus: sideBon,
                separator: " / ",
                tooltip: `Offhand (${offName}): ${offDmgStr}`
            })
            if (this.feats.twff && this.feats.itwff) {
                strikes.push({
                    bonus: sideBon - 5,
                    separator: " / ",
                    tooltip: `Offhand Iterative (${offName}): ${offDmgStr}`
                })
            }
        }

        if (this.feats.snpk) {
            const snapBon = this.bab + this.strMod + globalAtkBonus - snapKickPenalty - meleeAtkPenalty
            const snapDmgStr = `1d3 bludgeoning ${fmtMod(this.strMod + globalDmgBonus + powerAtkPts)}`
            strikes.push({
                bonus: snapBon,
                separator: " / ",
                tooltip: `Snap Kick (Unarmed Strike): ${snapDmgStr}`
            })
        }

        const fullHitHtml = strikes
            .map((s) => {
                const escaped = escapeAttr(s.tooltip)
                return `${s.separator}<button type="button" title="${escaped}" data-detail="${escaped}" data-action="click->character-sheet#showStrikeDetail" class="cursor-pointer underline decoration-dotted decoration-gray-400 hover:bg-amber-100 active:bg-amber-200 rounded px-1 py-0.5 transition-colors">${fmtMod(s.bonus)}</button>`
            })
            .join("")

        this.fullHitTargets.forEach((t) => (t.innerHTML = fullHitHtml))

        if (this.hasStrikeDetailTarget) {
            this.strikeDetailTargets.forEach((t) => {
                t.textContent = ""
                t.classList.add("hidden")
            })
        }
    }


    currentlyEquippedItems() {
        const seenSlots = new Set()
        const items = []

        this.slotSelectTargets.forEach((s) => {
            const key = s.dataset.slotId || s.dataset.slotName
            if (seenSlots.has(key)) return
            seenSlots.add(key)

            if (s.value && this.itemsCatalogValue[s.value]) {
                items.push(this.itemsCatalogValue[s.value])
            }
        })

        return items
    }

    itemInSlot(slotName) {
        const select = this.slotSelectTargets.find((s) => s.dataset.slotName === slotName)
        return select?.value ? this.itemsCatalogValue[select.value] : null
    }

    collectSpecialAbilities(items) {
        return items.flatMap((i) => i.modifiers || []).filter((m) => m.stat === "specAbil").map((m) => m.value)
    }

    stackedBonus(items, statName, onlyType = null) {
        const mods = items.flatMap((i) => i.modifiers || []).filter((m) => m.stat === statName && (onlyType ? m.type === onlyType : true))
        return this.sumByStackingRule(mods)
    }

    stackedBonusExcludingTypes(items, statName, excludedTypes) {
        const mods = items.flatMap((i) => i.modifiers || []).filter((m) => m.stat === statName && !excludedTypes.includes(m.type || "untyped"))
        return this.sumByStackingRule(mods)
    }

    sumByStackingRule(mods) {
        const byType = {}
        mods.forEach((m) => {
            const type = m.type || "untyped"
            if (!byType[type]) byType[type] = []
            byType[type].push(Number(m.value) || 0)
        })
        return Object.entries(byType).reduce((sum, [type, values]) => {
            return sum + (STACKABLE_TYPES.includes(type) ? values.reduce((a, b) => a + b, 0) : Math.max(...values))
        }, 0)
    }

    async persistSlotChange(slotId, characterItemId) {
        const csrfToken = document.querySelector("meta[name='csrf-token']")?.content
        await fetch(`/characters/${this.dataValue.id}/character_slots/${slotId}`, {
            method: "PATCH",
            headers: { "Content-Type": "application/json", "Accept": "application/json", "X-CSRF-Token": csrfToken },
            body: JSON.stringify({ character_slot: { character_item_id: characterItemId } })
        })
    }
}