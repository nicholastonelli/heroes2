import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "defender", "zone", "section", "targetWeapon",
    "attackerWeapon", "distance", "weatherPenalty",
    "rangeBadge", "round", "arcPreviewToggle"
  ]


  static values = { vessels: Object }

  connect() {
    this.refreshSections()
  }

  toggleArcPreview() {
    this.syncArcPreview()
  }

  syncArcPreview() {
    const enabled = this.hasArcPreviewToggleTarget && this.arcPreviewToggleTarget.checked
    const selectedOpt = this.hasAttackerWeaponTarget ? this.attackerWeaponTarget.selectedOptions[0] : null

    if (!enabled || !selectedOpt || !selectedOpt.value) {
      window.dispatchEvent(
        new CustomEvent("weapon:preview-arc", {
          detail: {
            vehicleId: attackerId,
            facing,
            rangeFt,
            rawRange,
            arcDegrees: 30
          }
        })
      )
      return
    }

    const attackerId = selectedOpt.value.split(":")[0]
    const facing = selectedOpt.dataset.facing || "swivel"
    const rawRange = selectedOpt.dataset.range || ""
    const incMatch = rawRange.match(/(\d+)\s*ft/i)
    const rangeFt = incMatch ? parseInt(incMatch[1], 10) : 150

    window.dispatchEvent(
      new CustomEvent("weapon:preview-arc", {
        detail: {
          vehicleId: attackerId,
          facing,
          rangeFt,
          arcDegrees: 30
        }
      })
    )
  }

  updatePositions(event) {
    this.mapPositions = event.detail?.positions || {}
    this.mapArcs = event.detail?.arcs || {}
    this.squareFeet = event.detail?.squareFeet || 50
    this.refreshRange()
    this.syncArcPreview()
  }

  updateEnvironment(event) {
    const penalty = Number(event.detail?.rangePenalty || 0)
    this.weatherPenalty = penalty
    this.weatherLabel = event.detail?.weatherLabel || ""

    if (this.hasWeatherPenaltyTarget) {
      this.weatherPenaltyTarget.value = String(penalty)
    }
    this.refreshRange()
  }

  refreshRange() {
    if (!this.hasAttackerWeaponTarget || !this.hasDefenderTarget) return

    // Keep map cone synced if user switches attacker weapon while checkbox is checked
    this.syncArcPreview()

    const selectedOpt = this.attackerWeaponTarget.selectedOptions[0]
    const pair = selectedOpt?.value || ""
    const attackerId = pair.split(":")[0]
    const defenderId = this.defenderTarget.value
    const posA = this.mapPositions?.[attackerId]
    const posB = this.mapPositions?.[defenderId]

    if (!posA || !posB) {
      if (this.hasDistanceTarget) this.distanceTarget.value = ""
      if (this.hasRangeBadgeTarget) this.rangeBadgeTarget.textContent = "Range: —"
      return
    }

    const squares = Math.max(Math.abs(posA.x - posB.x), Math.abs(posA.y - posB.y))
    const distFt = squares * (this.squareFeet || 50)
    if (this.hasDistanceTarget) this.distanceTarget.value = String(distFt)

    const facing = (selectedOpt?.dataset.facing || "swivel").toLowerCase()
    const validFacings = this.mapArcs?.[attackerId]?.[defenderId]?.validFacings
    const inArc = facing === "swivel" || !validFacings || validFacings.includes(facing)

    const rawRange = selectedOpt?.dataset.range || ""
    const incMatch = rawRange.match(/(\d+)\s*ft/i)
    const minMatch = rawRange.match(/(\d+)\s*ft\.?\s*min/i)
    const incFt = incMatch ? parseInt(incMatch[1], 10) : 0
    const minFt = minMatch ? parseInt(minMatch[1], 10) : 0
    const isIndirect = minFt > 0
    const maxIncrements = isIndirect ? 10 : 5

    if (!this.hasRangeBadgeTarget) return

    if (!inArc) {
      const facingLabel = facing.charAt(0).toUpperCase() + facing.slice(1)
      this.rangeBadgeTarget.textContent = `${distFt} ft. · OUT OF ${facingLabel.toUpperCase()} ARC (30°)`
      return
    }

    if (incFt <= 0) {
      this.rangeBadgeTarget.textContent = `Distance: ${distFt} ft.`
      return
    }

    const increments = distFt === 0 ? 1 : Math.ceil(distFt / incFt)
    const rangePenalty = increments > 1 ? -2 * (increments - 1) : 0

    const weatherPen = Number(this.weatherPenalty || 0)
    const weatherNote = weatherPen !== 0 ? ` · ${weatherPen} ${this.weatherLabel || "weather"}` : ""

    if (minFt > 0 && distFt < minFt) {
      this.rangeBadgeTarget.textContent = `${distFt} ft. · UNDER MIN RANGE (${minFt} ft.)`
    } else if (increments > maxIncrements) {
      this.rangeBadgeTarget.textContent = `${distFt} ft. · OUT OF MAX RANGE (${incFt * maxIncrements} ft.)`
    } else {
      const penLabel = rangePenalty === 0 ? "No range penalty" : `${rangePenalty} range penalty`
      this.rangeBadgeTarget.textContent = `${distFt} ft. (Inc ${increments}/${maxIncrements} · ${penLabel}${weatherNote})`
    }
  }
  resetRound() {
    if (!this.hasRoundTarget) return

    this.roundTarget.value = "1"
  }

  incrementRound() {
    if (!this.hasRoundTarget) return

    const current = parseInt(this.roundTarget.value, 10) || 1
    this.roundTarget.value = String(current + 1)
  }

  refreshSections() {
    if (!this.hasSectionTarget || !this.hasDefenderTarget) return

    const defenderId = this.defenderTarget.value
    const vessel = this.vesselsValue[defenderId]
    const zone = this.hasZoneTarget ? this.zoneTarget.value : "overall"
    const previous = this.sectionTarget.value

    this.refreshTargetWeapons(defenderId, zone)

    this.sectionTarget.innerHTML = ""

    if (zone === "weapon" || zone === "overall") {
      const placeholder = zone === "overall" ? "Random Hull Section" : "N/A (Pick Weapon)"
      this.sectionTarget.add(new Option(placeholder, "0"))
      this.sectionTarget.disabled = true
      return
    }

    this.sectionTarget.disabled = false
    const total = Math.max(
      zone === "rigging" ? (vessel?.rigging || 1) : (vessel?.hull || 1),
      1
    )

    for (let i = 0; i < total; i++) {
      let label
      if (zone === "rigging") {
        label = `Rigging #${i + 1}`
      } else if (total % 2 === 1 && i === total - 1) {
        label = "Stern / Center"
      } else {
        const rowNum = Math.floor(i / 2) + 1
        label = i % 2 === 0 ? `Port ${rowNum}` : `Starboard ${rowNum}`
      }
      this.sectionTarget.add(new Option(label, String(i)))
    }

    if (Number(previous) < total) {
      this.sectionTarget.value = previous
    }
    this.refreshRange()
  }

  refreshTargetWeapons(defenderId, zone) {
    if (!this.hasTargetWeaponTarget) return

    const select = this.targetWeaponTarget
    const isWeaponZone = zone === "weapon"
    select.disabled = !isWeaponZone

    let selectedStillValid = false

    for (const option of select.options) {
      if (!option.value) {
        option.hidden = false
        option.disabled = false
        continue
      }

      const matchesDefender = option.dataset.vehicleId === defenderId
      option.hidden = !matchesDefender
      option.disabled = !matchesDefender

      if (matchesDefender && option.value === select.value) {
        selectedStillValid = true
      }
    }

    if (!isWeaponZone || !selectedStillValid) {
      const firstValid = Array.from(select.options).find(
        (opt) => opt.value && !opt.disabled
      )
      select.value = isWeaponZone && firstValid ? firstValid.value : ""
    }
  }
}
