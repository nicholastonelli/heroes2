// app/javascript/controllers/character_sheet_controller.js
import { Controller } from "@hotwired/stimulus"

const STACKABLE_TYPES = ["dodge", "circumstance", "racial", "untyped"]

const DAMAGE_TYPE_CLASSES = {
    // Physical
    slashing: "text-slate-200",
    piercing: "text-zinc-200",
    bludgeoning: "text-stone-300",

    // Energy
    fire: "text-red-400",
    cold: "text-cyan-300",
    frost: "text-cyan-300",
    electricity: "text-yellow-300",
    shock: "text-yellow-300",
    acid: "text-lime-400",
    sonic: "text-violet-300",

    // Force & Negative / Positive Energy
    force: "text-indigo-300",
    negative: "text-purple-400",
    positive: "text-amber-200",

    // Alignment & Magic
    holy: "text-yellow-200",
    good: "text-yellow-200",
    unholy: "text-rose-400",
    evil: "text-rose-400",
    axiomatic: "text-sky-300",
    lawful: "text-sky-300",
    anarchic: "text-orange-400",
    chaotic: "text-orange-400",

    // Precision & Untyped
    sneak: "text-emerald-300",
    precision: "text-emerald-300",
    nonlethal: "text-pink-300",
    untyped: "text-amber-300"
}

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
        const damageFormula = btn.dataset.damage || ""
        const isSameActive = btn.dataset.active === "true"

        // Clear active state on all strike buttons across Main, Side, Hidden, Long, and Full Attack
        this.element.querySelectorAll("button[data-action*='character-sheet#showStrikeDetail']").forEach((b) => {
            b.dataset.active = "false"
            b.classList.remove("bg-amber-200", "font-bold")
        })

        // Hide all strikeDetail badges across all rows first
        this.strikeDetailTargets.forEach((t) => {
            t.innerHTML = ""
            t.classList.add("hidden")
        })

        if (isSameActive) return

        btn.dataset.active = "true"
        btn.classList.add("bg-amber-200", "font-bold")

        const escapedDetail = detail.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")
        const escapedFormula = damageFormula.replace(/&/g, "&amp;").replace(/"/g, "&quot;")

        const d20ButtonHtml = `
            <span>${escapedDetail}</span>
            <button type="button"
                    data-damage="${escapedFormula}"
                    data-action="click->character-sheet#rollStrikeDamage"
                    title="Roll damage (${escapedFormula})"
                    aria-label="Roll damage"
                    class="ml-1.5 inline-flex items-center justify-center rounded bg-amber-200/80 hover:bg-amber-300 active:scale-95 text-amber-950 p-0.5 transition cursor-pointer">
                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <polygon points="12 2 21 7 21 17 12 22 3 17 3 7 12 2" />
                    <polygon points="12 6.5 17.5 15.5 6.5 15.5 12 6.5" />
                    <line x1="12" y1="2" x2="12" y2="6.5" />
                    <line x1="21" y1="7" x2="17.5" y2="15.5" />
                    <line x1="3" y1="7" x2="6.5" y2="15.5" />
                    <line x1="12" y1="22" x2="17.5" y2="15.5" />
                    <line x1="12" y1="22" x2="6.5" y2="15.5" />
                </svg>
            </button>
            <span data-roll-output class="hidden ml-1.5 rounded bg-gray-900 px-1.5 py-0.5 text-[11px] font-bold text-amber-300"></span>
        `

        // Render inside the strikeDetail target belonging to the clicked row's <td>
        const rowBadge = btn.closest("td")?.querySelector("[data-character-sheet-target='strikeDetail']")
        if (rowBadge) {
            rowBadge.innerHTML = d20ButtonHtml
            rowBadge.classList.remove("hidden")
        }
    }

    rollStrikeDamage(event) {
        event.stopPropagation()
        const btn = event.currentTarget
        const formula = btn.dataset.damage || ""
        const { total, segments } = this.evaluateDamageFormula(formula)

        const outputEl = btn.closest("[data-character-sheet-target='strikeDetail']")?.querySelector("[data-roll-output]")
        if (!outputEl) return

        const escapeHtml = (str) => String(str).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")

        if (segments.length > 0) {
            const coloredSegmentsHtml = segments
                .map((seg) => `<span class="${seg.colorClass}">${escapeHtml(seg.text)}</span>`)
                .join('<span class="text-gray-400">, </span>')

            outputEl.innerHTML = `🎲 ${total} dmg <span class="text-gray-400">(</span>${coloredSegmentsHtml}<span class="text-gray-400">)</span>`
        } else {
            outputEl.textContent = `🎲 ${total} dmg`
        }

        outputEl.classList.remove("hidden")
    }

    evaluateDamageFormula(formula) {
        // Matches:
        // 1. Dice + optional damage type word (e.g. "1d8 slashing", "+1d6 fire", "-1d4")
        // 2. Standalone flat modifier + optional damage type word (e.g. "+9", "-2", "+5 fire")
        const tokenRegex = /([+-]?\s*\d+d\d+)(?:\s+([a-zA-Z]+))?|([+-]\s*\d+)(?!\s*d)(?:\s+([a-zA-Z]+))?/gi

        const typeOrder = []
        const byType = {}
        let primaryType = null

        const ensureBucket = (rawType) => {
            const key = (rawType || primaryType || "untyped").toLowerCase()
            if (!byType[key]) {
                byType[key] = { total: 0, parts: [], hasDice: false }
                typeOrder.push(key)
            }
            return byType[key]
        }

        let match
        while ((match = tokenRegex.exec(formula)) !== null) {
            if (match[1]) {
                const cleaned = match[1].replace(/\s+/g, "")
                const sign = cleaned.startsWith("-") ? -1 : 1
                const [countStr, sidesStr] = cleaned.replace(/^[+-]/, "").split(/d/i)
                const count = Number(countStr) || 1
                const sides = Number(sidesStr) || 1
                const explicitType = match[2]?.toLowerCase() || null

                if (!primaryType && explicitType) {
                    primaryType = explicitType
                }

                const bucket = ensureBucket(explicitType)
                bucket.hasDice = true

                const rolls = []
                for (let i = 0; i < count; i++) {
                    rolls.push(Math.floor(Math.random() * sides) + 1)
                }
                const subtotal = rolls.reduce((a, b) => a + b, 0) * sign
                bucket.total += subtotal

                const rollDetail = rolls.length > 1 ? `${rolls.join("+")}` : `${rolls[0]}`
                bucket.parts.push(sign < 0 ? `-${rollDetail}` : rollDetail)
            } else if (match[3]) {
                const mod = Number(match[3].replace(/\s+/g, "")) || 0
                if (mod === 0) continue

                const explicitType = match[4]?.toLowerCase() || null
                const bucket = ensureBucket(explicitType)
                bucket.total += mod
                bucket.parts.push(mod > 0 ? `+${mod}` : `${mod}`)
            }
        }

        // Enforce D&D 3.5 minimum 1 damage rule on the primary weapon damage bucket
        if (typeOrder.length > 0) {
            const firstBucket = byType[typeOrder[0]]
            if (firstBucket.hasDice && firstBucket.total < 1) {
                firstBucket.total = 1
            }
        }

        const total = typeOrder.reduce((sum, type) => sum + byType[type].total, 0)

        const segments = typeOrder.map((type) => {
            const bucket = byType[type]
            const label = type === "untyped" ? "" : ` ${type}`
            const partsStr = bucket.parts.join(" ")
            return {
                type,
                text: `${bucket.total}${label} [${partsStr}]`,
                colorClass: DAMAGE_TYPE_CLASSES[type] || "text-amber-300"
            }
        })

        return { total, segments }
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

        const renderStrikeBtn = ({ label, tooltip, damage }) => {
            const escapedTooltip = escapeAttr(tooltip)
            const escapedDamage = escapeAttr(damage)
            return `<button type="button" title="${escapedTooltip}" data-detail="${escapedTooltip}" data-damage="${escapedDamage}" data-action="click->character-sheet#showStrikeDetail" class="cursor-pointer underline decoration-dotted decoration-gray-400 hover:bg-amber-100 active:bg-amber-200 rounded px-1 py-0.5 transition-colors text-left">${label}</button>`
        }

        const mainName = primaryWeapon?.name || "Unarmed Strike"
        const mainDmgTotal = mainStrDmg + mainEnh + globalDmgBonus + mainPowerDmg
        const mainDmgStr = `${mainDie} ${fmtMod(mainDmgTotal)}${formatExtra(primaryWeapon)}`
        const mainAtkTotal = mainAbil + this.bab + mainEnh + globalAtkBonus - meleeAtkPenalty

        this.mainHitTargets.forEach((t) => {
            t.innerHTML = renderStrikeBtn({
                label: `${fmtMod(mainAtkTotal)} melee (${mainDie} + ${mainStrDmg + mainEnh + globalDmgBonus + mainPowerDmg}${formatExtra(primaryWeapon)})`,
                tooltip: `Primary Hand (${mainName}): ${mainDmgStr}`,
                damage: mainDmgStr
            })
        })

        const sideName = sideWeapon?.name || "Side Weapon"
        const sideDmgTotal = this.strMod + sideEnh + globalDmgBonus + sidePowerDmg
        const sideDmgStr = sideDie ? `${sideDie} ${fmtMod(sideDmgTotal)}${formatExtra(sideWeapon)}` : ""
        const sideAtkTotal = sideAbil + this.bab + sideEnh + globalAtkBonus - meleeAtkPenalty

        this.sideHitTargets.forEach((t) => {
            t.innerHTML = sideDie
                ? renderStrikeBtn({
                    label: `${fmtMod(sideAtkTotal)} melee (${sideDie} + ${sideDmgTotal}${formatExtra(sideWeapon)})`,
                    tooltip: `Side Weapon (${sideName}): ${sideDmgStr}`,
                    damage: sideDmgStr
                })
                : ""
        })

        const hideName = hideWeapon?.name || "Hidden Weapon"
        const hideDmgTotal = this.strMod + hideEnh + globalDmgBonus + hidePowerDmg
        const hideDmgStr = hideDie ? `${hideDie} ${fmtMod(hideDmgTotal)}${formatExtra(hideWeapon)}` : ""
        const hideAtkTotal = hideAbil + this.bab + hideEnh + globalAtkBonus - meleeAtkPenalty

        this.hideHitTargets.forEach((t) => {
            t.innerHTML = hideDie
                ? renderStrikeBtn({
                    label: `${fmtMod(hideAtkTotal)} melee (${hideDie} + ${hideDmgTotal}${formatExtra(hideWeapon)})`,
                    tooltip: `Hidden Weapon (${hideName}): ${hideDmgStr}`,
                    damage: hideDmgStr
                })
                : ""
        })

        const longName = longWeapon?.name || "Long Weapon"
        const longDmgTotal = longEnh + globalDmgBonus
        const longDmgStr = longDie ? `${longDie} ${fmtMod(longDmgTotal)}${formatExtra(longWeapon)}` : ""
        const longAtkTotal = longAbil + this.bab + longEnh + globalAtkBonus - rangedAtkPenalty

        this.longHitTargets.forEach((t) => {
            t.innerHTML = longDie
                ? renderStrikeBtn({
                    label: `${fmtMod(longAtkTotal)} ranged (${longDie} + ${longDmgTotal}${formatExtra(longWeapon)})`,
                    tooltip: `Long Weapon (${longName}): ${longDmgStr}`,
                    damage: longDmgStr
                })
                : ""
        })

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
                damage: mainDmgStr,
                tooltip: `Primary Hand (${mainName}): ${mainDmgStr}`
            })
        }

        if (activeTwf) {
            strikes.push({
                bonus: sideBon,
                separator: " / ",
                damage: offDmgStr,
                tooltip: `Offhand (${offName}): ${offDmgStr}`
            })
            if (this.feats.twff && this.feats.itwff) {
                strikes.push({
                    bonus: sideBon - 5,
                    separator: " / ",
                    damage: offDmgStr,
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
                damage: snapDmgStr,
                tooltip: `Snap Kick (Unarmed Strike): ${snapDmgStr}`
            })
        }

        const fullHitHtml = strikes
            .map((s) => {
                const escapedTooltip = escapeAttr(s.tooltip)
                const escapedDamage = escapeAttr(s.damage)
                return `${s.separator}<button type="button" title="${escapedTooltip}" data-detail="${escapedTooltip}" data-damage="${escapedDamage}" data-action="click->character-sheet#showStrikeDetail" class="cursor-pointer underline decoration-dotted decoration-gray-400 hover:bg-amber-100 active:bg-amber-200 rounded px-1 py-0.5 transition-colors">${fmtMod(s.bonus)}</button>`
            })
            .join("")

        this.fullHitTargets.forEach((t) => (t.innerHTML = fullHitHtml))

        if (this.hasStrikeDetailTarget) {
            this.strikeDetailTargets.forEach((t) => {
                t.innerHTML = ""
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