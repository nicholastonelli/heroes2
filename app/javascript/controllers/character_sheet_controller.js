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
        classFeatures: Array,
        coinWeight: { type: Number, default: 0 },
        encumbrance: { type: Object, default: { tier: "light", max_dex: null, acp: 0 } }
    }

    static targets = [
        "slotSelect", "extraWeaponRow", "sneakRow", "specAbilRow",
        "recordSheetBody", "recordSheetChevron",
        "featsBody", "featsChevron",
        "backpackBody", "backpackChevron", "featToggle", "combatToggle", "name", "results",
        "fullHit", "strikeDetail", "mainHit", "sideHit", "hideHit", "longHit",
        "sneakDice", "sneakDie", "hp", "AC", "bab", "abil",
        "str", "dex", "con", "int", "wis", "cha", "specAbil",
        "saves", "skills", "equippedValue", "assetsBody", "assetsChevron", "vehiclesBody",
        "vehiclesChevron", "npcsBody", "npcsChevron", "featsPayload", "skillsToggle", "enemyControl",
        "classesBody", "classesChevron", "classesPayload", "racePayload"
    ]

    connect() {
        if (this.hasNameTarget) {
            this.nameTarget.textContent = this.dataValue.name
        }

        this.showAllSkills = false
        this.enemy = {
            range: "melee",
            creatureType: "any",
            flatFooted: false,
            flanked: false,
            prone: false,
            inMelee: false
        }
        // Automatically activate permanent combat feats owned by this character
        const ownedKeys = (this.featsValue || []).map((f) => f.key).filter(Boolean)
        this.feats = {
            twf: false,
            fightDef: false,
            totalDef: false,
            dance: false,
            snpk: false,
            pbs: false,
            preciseShot: false,
            impPreciseShot: false,
            rapidShot: false,
            mobility: false,
            powerAtk: 0,
            combatExp: 0,
            twff: ownedKeys.includes("twff"),
            itwff: ownedKeys.includes("itwff"),
            gtwff: ownedKeys.includes("gtwff"),
            twd: ownedKeys.includes("twd"),
            finesse: ownedKeys.includes("finesse")
        }


        this.setupRowVisibilityObserver()
        this.syncTwoHandedLock()
        this.tabulate()
        this.syncConditionalRows()
    }

    toggleAllSkills() {
        this.showAllSkills = !this.showAllSkills
        this.tabulate()
    }

    toggleClasses() {
        if (!this.hasClassesBodyTarget) return

        const isNowHidden = this.classesBodyTarget.classList.toggle("hidden")
        if (this.hasClassesChevronTarget) {
            this.classesChevronTarget.textContent = isNowHidden ? "Show ▼" : "Hide ▲"
        }
    }

    classesPayloadTargetConnected(el) {
        if (!this.feats) return
        try {
            const payload = JSON.parse(el.dataset.classes || "{}")
            this.dataValue = {
                ...this.dataValue,
                level: payload.level ?? this.dataValue.level,
                bab: payload.bab ?? this.dataValue.bab,
                fortitude: payload.fortitude ?? this.dataValue.fortitude,
                reflex: payload.reflex ?? this.dataValue.reflex,
                will: payload.will ?? this.dataValue.will
            }
            this.classFeaturesValue = payload.features || []
            this.tabulate()
            this.syncConditionalRows()
        } catch (e) {
            console.error("Failed to parse classes payload:", e)
        }
    }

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

    toggleFeats() {
        if (!this.hasFeatsBodyTarget) return

        const isNowHidden = this.featsBodyTarget.classList.toggle("hidden")
        if (this.hasFeatsChevronTarget) {
            this.featsChevronTarget.textContent = isNowHidden ? "Show ▼" : "Hide ▲"
        }
    }

    toggleEnemyCondition(event) {
        const input = event.currentTarget
        const key = input.dataset.enemy
        if (!key) return

        this.enemy[key] = input.type === "checkbox" ? input.checked : input.value
        this.tabulate()
    }

    resetEnemyConditions() {
        this.enemy = {
            range: "melee",
            creatureType: "any",
            flatFooted: false,
            flanked: false,
            prone: false,
            inMelee: false
        }

        this.enemyControlTargets.forEach((el) => {
            if (el.type === "checkbox") el.checked = false
            else if (el.dataset.enemy === "range") el.value = "melee"
            else if (el.dataset.enemy === "creatureType") el.value = "any"
        })

        this.tabulate()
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

    featsValueChanged() {
        if (!this.feats) return

        const ownedKeys = (this.featsValue || []).map((f) => f.key).filter(Boolean)
        this.feats.twff = ownedKeys.includes("twff")
        this.feats.itwff = ownedKeys.includes("itwff")
        this.feats.gtwff = ownedKeys.includes("gtwff")
        this.feats.twd = ownedKeys.includes("twd")
        this.feats.finesse = ownedKeys.includes("finesse")
        this.feats.pbs = ownedKeys.includes("pbs")
        this.feats.preciseShot = ownedKeys.includes("preciseShot")
        this.feats.impPreciseShot = ownedKeys.includes("impPreciseShot")

        if (!ownedKeys.includes("powerAtk")) this.feats.powerAtk = 0
        if (!ownedKeys.includes("combatExp")) this.feats.combatExp = 0
        if (!ownedKeys.includes("snpk")) this.feats.snpk = false
        if (!ownedKeys.includes("dance")) this.feats.dance = false
        if (!ownedKeys.includes("pbs")) this.feats.pbs = false
        if (!ownedKeys.includes("rapidShot")) this.feats.rapidShot = false
        if (!ownedKeys.includes("mobility")) this.feats.mobility = false

        this.tabulate()
        this.syncConditionalRows()
    }

    syncCombatControlsFromState() {
        if (!this.feats) return

        this.element.querySelectorAll('[data-action*="character-sheet#toggleFeat"]').forEach((el) => {
            const key = el.dataset.feat || el.id
            if (!key || !(key in this.feats)) return

            if (el.type === "checkbox") {
                el.checked = Boolean(this.feats[key])
            } else if (el.tagName === "SELECT") {
                el.value = String(this.feats[key] || 0)
            }
        })
    }

    racePayloadTargetConnected(el) {
        if (!this.feats) return
        try {
            const payload = JSON.parse(el.dataset.race || "{}")
            this.dataValue = {
                ...this.dataValue,
                size_mod: payload.size_mod ?? 0,
                grapple_size_mod: payload.grapple_size_mod ?? 0,
                hide_size_mod: payload.hide_size_mod ?? 0,
                racial_modifiers: payload.racial_modifiers || []
            }
            this.tabulate()
            this.syncConditionalRows()
        } catch (e) {
            console.error("Failed to parse race payload:", e)
        }
    }

    weaponMasteryBonus(weaponItem) {
        const candidates = [
            weaponItem?.baseName,
            weaponItem?.name,
            !weaponItem ? "Unarmed Strike" : null
        ]
            .filter(Boolean)
            .map((s) => s.toLowerCase())

        let attackBonus = 0
        let damageBonus = 0

        const masteryKeys = ["wpnFocus", "gtWpnFocus", "wpnSpec", "gtWpnSpec"]
        const matchingFeats = (this.featsValue || []).filter((f) => masteryKeys.includes(f.key))

        matchingFeats.forEach((f) => {
            const rawNote = (f.notes || "").replace(/^[^:]+:\s*/, "").trim().toLowerCase()
            if (!rawNote) return

            const matchesWeapon = candidates.some((wName) => wName.includes(rawNote) || rawNote.includes(wName))
            if (!matchesWeapon) return

            if (f.key === "wpnFocus" || f.key === "gtWpnFocus") {
                attackBonus += 1
            } else if (f.key === "wpnSpec" || f.key === "gtWpnSpec") {
                damageBonus += 2
            }
        })

        return { attackBonus, damageBonus }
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

    featsPayloadTargetConnected(el) {
        if (!this.feats) return
        try {
            this.featsValue = JSON.parse(el.dataset.feats || "[]")
        } catch (e) {
            console.error("Failed to parse feats payload:", e)
        }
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
        const classFeatureSource = {
            name: "Class Features",
            modifiers: (this.classFeaturesValue || []).filter((f) => f.stat && f.stat !== "favored_enemy")
        }
        const raceSource = {
            name: "Racial Traits",
            modifiers: this.dataValue.racial_modifiers || []
        }

        const activeItems = [...equippedItems, ...slotlessItems, ...passiveFeats, classFeatureSource, raceSource]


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

        if (this.hasHpTarget) {
            const baseConMod = Math.floor((Number(this.dataValue.constitution) - 10) / 2)
            const conHpDiff = (this.conMod - baseConMod) * Number(this.dataValue.level || 0)
            const bonusHp = this.stackedBonus(activeItems, "hp")
            const totalHp = Number(this.dataValue.health || 0) + conHpDiff + bonusHp
            this.hpTargets.forEach((t) => (t.textContent = totalHp))
        }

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

    skillFocusBonus(skillDef) {
        const normalize = (str) => String(str || "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim()
        const targetKey = normalize(skillDef.key)
        const targetLabel = normalize(skillDef.label)

        return (this.featsValue || [])
            .filter((f) => f.key === "skillFocus")
            .reduce((bonus, f) => {
                const rawNote = (f.notes || "").replace(/^[^:]+:\s*/, "")
                const noteNorm = normalize(rawNote)
                if (!noteNorm) return bonus

                const matches = noteNorm === targetKey || noteNorm === targetLabel || targetLabel.includes(noteNorm)
                return matches ? bonus + 3 : bonus
            }, 0)
    }

    updateSkills(activeItems) {
        const acp = this.armorCheckPenalty || 0
        const chaCheckBonus = this.stackedBonus(activeItems, "charisma_checks")
        const ranksMap = this.dataValue.skill_ranks || {}

        const skillDefs = [
            { key: "appraise", label: "Appraise", mod: this.intMod, acpFactor: 0 },
            { key: "balance", label: "Balance", mod: this.dexMod, acpFactor: 1 },
            { key: "bluff", label: "Bluff", mod: this.chaMod + chaCheckBonus, acpFactor: 0 },
            { key: "climb", label: "Climb", mod: this.strMod, acpFactor: 1 },
            { key: "concentration", label: "Concentration", mod: this.conMod, acpFactor: 0 },
            { key: "craft", label: "Craft", mod: this.intMod, acpFactor: 0 },
            { key: "decipher_script", label: "Decipher Script", mod: this.intMod, acpFactor: 0 },
            { key: "diplomacy", label: "Diplomacy", mod: this.chaMod + chaCheckBonus, acpFactor: 0 },
            { key: "disable_device", label: "Disable Device", mod: this.intMod, acpFactor: 0 },
            { key: "disguise", label: "Disguise", mod: this.chaMod + chaCheckBonus, acpFactor: 0 },
            { key: "escape_artist", label: "Escape Artist", mod: this.dexMod, acpFactor: 1 },
            { key: "forgery", label: "Forgery", mod: this.intMod, acpFactor: 0 },
            { key: "gather_information", label: "Gather Information", mod: this.chaMod + chaCheckBonus, acpFactor: 0 },
            { key: "handle_animal", label: "Handle Animal", mod: this.chaMod + chaCheckBonus, acpFactor: 0 },
            { key: "heal", label: "Heal", mod: this.wisMod, acpFactor: 0 },
            { key: "hide", label: "Hide", mod: this.dexMod, acpFactor: 1 },
            { key: "intimidate", label: "Intimidate", mod: this.chaMod + chaCheckBonus, acpFactor: 0 },
            { key: "jump", label: "Jump", mod: this.strMod, acpFactor: 1 },
            { key: "knowledge_arcana", label: "Knowledge (Arcana)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_architecture", label: "Knowledge (Architecture & Engineering)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_dungeoneering", label: "Knowledge (Dungeoneering)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_geography", label: "Knowledge (Geography)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_history", label: "Knowledge (History)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_local", label: "Knowledge (Local)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_nature", label: "Knowledge (Nature)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_nobility", label: "Knowledge (Nobility & Royalty)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_religion", label: "Knowledge (Religion)", mod: this.intMod, acpFactor: 0 },
            { key: "knowledge_planes", label: "Knowledge (The Planes)", mod: this.intMod, acpFactor: 0 },
            { key: "listen", label: "Listen", mod: this.wisMod, acpFactor: 0 },
            { key: "move_silently", label: "Move Silently", mod: this.dexMod, acpFactor: 1 },
            { key: "open_lock", label: "Open Lock", mod: this.dexMod, acpFactor: 0 },
            { key: "perform", label: "Perform", mod: this.chaMod + chaCheckBonus, acpFactor: 0 },
            { key: "profession", label: "Profession", mod: this.wisMod, acpFactor: 0 },
            { key: "ride", label: "Ride", mod: this.dexMod, acpFactor: 0 },
            { key: "search", label: "Search", mod: this.intMod, acpFactor: 0 },
            { key: "sense_motive", label: "Sense Motive", mod: this.wisMod, acpFactor: 0 },
            { key: "sleight_of_hand", label: "Sleight of Hand", mod: this.dexMod, acpFactor: 1 },
            { key: "speak_language", label: "Speak Language", mod: 0, acpFactor: 0 },
            { key: "spellcraft", label: "Spellcraft", mod: this.intMod, acpFactor: 0 },
            { key: "spot", label: "Spot", mod: this.wisMod, acpFactor: 0 },
            { key: "survival", label: "Survival", mod: this.wisMod, acpFactor: 0 },
            { key: "swim", label: "Swim", mod: this.strMod, acpFactor: 2 },
            { key: "tumble", label: "Tumble", mod: this.dexMod, acpFactor: 1 },
            { key: "use_magic_device", label: "Use Magic Device", mod: this.chaMod + chaCheckBonus, acpFactor: 0 },
            { key: "use_rope", label: "Use Rope", mod: this.dexMod, acpFactor: 0 }
        ]

        const hideSizeMod = Number(this.dataValue.hide_size_mod || 0)

        const calculated = skillDefs.map((s) => {
            const ranks = Number(ranksMap[s.key] || 0)
            const gearBonus = this.stackedBonus(activeItems, s.key)
            const focusBonus = this.skillFocusBonus(s)
            const sizeSkillMod = s.key === "hide" ? hideSizeMod : 0
            const total = ranks + s.mod + gearBonus + focusBonus + sizeSkillMod + (acp * s.acpFactor)
            return { ...s, ranks, total }
        })

        const visibleSkills = this.showAllSkills
            ? calculated
            : [...calculated]
                .sort((a, b) => (b.total - a.total) || (b.ranks - a.ranks) || a.label.localeCompare(b.label))
                .slice(0, 3)

        const fmt = (n) => (n >= 0 ? `+${n}` : `${n}`)
        const skillsText = visibleSkills
            .map((s) => `${s.label} ${fmt(s.total)}`)
            .join(", ")

        this.skillsTargets.forEach((t) => (t.textContent = skillsText))

        if (this.hasSkillsToggleTarget) {
            const btnLabel = this.showAllSkills ? "Show top 3" : `Show all (${calculated.length})`
            this.skillsToggleTargets.forEach((btn) => (btn.textContent = btnLabel))
        }
    }

    ACTargetConnected() {
        if (!this.feats) return
        this.syncRaceFromCard()
        this.tabulate()
        this.syncConditionalRows()
    }

    syncRaceFromCard() {
        const cardEl = this.element.querySelector("#characterCard")
        if (!cardEl?.dataset.racePayload) return

        try {
            const payload = JSON.parse(cardEl.dataset.racePayload)
            this.dataValue = {
                ...this.dataValue,
                size_mod: payload.size_mod ?? 0,
                grapple_size_mod: payload.grapple_size_mod ?? 0,
                hide_size_mod: payload.hide_size_mod ?? 0,
                racial_modifiers: payload.racial_modifiers || []
            }
        } catch (e) {
            console.error("Failed to parse card race payload:", e)
        }
    }

    slotSelectTargetConnected() {
        if (!this.feats) return

        clearTimeout(this._slotSwapTimer)
        this._slotSwapTimer = setTimeout(() => {
            const anyExtraChecked = Array.from(
                this.element.querySelectorAll('input[data-action*="character-sheet#toggleExtraWeapons"]')
            ).some((cb) => cb.checked)

            if (anyExtraChecked) {
                this.element
                    .querySelectorAll('input[data-action*="character-sheet#toggleExtraWeapons"]')
                    .forEach((cb) => (cb.checked = true))
                this.extraWeaponRowTargets.forEach((row) => row.classList.remove("hidden"))
            }

            this.syncCombatControlsFromState()
            this.syncTwoHandedLock()
            this.tabulate()
            this.syncConditionalRows()
        }, 0)
    }
    updateGearValue(equippedItems) {
        if (!this.hasEquippedValueTarget) return

        const totalGp = equippedItems.reduce((sum, item) => sum + (Number(item.totalCost) || 0), 0)
        const formatted = Number.isInteger(totalGp)
            ? `${totalGp.toLocaleString("en-US")} gp`
            : `${totalGp.toLocaleString("en-US", { minimumFractionDigits: 2, maximumFractionDigits: 2 })} gp`

        this.equippedValueTargets.forEach((t) => (t.textContent = formatted))
    }

    equippedValueTargetConnected() {
        if (!this.feats) return
        this.updateGearValue(this.currentlyEquippedItems())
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
        const bodyItem = this.itemInSlot("Body")
        const offhandItem = this.itemInSlot("Offhand")
        const primaryItem = this.itemInSlot("Primary Hand")

        // Base armor bonus + enhancement bonus from Body slot
        const bodyArmorBonus = bodyItem?.armorStats
            ? Number(bodyItem.armorStats.acBonus || 0) + Number(bodyItem.armorStats.enhancement || 0)
            : 0
        const armorBonus = Math.max(bodyArmorBonus, this.stackedBonus(activeItems, "armor"))

        // Physical shield bonus from Offhand (if it's a shield) vs Two-Weapon Defense shield bonus
        const offhandShieldBonus = offhandItem?.armorStats
            ? Number(offhandItem.armorStats.acBonus || 0) + Number(offhandItem.armorStats.enhancement || 0)
            : 0

        const isDualWieldingWeapons = Boolean(primaryItem?.weaponStats && offhandItem?.weaponStats)
        const twdShieldBonus = (this.feats.twd && isDualWieldingWeapons)
            ? ((this.feats.fightDef || this.feats.totalDef) ? 2 : 1)
            : 0

        const shieldBonus = Math.max(offhandShieldBonus, this.stackedBonus(activeItems, "shield"), twdShieldBonus)

        // Max Dex cap from armor and encumbrance
        const encMaxDex = this.encumbranceValue?.maxDex ?? Infinity
        const armorMaxDex = bodyItem?.armorStats?.maxDex ?? Infinity
        const effectiveMaxDex = Math.min(encMaxDex, armorMaxDex)
        const effectiveDexMod = Math.min(this.dexMod, effectiveMaxDex)

        // Other D&D 3.5 AC components
        const naturalArmor = this.stackedBonus(activeItems, "natural_armor")
        const deflection = this.stackedBonus(activeItems, "deflection")
        const sizeMod = Number(this.dataValue.size_mod || 0)

        // Dodge bonuses stack (feats, items, Combat Expertise, Fight Defensively / Total Defense)
        const passiveDodge = this.stackedBonus(activeItems, "armor_class", "dodge")
        const stanceDodge =
            (this.feats.totalDef ? 4 : this.feats.fightDef ? 2 : 0) +
            Number(this.feats.combatExp || 0) +
            (this.feats.mobility ? 4 : 0)
        const totalDodge = passiveDodge + stanceDodge

        const miscUntyped = this.stackedBonus(activeItems, "armor_class", "untyped")

        // D&D 3.5 AC formulas
        const totalAC = 10 + armorBonus + shieldBonus + effectiveDexMod + sizeMod + naturalArmor + deflection + totalDodge + miscUntyped
        const touchAC = 10 + effectiveDexMod + sizeMod + deflection + totalDodge + miscUntyped
        const flatFootedDex = effectiveDexMod < 0 ? effectiveDexMod : 0
        const flatFootedAC = 10 + armorBonus + shieldBonus + flatFootedDex + sizeMod + naturalArmor + deflection + miscUntyped

        this.ACTargets.forEach((t) => {
            t.textContent = `${totalAC}, touch ${touchAC}, flat-footed ${flatFootedAC}`
        })
    }

    //
    updateWeaponsAndAttacks(activeItems) {
        const fmtMod = (n) => (n >= 0 ? `+${n}` : `${n}`)
        let babText = fmtMod(this.bab)
        if (this.bab > 5 && this.bab <= 10) babText = `${fmtMod(this.bab)} / ${fmtMod(this.bab - 5)}`
        else if (this.bab > 10 && this.bab < 15) babText = `${fmtMod(this.bab)} / ${fmtMod(this.bab - 5)} / ${fmtMod(this.bab - 10)}`
        else if (this.bab > 14) babText = `${fmtMod(this.bab)} / ${fmtMod(this.bab - 5)} / ${fmtMod(this.bab - 10)} / ${fmtMod(this.bab - 15)}`

        const sizeGrappleMod = Number(this.dataValue.grapple_size_mod || 0)
        const grappleTotal = this.bab + this.strMod + sizeGrappleMod + this.stackedBonus(activeItems, "grapple")
        this.babTargets.forEach((t) => (t.textContent = `${babText} ( Grapple ${fmtMod(grappleTotal)} )`))

        if (this.feats.totalDef) {
            const noAtkMsg = "Cannot attack (Total Defense)"
            this.mainHitTargets.forEach((t) => (t.textContent = noAtkMsg))
            this.fullHitTargets.forEach((t) => (t.textContent = noAtkMsg))
            this.sideHitTargets.forEach((t) => (t.textContent = ""))
            this.hideHitTargets.forEach((t) => (t.textContent = ""))
            this.longHitTargets.forEach((t) => (t.textContent = ""))
            if (this.hasStrikeDetailTarget) {
                this.strikeDetailTargets.forEach((t) => {
                    t.innerHTML = ""
                    t.classList.add("hidden")
                })
            }
            return
        }

        const fightDefPenalty = this.feats.fightDef ? 4 : 0
        const powerAtkPts = Number(this.feats.powerAtk) || 0
        const combatExpPts = Number(this.feats.combatExp) || 0
        const snapKickPenalty = this.feats.snpk ? 2 : 0
        const danceBonus = this.feats.dance ? 2 : 0
        const rapidShotPenalty = this.feats.rapidShot ? 2 : 0

        const primaryWeapon = this.itemInSlot("Primary Hand")
        const offhandWeapon = this.itemInSlot("Offhand")
        const sideWeapon = this.itemInSlot("Side Weapon")
        const hideWeapon = this.itemInSlot("Hidden Weapon")
        const longWeapon = this.itemInSlot("Long Weapon")

        const isWeaponItem = (item) => Boolean(item?.weaponStats || item?.slotCategory === "weapon")
        const nonWeaponItems = activeItems.filter((item) => !isWeaponItem(item))
        const sizeAtkMod = Number(this.dataValue.size_mod || 0)
        const globalAtkBonus = this.stackedBonus(nonWeaponItems, "attack_roll") + sizeAtkMod
        const globalDmgBonus = this.stackedBonus(nonWeaponItems, "damage_roll")

        const escapeAttr = (str) => String(str).replace(/&/g, "&amp;").replace(/"/g, "&quot;").replace(/</g, "&lt;")

        const renderStrikeBtn = ({ label, tooltip, damage }) => {
            const escapedTooltip = escapeAttr(tooltip)
            const escapedDamage = escapeAttr(damage)
            return `<button type="button" title="${escapedTooltip}" data-detail="${escapedTooltip}" data-damage="${escapedDamage}" data-action="click->character-sheet#showStrikeDetail" class="cursor-pointer underline decoration-dotted decoration-gray-400 hover:bg-amber-100 active:bg-amber-200 rounded px-1 py-0.5 transition-colors text-left">${label}</button>`
        }

        const evaluateWeapon = (weapon, fallbackName, { allowUnarmed = false, isOffhand = false } = {}) => {
            const die = weapon?.weaponStats?.damageDie || (allowUnarmed ? "1d4 bludgeoning" : "")
            if (!die) return null

            const name = weapon?.name || fallbackName
            const isRanged = Boolean(weapon?.weaponStats?.ranged)
            const isTwoHanded = Boolean(weapon?.weaponStats?.twoHanded)
            const isFinessable = Boolean(weapon?.weaponStats?.finesse)
            const enh = weapon ? this.stackedBonus([weapon], "attack_roll") : 0
            const mastery = this.weaponMasteryBonus(weapon)
            const extras = [...(weapon?.weaponStats?.extraDamage || [])]

            // Enemy & Target Condition Modifiers
            const targetType = this.enemy?.creatureType || "any"
            const pbsApplies = isRanged && this.feats.pbs && this.enemy?.range === "pbs"
            const pbsBonus = pbsApplies ? 1 : 0
            const firingIntoMeleePenalty = (isRanged && this.enemy?.inMelee && !this.feats.preciseShot) ? 4 : 0
            const flankingBonus = (!isRanged && this.enemy?.flanked) ? 2 : 0
            const proneMod = this.enemy?.prone ? (isRanged ? -4 : 4) : 0

            // Creature-type specific bonuses (e.g., Bane weapons or Favored Enemy)
            let typeAtkBonus = 0
            let typeDmgBonus = 0
            if (targetType !== "any") {
                const typeSources = weapon ? [weapon, ...nonWeaponItems] : nonWeaponItems
                typeAtkBonus = this.stackedBonus(typeSources, `attack_vs_${targetType}`)
                typeDmgBonus = this.stackedBonus(typeSources, `damage_vs_${targetType}`)

                const favoredBonus = (this.classFeaturesValue || [])
                    .filter((f) => f.stat === "favored_enemy" && String(f.creature_type || "").toLowerCase() === targetType)
                    .reduce((sum, f) => sum + (Number(f.value) || 0), 0)
                typeDmgBonus += favoredBonus

                const baneMods = (weapon?.modifiers || []).filter(
                    (m) => m.stat === "bane" && String(m.value || "").toLowerCase() === targetType
                )
                if (baneMods.length > 0) {
                    typeAtkBonus += 2
                    extras.push("+2d6 bane")
                }
            }

            const extraStr = extras.length > 0 ? ` ${extras.join(" ")}` : ""

            let atkTotal
            let dmgTotal

            if (isRanged) {
                atkTotal =
                    this.dexMod +
                    this.bab +
                    enh +
                    globalAtkBonus +
                    mastery.attackBonus +
                    pbsBonus +
                    typeAtkBonus +
                    proneMod -
                    fightDefPenalty -
                    combatExpPts -
                    rapidShotPenalty -
                    firingIntoMeleePenalty

                dmgTotal = enh + globalDmgBonus + mastery.damageBonus + pbsBonus + typeDmgBonus
            } else {
                const abilMod = (isFinessable && this.feats.finesse) ? Math.max(this.strMod, this.dexMod) : this.strMod
                const strDmg = isOffhand
                    ? (this.strMod > 0 ? Math.floor(this.strMod * 0.5) : this.strMod)
                    : (isTwoHanded ? Math.floor(this.strMod * 1.5) : this.strMod)

                let powerDmg = 0
                if (powerAtkPts > 0 && weapon && weapon.name !== "Unarmed Strike") {
                    if (isTwoHanded && !isOffhand) powerDmg = powerAtkPts * 2
                    else if (!isFinessable) powerDmg = powerAtkPts
                }

                atkTotal =
                    abilMod +
                    this.bab +
                    enh +
                    globalAtkBonus +
                    mastery.attackBonus +
                    danceBonus +
                    flankingBonus +
                    typeAtkBonus +
                    proneMod -
                    fightDefPenalty -
                    powerAtkPts -
                    combatExpPts -
                    snapKickPenalty

                dmgTotal = strDmg + enh + globalDmgBonus + powerDmg + mastery.damageBonus + typeDmgBonus
            }

            const dmgStr = `${die} ${fmtMod(dmgTotal)}${extraStr}`
            return { name, isRanged, isTwoHanded, atkTotal, dmgStr }
        }

        const renderSlotRow = (targets, evalData, slotLabel) => {
            targets.forEach((t) => {
                if (!evalData) {
                    t.innerHTML = ""
                    return
                }

                const modeLabel = evalData.isRanged ? "ranged" : "melee"
                const numAttacks = this.bab > 14 ? 4 : this.bab > 10 ? 3 : this.bab > 5 ? 2 : 1

                if (evalData.isRanged && this.feats.rapidShot) {
                    const strikes = [
                        { bonus: evalData.atkTotal, separator: "", tooltip: `Rapid Shot (${evalData.name}): ${evalData.dmgStr}` }
                    ]
                    for (let i = 0; i < numAttacks; i++) {
                        strikes.push({
                            bonus: evalData.atkTotal - (i * 5),
                            separator: " / ",
                            tooltip: `${slotLabel} (${evalData.name}): ${evalData.dmgStr}`
                        })
                    }
                    const btns = strikes
                        .map((s) => `${s.separator}${renderStrikeBtn({ label: fmtMod(s.bonus), tooltip: s.tooltip, damage: evalData.dmgStr })}`)
                        .join("")
                    t.innerHTML = `${btns} <span class="text-xs text-gray-600">${modeLabel} (${evalData.dmgStr})</span>`
                } else {
                    t.innerHTML = renderStrikeBtn({
                        label: `${fmtMod(evalData.atkTotal)} ${modeLabel} (${evalData.dmgStr})`,
                        tooltip: `${slotLabel} (${evalData.name}): ${evalData.dmgStr}`,
                        damage: evalData.dmgStr
                    })
                }
            })
        }
        const mainEval = evaluateWeapon(primaryWeapon, "Unarmed Strike", { allowUnarmed: true })
        const offEval = evaluateWeapon(offhandWeapon, "Offhand Weapon", { isOffhand: true })
        const sideEval = evaluateWeapon(sideWeapon, "Side Weapon")
        const hideEval = evaluateWeapon(hideWeapon, "Hidden Weapon")
        const longEval = evaluateWeapon(longWeapon, "Long Weapon")

        renderSlotRow(this.mainHitTargets, mainEval, "Primary Hand")
        renderSlotRow(this.sideHitTargets, sideEval, "Side Weapon")
        renderSlotRow(this.hideHitTargets, hideEval, "Hidden Weapon")
        renderSlotRow(this.longHitTargets, longEval, "Long Weapon")

        // Full Attack Routine (Primary Hand + optional Offhand TWF + optional Snap Kick)
        const activeTwf = this.feats.twf && Boolean(offEval)
        let OHPenalty = 0
        let MHPenalty = 0

        if (activeTwf && !this.feats.twff) {
            OHPenalty = 8
            MHPenalty = 4
        } else if (activeTwf && this.feats.twff) {
            OHPenalty = 2
            MHPenalty = 2
        }

        const strikes = []
        const numMainAttacks = this.bab > 14 ? 4 : this.bab > 10 ? 3 : this.bab > 5 ? 2 : 1

        if (mainEval.isRanged && this.feats.rapidShot) {
            strikes.push({
                bonus: mainEval.atkTotal - MHPenalty,
                separator: "",
                damage: mainEval.dmgStr,
                tooltip: `Rapid Shot (${mainEval.name}): ${mainEval.dmgStr}`
            })
        }

        for (let i = 0; i < numMainAttacks; i++) {
            strikes.push({
                bonus: (mainEval.atkTotal - MHPenalty) - (i * 5),
                separator: strikes.length === 0 ? "" : " / ",
                damage: mainEval.dmgStr,
                tooltip: `Primary Hand (${mainEval.name}): ${mainEval.dmgStr}`
            })
        }

        if (activeTwf && offEval) {
            const sideBon = offEval.atkTotal - OHPenalty
            strikes.push({
                bonus: sideBon,
                separator: " / ",
                damage: offEval.dmgStr,
                tooltip: `Offhand (${offEval.name}): ${offEval.dmgStr}`
            })
            if (this.feats.twff && this.feats.itwff) {
                strikes.push({
                    bonus: sideBon - 5,
                    separator: " / ",
                    damage: offEval.dmgStr,
                    tooltip: `Offhand Iterative (${offEval.name}): ${offEval.dmgStr}`
                })
                if (this.feats.gtwff) {
                    strikes.push({
                        bonus: sideBon - 10,
                        separator: " / ",
                        damage: offEval.dmgStr,
                        tooltip: `Offhand Greater Iterative (${offEval.name}): ${offEval.dmgStr}`
                    })
                }
            }
        }

        if (this.feats.snpk) {
            const unarmedMastery = this.weaponMasteryBonus(null)
            const snapAbil = this.feats.finesse ? Math.max(this.strMod, this.dexMod) : this.strMod
            const snapBon = this.bab + snapAbil + globalAtkBonus + unarmedMastery.attackBonus + danceBonus - fightDefPenalty - powerAtkPts - combatExpPts - snapKickPenalty
            const snapStrDmg = this.strMod > 0 ? Math.floor(this.strMod * 0.5) : this.strMod
            const snapDmgStr = `1d3 bludgeoning ${fmtMod(snapStrDmg + globalDmgBonus + unarmedMastery.damageBonus)}`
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


    //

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
        const select = this.slotSelectTargets.find((s) => s.dataset.slotName === slotName && s.value)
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