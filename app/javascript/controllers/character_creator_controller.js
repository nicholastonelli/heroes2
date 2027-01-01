// app/javascript/controllers/character_creator_controller.js
import { Controller } from "@hotwired/stimulus"

const POINT_BUY_COSTS = {
    8: 0, 9: 1, 10: 2, 11: 3, 12: 4, 13: 5, 14: 6, 15: 8, 16: 10, 17: 13, 18: 16
}

const STARTING_GOLD_DICE = {
    barbarian: 4, bard: 4, cleric: 5, druid: 2, fighter: 6,
    monk: 5, paladin: 6, ranger: 6, rogue: 5, scout: 5, sorcerer: 3, wizard: 3
}

export default class extends Controller {
    static values = {
        races: Object,
        classes: Object
    }

    static targets = [
        "stepPanel", "stepTab", "prevBtn", "nextBtn", "submitBtn",
        "nameInput", "raceSelect", "classSelect", "pointBuyBudget",
        "abilityInput", "abilityFinal", "abilityMod", "pointsRemaining",
        "skillRow", "skillRankInput", "skillTotal", "skillPointsRemaining",
        "humanBonusFeatSlot", "goldInput",
        "previewName", "previewRaceClass", "previewHp", "previewAc", "previewSpeed",
        "previewBab", "previewSaves", "previewAbilities", "previewTraits", "previewSkills"
    ]

    connect() {
        this.currentStep = 1
        this.showStep(1)
        this.recalculate()
    }

    goToStep(event) {
        const step = Number(event.currentTarget.dataset.step)
        if (step >= 1 && step <= 5) this.showStep(step)
    }

    nextStep() {
        if (this.currentStep < 5) this.showStep(this.currentStep + 1)
    }

    prevStep() {
        if (this.currentStep > 1) this.showStep(this.currentStep - 1)
    }

    showStep(step) {
        this.currentStep = step

        this.stepPanelTargets.forEach((panel) => {
            panel.classList.toggle("hidden", Number(panel.dataset.step) !== step)
        })

        this.stepTabTargets.forEach((tab) => {
            const tabStep = Number(tab.dataset.step)
            const isActive = tabStep === step
            const isDone = tabStep < step
            tab.classList.toggle("bg-gray-900", isActive)
            tab.classList.toggle("text-white", isActive)
            tab.classList.toggle("bg-emerald-50", isDone)
            tab.classList.toggle("text-emerald-800", isDone)
            tab.classList.toggle("border-emerald-300", isDone)
            tab.classList.toggle("bg-white", !isActive && !isDone)
            tab.classList.toggle("text-gray-600", !isActive && !isDone)
        })

        if (this.hasPrevBtnTarget) this.prevBtnTarget.classList.toggle("hidden", step === 1)
        if (this.hasNextBtnTarget) this.nextBtnTarget.classList.toggle("hidden", step === 5)
        if (this.hasSubmitBtnTarget) this.submitBtnTarget.classList.toggle("hidden", step !== 5)
    }

    rollAbilities() {
        const roll4d6DropLowest = () => {
            const rolls = Array.from({ length: 4 }, () => Math.floor(Math.random() * 6) + 1).sort((a, b) => a - b)
            return rolls[1] + rolls[2] + rolls[3]
        }

        this.abilityInputTargets.forEach((input) => {
            input.value = roll4d6DropLowest()
        })
        this.recalculate()
    }

    resetPointBuy() {
        this.abilityInputTargets.forEach((input) => {
            input.value = 10
        })
        this.recalculate()
    }

    rollStartingGold() {
        const cls = this.selectedClass()
        const diceCount = STARTING_GOLD_DICE[cls?.key] || 4
        if (cls?.key === "monk") {
            // Monk starting gold in PHB is 5d4 gp (not x10)
            let sum = 0
            for (let i = 0; i < 5; i++) sum += Math.floor(Math.random() * 4) + 1
            if (this.hasGoldInputTarget) this.goldInputTarget.value = sum
            return
        }

        let total = 0
        for (let i = 0; i < diceCount; i++) {
            total += (Math.floor(Math.random() * 4) + 1) * 10
        }
        if (this.hasGoldInputTarget) this.goldInputTarget.value = total
    }
    selectedRace() {
        const id = this.hasRaceSelectTarget ? this.raceSelectTarget.value : ""
        return id ? this.racesValue[id] : null
    }

    selectedClass() {
        const id = this.hasClassSelectTarget ? this.classSelectTarget.value : ""
        return id ? this.classesValue[id] : null
    }

    recalculate() {
        const race = this.selectedRace()
        const cls = this.selectedClass()
        const raceMods = race?.modifiers || []

        const racialBonusFor = (stat) =>
            raceMods.filter((m) => m.stat === stat).reduce((sum, m) => sum + (Number(m.value) || 0), 0)

        // 1. Abilities & Point Buy
        const abilities = {}
        const mods = {}
        let pointsSpent = 0
        let outOfPointBuyRange = false

        this.abilityInputTargets.forEach((input) => {
            const stat = input.dataset.stat
            const baseVal = Number(input.value) || 10
            if (baseVal in POINT_BUY_COSTS) {
                pointsSpent += POINT_BUY_COSTS[baseVal]
            } else {
                outOfPointBuyRange = true
            }

            const finalVal = Math.max(1, baseVal + racialBonusFor(stat))
            const mod = Math.floor((finalVal - 10) / 2)
            abilities[stat] = finalVal
            mods[stat] = mod
        })

        const fmtMod = (n) => (n >= 0 ? `+${n}` : `${n}`)

        this.abilityFinalTargets.forEach((el) => {
            const stat = el.dataset.stat
            el.textContent = abilities[stat] ?? 10
        })
        this.abilityModTargets.forEach((el) => {
            const stat = el.dataset.stat
            el.textContent = fmtMod(mods[stat] ?? 0)
        })

        if (this.hasPointsRemainingTarget) {
            const budget = this.hasPointBuyBudgetTarget ? Number(this.pointBuyBudgetTarget.value) : 28
            if (outOfPointBuyRange) {
                this.pointsRemainingTarget.textContent = "Rolled / Custom scores"
                this.pointsRemainingTarget.className = "font-mono text-xs font-bold text-indigo-700"
            } else {
                const left = budget - pointsSpent
                this.pointsRemainingTarget.textContent = `${left} / ${budget} pts remaining`
                this.pointsRemainingTarget.className = `font-mono text-xs font-bold ${left < 0 ? "text-red-600" : "text-emerald-700"}`
            }
        }

        // 2. Human Bonus Feat Slot Toggle
        const isHuman = race?.key === "human"
        if (this.hasHumanBonusFeatSlotTarget) {
            this.humanBonusFeatSlotTarget.classList.toggle("hidden", !isHuman)
        }

        // 3. Skills (Class vs Cross-Class at Level 1: 4x base, max 4 class / 2 cross-class)
        const classSkills = new Set(cls?.class_skills || [])
        const basePerLevel = cls ? Number(cls.skill_points_per_level || 2) : 2
        const level1Pool = Math.max(4, (basePerLevel + (mods.intelligence || 0)) * 4) + (isHuman ? 4 : 0)

        let skillPointsUsed = 0
        const trainedSkills = []

        this.skillRowTargets.forEach((row) => {
            const skillKey = row.dataset.skillKey
            const skillLabel = row.dataset.skillLabel
            const abilStat = row.dataset.ability
            const isClassSkill = classSkills.has(skillKey)

            row.classList.toggle("bg-emerald-50/50", isClassSkill)
            const badge = row.querySelector("[data-class-skill-badge]")
            if (badge) badge.classList.toggle("hidden", !isClassSkill)

            const input = row.querySelector("input")
            const maxRanks = isClassSkill ? 4 : 2
            if (input) {
                input.max = maxRanks
                if (Number(input.value) > maxRanks) input.value = maxRanks
                if (Number(input.value) < 0) input.value = 0
            }

            const ranks = Number(input?.value || 0)
            skillPointsUsed += isClassSkill ? ranks : ranks * 2

            const total = ranks + (mods[abilStat] || 0) + racialBonusFor(skillKey)
            const totalEl = row.querySelector("[data-skill-total]")
            if (totalEl) totalEl.textContent = fmtMod(total)

            if (ranks > 0) trainedSkills.push(`${skillLabel} ${fmtMod(total)}`)
        })

        if (this.hasSkillPointsRemainingTarget) {
            const skillsLeft = level1Pool - skillPointsUsed
            this.skillPointsRemainingTarget.textContent = `${skillsLeft} / ${level1Pool} skill pts remaining`
            this.skillPointsRemainingTarget.className = `font-mono text-xs font-bold ${skillsLeft < 0 ? "text-red-600" : "text-emerald-700"}`
        }

        // 4. Live Character Card Preview
        const charName = (this.hasNameInputTarget && this.nameInputTarget.value.trim()) || "Unnamed Hero"
        if (this.hasPreviewNameTarget) this.previewNameTarget.textContent = charName

        const raceLabel = race ? `${race.size} ${race.creature_type}` : "Medium Humanoid"
        const classLabel = cls ? `${cls.name} 1` : "No Class Selected"
        if (this.hasPreviewRaceClassTarget) this.previewRaceClassTarget.textContent = `${raceLabel} • ${classLabel}`

        const hitDie = cls ? Number(cls.hit_die || 8) : 8
        const hp = Math.max(1, hitDie + (mods.constitution || 0))
        if (this.hasPreviewHpTarget) this.previewHpTarget.textContent = `1d${hitDie} ${fmtMod(mods.constitution || 0)} (${hp} HP)`

        const sizeMod = Number(race?.size_mod || 0)
        const ac = 10 + (mods.dexterity || 0) + sizeMod
        const flatAc = 10 + Math.min(0, mods.dexterity || 0) + sizeMod
        if (this.hasPreviewAcTarget) this.previewAcTarget.textContent = `${ac}, touch ${ac}, flat-footed ${flatAc}`

        if (this.hasPreviewSpeedTarget) this.previewSpeedTarget.textContent = `${race?.base_speed || 30} ft.`

        const bab = cls?.bab_progression === "full" ? 1 : 0
        if (this.hasPreviewBabTarget) this.previewBabTarget.textContent = fmtMod(bab)

        const fort = (cls?.fort_progression === "good" ? 2 : 0) + (mods.constitution || 0) + racialBonusFor("fortitude")
        const ref  = (cls?.ref_progression === "good" ? 2 : 0) + (mods.dexterity || 0) + racialBonusFor("reflex")
        const will = (cls?.will_progression === "good" ? 2 : 0) + (mods.wisdom || 0) + racialBonusFor("will")
        if (this.hasPreviewSavesTarget) {
            this.previewSavesTarget.textContent = `Fort ${fmtMod(fort)}, Ref ${fmtMod(ref)}, Will ${fmtMod(will)}`
        }

        if (this.hasPreviewAbilitiesTarget) {
            this.previewAbilitiesTarget.textContent =
                `Str ${abilities.strength}, Dex ${abilities.dexterity}, Con ${abilities.constitution}, Int ${abilities.intelligence}, Wis ${abilities.wisdom}, Cha ${abilities.charisma}`
        }

        const traits = [
            ...raceMods.filter((m) => m.stat === "specAbil").map((m) => m.value),
            ...(cls?.features || []).filter((f) => Number(f.level) === 1).map((f) => f.name)
        ]
        if (this.hasPreviewTraitsTarget) {
            this.previewTraitsTarget.textContent = traits.length > 0 ? traits.join(", ") : "Select a race and class to preview features"
        }

        if (this.hasPreviewSkillsTarget) {
            this.previewSkillsTarget.textContent = trainedSkills.length > 0 ? trainedSkills.join(", ") : "No skill ranks allocated yet"
        }
    }
}
