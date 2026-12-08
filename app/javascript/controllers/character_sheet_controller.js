// app/javascript/controllers/character_sheet_controller.js
import { Controller } from "@hotwired/stimulus"

const STACKABLE_TYPES = ["dodge", "circumstance", "racial", "untyped"]

export default class extends Controller {
    static values = {
        data: Object,
        itemsCatalog: Object
    }

    static targets = [
        "slotSelect", "featToggle", "name", "results",
        "fullHit", "mainHit", "sideHit", "hideHit", "longHit",
        "sneakDice", "sneakDie", "AC", "bab", "abil",
        "str", "dex", "con", "int", "wis", "cha", "specAbil"
    ]

    connect() {
        if (this.hasNameTarget) {
            this.nameTarget.textContent = this.dataValue.name
        }
        this.sneakDice = 3
        this.sneakDie = "d6"
        this.feats = { twf: false, twff: false, itwff: false, snpk: false, dance: false }
        this.syncTwoHandedLock()
        this.tabulate()
    }

    async equipSlot(event) {
        const select = event.currentTarget
        const slotId = select.dataset.slotId
        const slotName = select.dataset.slotName
        const characterItemId = select.value || null
        const selectedItem = characterItemId ? this.itemsCatalogValue[characterItemId] : null

        // Block equipping a two-handed weapon directly into Offhand
        if (slotName === "Offhand" && selectedItem?.weaponStats?.twoHanded) {
            alert(`${selectedItem.name} is a two-handed weapon and must be equipped in Primary Hand.`)
            select.value = ""
            return
        }

        // Prevent equipping the exact same physical item in two slots
        if (characterItemId) {
            this.slotSelectTargets.forEach((otherSelect) => {
                if (otherSelect !== select && otherSelect.value === characterItemId) {
                    otherSelect.value = ""
                }
            })
        }

        this.tabulate()
        if (slotId) await this.persistSlotChange(slotId, characterItemId)
        if (offhandCleared) {
            const offhandSelect = this.slotSelectTargets.find((s) => s.dataset.slotName === "Offhand")
            if (offhandSelect?.dataset.slotId) {
                await this.persistSlotChange(offhandSelect.dataset.slotId, null)
            }
        }
    }

    syncTwoHandedLock() {
        const primaryWeapon = this.itemInSlot("Primary Hand")
        const offhandSelect = this.slotSelectTargets.find((s) => s.dataset.slotName === "Offhand")
        if (!offhandSelect) return false

        const isTwoHanded = Boolean(primaryWeapon?.weaponStats?.twoHanded)
        let offhandWasCleared = false

        if (isTwoHanded) {
            if (offhandSelect.value !== "") {
                offhandSelect.value = ""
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

        return offhandWasCleared
    }

    toggleFeat(event) {
        const input = event.currentTarget
        const featKey = input.dataset.feat || input.id

        if (input.type === "checkbox") {
            this.feats[featKey] = input.checked
        } else {
            try {
                JSON.parse(input.value).forEach((entry) => {
                    this.feats[entry.value] = entry.power
                })
            } catch (_e) {
                this.feats[featKey] = Boolean(input.value)
            }
        }
        this.tabulate()
    }

    tabulate() {
        const equippedItems = this.currentlyEquippedItems()

        this.strength = Number(this.dataValue.strength) + this.stackedBonus(equippedItems, "strength")
        this.dexterity = Number(this.dataValue.dexterity) + this.stackedBonus(equippedItems, "dexterity")
        this.constitution = Number(this.dataValue.constitution) + this.stackedBonus(equippedItems, "constitution")
        this.intelligence = Number(this.dataValue.intelligence) + this.stackedBonus(equippedItems, "intelligence")
        this.wisdom = Number(this.dataValue.wisdom) + this.stackedBonus(equippedItems, "wisdom")
        this.charisma = Number(this.dataValue.charisma) + this.stackedBonus(equippedItems, "charisma")
        this.bab = Number(this.dataValue.bab)

        this.calculateAbilityMods()
        this.displayAbilityScores()

        this.specAbil = this.collectSpecialAbilities(equippedItems)
        this.specAbilTargets.forEach((t) => (t.textContent = this.specAbil.join(", ")))

        this.updateArmorClass(equippedItems)
        this.updateWeaponsAndAttacks(equippedItems)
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

    updateArmorClass(equippedItems) {
        const maxDexCaps = equippedItems
            .flatMap((item) => item.modifiers || [])
            .filter((m) => m.stat === "maxDex")
            .map((m) => Number(m.value))
        this.maxDex = maxDexCaps.length > 0 ? Math.min(...maxDexCaps) : 100

        this.armorBonus =
            this.stackedBonus(equippedItems, "armor_class", "armor") +
            this.stackedBonus(equippedItems, "armor_class", "armor_enhancement")

        this.shieldBonus =
            this.stackedBonus(equippedItems, "armor_class", "shield") +
            this.stackedBonus(equippedItems, "armor_class", "shield_enhancement")

        this.sizeBonus = this.stackedBonus(equippedItems, "armor_class", "size")
        this.naturalBonus = this.stackedBonus(equippedItems, "armor_class", "natural_armor")
        this.deflectBonus = this.stackedBonus(equippedItems, "armor_class", "deflection")
        this.miscBonus = this.stackedBonusExcludingTypes(
            equippedItems,
            "armor_class",
            ["armor", "armor_enhancement", "shield", "shield_enhancement", "size", "natural_armor", "deflection"]
        )
        this.armorCheckPenalty = this.stackedBonus(equippedItems, "armorCheckPenalty")

        const effectiveDex = this.dexMod < this.maxDex ? this.dexMod : this.maxDex
        this.armorClass = 10 + effectiveDex + this.armorBonus + this.shieldBonus + this.sizeBonus + this.naturalBonus + this.miscBonus + this.deflectBonus

        const acText = `${this.armorClass} ( ${this.sizeBonus === 0 ? "" : ` + ${this.sizeBonus} size`} ${this.armorBonus === 0 ? "" : ` + ${this.armorBonus} armor`} ${this.shieldBonus === 0 ? "" : ` + ${this.shieldBonus} shield`} +${effectiveDex} Dex ${this.naturalBonus === 0 ? "" : ` + ${this.naturalBonus} natural`} ${this.miscBonus === 0 ? "" : ` + ${this.miscBonus} misc`} ${this.deflectBonus === 0 ? "" : ` + ${this.deflectBonus} deflect`}) ${this.armorCheckPenalty === 0 ? "" : ` ${this.armorCheckPenalty} Armor Check Penalty`}`
        this.ACTargets.forEach((t) => (t.textContent = acText))
    }

    updateWeaponsAndAttacks(equippedItems) {
        let babText = `+ ${this.bab}`
        if (this.bab > 5 && this.bab <= 10) babText = `+${this.bab} / +${this.bab - 5}`
        else if (this.bab > 10 && this.bab < 15) babText = `+ ${this.bab} / +${this.bab - 5} / +${this.bab - 10}`
        else if (this.bab > 14) babText = `+ ${this.bab} / +${this.bab - 5} / +${this.bab - 10} / +${this.bab - 15}`
        this.babTargets.forEach((t) => (t.textContent = babText))

        const primaryWeapon = this.itemInSlot("Primary Hand")
        const offhandWeapon = this.itemInSlot("Offhand")
        const hideWeapon = this.itemInSlot("Hidden Weapon")
        const longWeapon = this.itemInSlot("Ranged Weapon")

        const nonWeaponItems = equippedItems.filter((item) => item !== primaryWeapon && item !== offhandWeapon)
        const globalAtkBonus = this.stackedBonus(nonWeaponItems, "attack_roll")
        const globalDmgBonus = this.stackedBonus(nonWeaponItems, "damage_roll")

        const mainEnh = primaryWeapon ? this.stackedBonus([primaryWeapon], "attack_roll") : 0
        const mainDie = primaryWeapon?.weaponStats?.damageDie || "1d4 bludgeoning"
        const mainFin = Boolean(primaryWeapon?.weaponStats?.finesse)

        const sideEnh = offhandWeapon ? this.stackedBonus([offhandWeapon], "attack_roll") : 0
        const sideDie = offhandWeapon?.weaponStats?.damageDie || ""
        const sideFin = Boolean(offhandWeapon?.weaponStats?.finesse)

        const hideEnh = hideWeapon ? this.stackedBonus([hideWeapon], "attack_roll") : 0
        const hideDie = hideWeapon?.weaponStats?.damageDie || ""
        const hideFin = hideWeapon ? Boolean(hideWeapon.weaponStats?.finesse ?? true) : true

        const longEnh = longWeapon ? this.stackedBonus([longWeapon], "attack_roll") : 0
        const longDie = longWeapon?.weaponStats?.damageDie || ""
        const longFin = longWeapon ? Boolean(longWeapon.weaponStats?.finesse ?? true) : true

        const mainAbil = mainFin ? this.dexMod : this.strMod
        const sideAbil = sideFin ? this.dexMod : this.strMod
        const hideAbil = hideFin ? this.dexMod : this.strMod
        const longAbil = longFin ? this.dexMod : this.strMod

        this.mainHitTargets.forEach((t) => (t.textContent = `+${mainAbil + this.bab + mainEnh + globalAtkBonus} melee (${mainDie} + ${this.strMod + mainEnh + globalDmgBonus})`))
        this.sideHitTargets.forEach((t) => (t.textContent = sideDie ? `+${sideAbil + this.bab + sideEnh + globalAtkBonus} melee (${sideDie} + ${this.strMod + sideEnh + globalDmgBonus})` : ""))
        this.hideHitTargets.forEach((t) => (t.textContent = hideDie ? `+${hideAbil + this.bab + hideEnh + globalAtkBonus} melee (${hideDie} + ${this.strMod + hideEnh + globalDmgBonus})` : ""))
        this.longHitTargets.forEach((t) => (t.textContent = longDie ? `+${longAbil + this.bab + longEnh + globalAtkBonus} ranged (${longDie} + ${longEnh + globalDmgBonus})` : ""))

        let OHPenalty = 0
        let MHPenalty = 0
        const snapKickPenalty = this.feats.snpk ? 2 : 0
        const danceBonus = this.feats.dance ? 2 : 0

        if (this.feats.twf && !this.feats.twff) { OHPenalty = 8; MHPenalty = 4 }
        else if (this.feats.twf && this.feats.twff) { OHPenalty = 2; MHPenalty = 2 }

        const mainBon = this.bab + mainEnh + globalAtkBonus + mainAbil - MHPenalty - snapKickPenalty + danceBonus
        const sideBon = this.bab + sideEnh + globalAtkBonus + sideAbil - OHPenalty - snapKickPenalty + danceBonus

        let fullHitText = `+ ${mainBon}`
        if (this.bab > 5 && this.bab <= 10) fullHitText = `+${mainBon} / +${mainBon - 5}`
        else if (this.bab > 10 && this.bab < 15) fullHitText = `+ ${mainBon} / +${mainBon - 5} / +${mainBon - 10}`
        else if (this.bab > 14) fullHitText = `+ ${mainBon} / +${mainBon - 5} / +${mainBon - 10} / +${mainBon - 15}`

        if (this.feats.twf && this.feats.twff && this.feats.itwff) fullHitText += ` + ${sideBon} + ${sideBon - 5} `
        else if (this.feats.twf) fullHitText += ` + ${sideBon} `
        if (this.feats.snpk) fullHitText += ` + ${this.bab + this.strMod + globalAtkBonus - snapKickPenalty} `

        this.fullHitTargets.forEach((t) => (t.textContent = fullHitText))
    }

    currentlyEquippedItems() {
        return this.slotSelectTargets.map((s) => s.value).filter(Boolean).map((id) => this.itemsCatalogValue[id]).filter(Boolean)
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