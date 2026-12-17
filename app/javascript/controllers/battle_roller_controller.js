import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["defender", "zone", "section", "targetWeapon"]
  static values = { vessels: Object }

  connect() {
    this.refreshSections()
  }

  refreshSections() {
    if (!this.hasSectionTarget || !this.hasDefenderTarget) return

    const defenderId = this.defenderTarget.value
    const vessel = this.vesselsValue[defenderId]
    const zone = this.hasZoneTarget ? this.zoneTarget.value : "hull"
    const previous = this.sectionTarget.value

    this.refreshTargetWeapons(defenderId, zone)

    this.sectionTarget.innerHTML = ""

    if (zone === "weapon") {
      this.sectionTarget.add(new Option("N/A (Pick Weapon)", "0"))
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
