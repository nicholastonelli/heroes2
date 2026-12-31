import { Controller } from "@hotwired/stimulus"

const WEATHER_PRESETS = {
  clear:    { label: "Clear",       sailMult: 1.0, rangePenalty: 0,  dice: [4, 6, 100] },
  strong:   { label: "Strong Wind", sailMult: 1.5, rangePenalty: -2, dice: [2, 6, 100] },
  squall:   { label: "Squall",      sailMult: 2.0, rangePenalty: -4, dice: [2, 6, 50]  },
  becalmed: { label: "Becalmed",    sailMult: 0.0, rangePenalty: 0,  dice: [4, 6, 100] },
  fog:      { label: "Dense Fog",   sailMult: 1.0, rangePenalty: 0,  dice: [2, 6, 10]  }
}

const COMPASS_HEADINGS = [0, 45, 90, 135, 180, 225, 270, 315]

export default class extends Controller {
  static targets = [
    "distanceInput", "weatherSelect", "windSelect", "distanceStatus",
    "initiativeList", "customNameInput", "customModInput",
    "advantageList", "advantageSummary",
    "wizardBody", "summaryBar", "toggleBtn"
  ]

  static values = {
    vehicles: Array,
    combatants: Array
  }

  connect() {
    this.state = this.loadState()
    if (!Array.isArray(this.state.initiatives) || this.state.initiatives.length === 0) {
      this.state.initiatives = this.combatantsValue.map((c) => ({ ...c, d20: null, total: null }))
    }
    if (this.hasDistanceInputTarget && this.state.distanceFt) {
      this.distanceInputTarget.value = this.state.distanceFt
    }
    this.saveState()
    this.renderState()
  }

  updateInitiativeTotal(event) {
    const key = event.target.dataset.key
    const val = event.target.value === "" ? null : parseInt(event.target.value, 10)
    const entry = this.state.initiatives.find((c) => c.key === key)
    if (!entry) return

    entry.total = Number.isNaN(val) ? null : val
    entry.d20 = null
    this.sortInitiatives()
    this.saveState()
    this.renderInitiatives()
  }

  addCustomCombatant() {
    if (!this.hasCustomNameInputTarget) return
    const name = this.customNameInputTarget.value.trim()
    if (!name) return

    const mod = this.hasCustomModInputTarget ? parseInt(this.customModInputTarget.value, 10) || 0 : 0
    this.state.initiatives.push({
      key: `custom-${Date.now()}`,
      name,
      role: "Monster / Extra",
      vesselName: "Unattached",
      mod,
      d20: null,
      total: null
    })
    this.customNameInputTarget.value = ""
    if (this.hasCustomModInputTarget) this.customModInputTarget.value = "0"
    this.saveState()
    this.renderInitiatives()
  }

  removeCombatant(event) {
    const key = event.currentTarget.dataset.key
    this.state.initiatives = this.state.initiatives.filter((c) => c.key !== key)
    this.saveState()
    this.renderInitiatives()
  }

  sortInitiatives() {
    this.state.initiatives.sort((a, b) => {
      if (a.total === null && b.total === null) return 0
      if (a.total === null) return 1
      if (b.total === null) return -1
      if (b.total !== a.total) return b.total - a.total
      return Number(b.mod || 0) - Number(a.mod || 0)
    })
  }

  renderInitiatives() {
    if (!this.hasInitiativeListTarget) return

    if (this.state.initiatives.length === 0) {
      this.initiativeListTarget.innerHTML = `<p class="italic text-gray-400">No individual combatants loaded.</p>`
      return
    }

    this.initiativeListTarget.innerHTML = this.state.initiatives.map((c, idx) => {
      const modStr = Number(c.mod || 0) >= 0 ? `+${Number(c.mod || 0)}` : `${Number(c.mod || 0)}`
      const rollHint = c.d20 !== null ? ` (d20: ${c.d20})` : ""
      return `
        <div class="flex flex-wrap items-center justify-between gap-2 rounded border border-gray-200 bg-white px-2.5 py-1.5">
          <div class="min-w-0">
            <span class="font-mono font-bold text-gray-500 mr-1">#${idx + 1}</span>
            <span class="font-bold text-gray-900">${c.name}</span>
            <span class="text-gray-500">· ${c.role} (${c.vesselName})</span>
            <span class="ml-1 rounded bg-gray-100 px-1.5 py-0.5 font-mono text-[10px] text-gray-700">
              Init ${modStr}${rollHint}
            </span>
          </div>
          <div class="inline-flex items-center gap-1.5">
            <input type="number"
                   value="${c.total ?? ""}"
                   placeholder="—"
                   data-key="${c.key}"
                   data-action="change->battle-setup#updateInitiativeTotal"
                   class="w-16 rounded border-gray-300 text-xs py-0.5 px-1.5 font-mono text-right bg-gray-50" />
            <button type="button"
                    data-key="${c.key}"
                    data-action="click->battle-setup#removeCombatant"
                    title="Remove combatant"
                    class="text-gray-400 hover:text-red-600 font-bold px-1 cursor-pointer">&times;</button>
          </div>
        </div>
      `
    }).join("")
  }

  rollAllInitiatives() {
    this.state.initiatives = this.state.initiatives.map((c) => {
      const d20 = Math.floor(Math.random() * 20) + 1
      const mod = Number(c.mod || 0)
      return { ...c, d20, total: d20 + mod }
    })
    this.sortInitiatives()
    this.saveState()
    this.renderInitiatives()
  }

  storageKey() {
    const ids = this.vehiclesValue.map((v) => v.id).sort((a, b) => a - b).join("-")
    return `heroes2:battle_setup:v1:${ids}`
  }

  loadState() {
    try {
      const raw = sessionStorage.getItem(this.storageKey())
      return raw ? JSON.parse(raw) : { distanceFt: 300, initiatives: [], advantageId: null, started: false }
    } catch {
      return { distanceFt: 300, initiatives: [], advantageId: null, started: false }
    }
  }

  saveState() {
    try {
      sessionStorage.setItem(this.storageKey(), JSON.stringify(this.state))
    } catch {
      // Ignore storage errors
    }
  }

  rollEncounterDistance() {
    const mode = this.hasVisibilitySelectTarget ? this.visibilitySelectTarget.value : "clear"
    const rollDice = (n, sides) => Array.from({ length: n }, () => Math.floor(Math.random() * sides) + 1).reduce((a, b) => a + b, 0)

    let dist = 300
    if (mode === "clear") {
      dist = rollDice(4, 6) * 100 // Stormwrack open sea clear visibility (4d6 x 100 ft.)
    } else if (mode === "rain") {
      dist = rollDice(2, 6) * 50  // Light rain / haze (2d6 x 50 ft.)
    } else {
      dist = rollDice(2, 6) * 10  // Fog / night (2d6 x 10 ft.)
    }

    // Clamp to max horizontal span of our 240-square (1,200 ft.) ocean grid
    dist = Math.min(Math.max(dist, 10), 1150)
    if (this.hasDistanceInputTarget) this.distanceInputTarget.value = dist
    this.applyEncounterDistance()
  }

  applyEncounterDistance() {
    const raw = this.hasDistanceInputTarget ? parseInt(this.distanceInputTarget.value, 10) : 300
    const snapped = Math.min(Math.max(Math.round((raw || 50) / 5) * 5, 5), 1150)
    this.state.distanceFt = snapped
    if (this.hasDistanceInputTarget) this.distanceInputTarget.value = snapped
    this.saveState()

    if (this.hasDistanceStatusTarget) {
      this.distanceStatusTarget.textContent = `Starting separation set to ${snapped} ft. (${snapped / 5} squares).`
    }

    this.dispatch("applyDistance", { detail: { distanceFt: snapped } })
  }

  renderState() {
    if (this.hasDistanceStatusTarget && this.state.distanceFt) {
      this.distanceStatusTarget.textContent = `Starting Range: ${this.state.distanceFt} ft.`
    }
    this.renderInitiatives()
    this.renderAdvantage()
    this.broadcastAdvantage()

    if (this.hasWizardBodyTarget) {
      this.wizardBodyTarget.classList.toggle("hidden", Boolean(this.state.started))
    }
    if (this.hasToggleBtnTarget) {
      this.toggleBtnTarget.textContent = this.state.started ? "Show Setup" : "Begin Round 1"
    }
  }

    rollCaptainAdvantage() {
    if (this.vehiclesValue.length === 0) return

    let rolls = []
    let tied = true

    // Re-roll automatically if the top two ships tie (D&D 3.5 opposed check)
    while (tied) {
      rolls = this.vehiclesValue.map((v) => {
        const d20 = Math.floor(Math.random() * 20) + 1
        const sailorMod = Number(v.captainSailorMod || 0)
        const handlingMod = Number(v.shipHandling || 0)
        const total = d20 + sailorMod + handlingMod
        return {
          vehicleId: v.id,
          vesselName: v.name,
          captainName: v.captainName || "Unassigned Captain",
          d20,
          sailorMod,
          handlingMod,
          total
        }
      })

      rolls.sort((a, b) => b.total - a.total)
      tied = rolls.length > 1 && rolls[0].total === rolls[1].total
    }

    this.state.advantageRolls = rolls
    this.state.advantageId = rolls[0].vehicleId
    this.saveState()
    this.renderState()
  }

  selectAdvantageVessel(event) {
    const val = event.target.value
    this.state.advantageId = val === "" ? null : Number(val)
    this.saveState()
    this.renderState()
  }

  beginRoundOne() {
    this.state.started = true
    this.saveState()
    this.renderState()
  }

  toggleSetup() {
    this.state.started = !this.state.started
    this.saveState()
    this.renderState()
  }

  renderAdvantage() {
    const winner = this.vehiclesValue.find((v) => String(v.id) === String(this.state.advantageId))

    if (this.hasAdvantageSummaryTarget) {
      const winnerRoll = (this.state.advantageRolls || []).find(
        (r) => String(r.vehicleId) === String(this.state.advantageId)
      )
      this.advantageSummaryTarget.textContent = winner
        ? `Advantage: ${winner.name}${winnerRoll ? ` (${winnerRoll.total})` : ""}`
        : "Advantage: Undecided"
    }
    if (!this.hasAdvantageListTarget) return

    const rollsById = {}
    ;(this.state.advantageRolls || []).forEach((r) => {
      rollsById[String(r.vehicleId)] = r
    })

    this.advantageListTarget.innerHTML = this.vehiclesValue.map((v) => {
      const r = rollsById[String(v.id)]
      const isWinner = String(v.id) === String(this.state.advantageId)
      const sailor = Number(v.captainSailorMod || 0)
      const handling = Number(v.shipHandling || 0)
      const modStr = `${sailor >= 0 ? "+" : ""}${sailor} Sailor, ${handling >= 0 ? "+" : ""}${handling} Handling`
      const rollStr = r ? `d20 (${r.d20}) = ${r.total}` : "Not rolled"

      return `
        <div class="flex flex-wrap items-center justify-between gap-2 rounded border px-2.5 py-1.5 ${isWinner ? "border-amber-400 bg-amber-50/70" : "border-gray-200 bg-white"}">
          <div class="min-w-0">
            <span class="font-bold text-gray-900">${v.name}</span>
            <span class="text-gray-500">· ${v.captainName || "No Captain"}</span>
            <div class="font-mono text-[10px] text-gray-600">${modStr} · <strong>${rollStr}</strong></div>
          </div>
          <label class="inline-flex items-center gap-1 font-semibold text-gray-800 cursor-pointer shrink-0">
            <input type="radio"
                   name="initial_advantage_vessel"
                   value="${v.id}"
                   ${isWinner ? "checked" : ""}
                   data-action="change->battle-setup#selectAdvantageVessel"
                   class="text-amber-600 focus:ring-amber-500" />
            <span>${isWinner ? "Holds Advantage" : "Set"}</span>
          </label>
        </div>
      `
    }).join("")
  }

  broadcastAdvantage() {
    this.dispatch("advantageUpdated", {
      detail: {
        advantageId: this.state.advantageId ? String(this.state.advantageId) : null,
        started: Boolean(this.state.started)
      }
    })
  }

  onNewRound() {
    this.rollCaptainAdvantage()

    const winnerRoll = this.state.advantageRolls?.[0]
    if (winnerRoll && this.hasAdvantageSummaryTarget) {
      this.advantageSummaryTarget.textContent = `Advantage: ${winnerRoll.vesselName} (${winnerRoll.total})`
    }
  }

    rollWindDirection() {
    const deg = COMPASS_HEADINGS[Math.floor(Math.random() * COMPASS_HEADINGS.length)]
    if (this.hasWindSelectTarget) this.windSelectTarget.value = String(deg)
    this.applyEnvironment()
  }

  applyEnvironment() {
    const weather = this.hasWeatherSelectTarget ? this.weatherSelectTarget.value : (this.state.weather || "clear")
    const windHeading = this.hasWindSelectTarget ? parseInt(this.windSelectTarget.value, 10) : (this.state.windHeading ?? 90)
    const preset = WEATHER_PRESETS[weather] || WEATHER_PRESETS.clear

    this.state.weather = weather
    this.state.windHeading = windHeading
    this.saveState()
    this.renderState()

    this.dispatch("environmentUpdated", {
      detail: {
        weather,
        weatherLabel: preset.label,
        sailMult: preset.sailMult,
        rangePenalty: preset.rangePenalty,
        windHeading
      }
    })
  }

  rollEncounterDistance() {
    const weather = this.hasWeatherSelectTarget ? this.weatherSelectTarget.value : "clear"
    const preset = WEATHER_PRESETS[weather] || WEATHER_PRESETS.clear
    const [n, sides, mult] = preset.dice
    const roll = Array.from({ length: n }, () => Math.floor(Math.random() * sides) + 1).reduce((a, b) => a + b, 0)

    const dist = Math.min(Math.max(roll * mult, 10), 1150)
    if (this.hasDistanceInputTarget) this.distanceInputTarget.value = dist
    this.applyEnvironment()
    this.applyEncounterDistance()
  }

  applyEncounterDistance() {
    const raw = this.hasDistanceInputTarget ? parseInt(this.distanceInputTarget.value, 10) : 300
    const snapped = Math.min(Math.max(Math.round((raw || 50) / 5) * 5, 5), 1150)
    const weather = this.hasWeatherSelectTarget ? this.weatherSelectTarget.value : (this.state.weather || "clear")
    const windHeading = this.hasWindSelectTarget ? parseInt(this.windSelectTarget.value, 10) : (this.state.windHeading ?? 90)
    const preset = WEATHER_PRESETS[weather] || WEATHER_PRESETS.clear

    this.state.distanceFt = snapped
    this.state.weather = weather
    this.state.windHeading = windHeading
    if (this.hasDistanceInputTarget) this.distanceInputTarget.value = snapped
    this.saveState()
    this.renderState()

    this.dispatch("applyDistance", {
      detail: {
        distanceFt: snapped,
        weather,
        weatherLabel: preset.label,
        sailMult: preset.sailMult,
        rangePenalty: preset.rangePenalty,
        windHeading
      }
    })
  }
}
