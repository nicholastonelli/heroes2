import { Controller } from "@hotwired/stimulus"

const DIRECTIONS = [
    { deg: 0, label: "N", dx: 0, dy: -1 },
    { deg: 45, label: "NE", dx: 1, dy: -1 },
    { deg: 90, label: "E", dx: 1, dy: 0 },
    { deg: 135, label: "SE", dx: 1, dy: 1 },
    { deg: 180, label: "S", dx: 0, dy: 1 },
    { deg: 225, label: "SW", dx: -1, dy: 1 },
    { deg: 270, label: "W", dx: -1, dy: 0 },
    { deg: 315, label: "NW", dx: -1, dy: -1 }
]

const FACING_CENTER_ANGLES = {
    bow: 0,
    starboard: 90,
    stern: 180,
    port: 270
}

const SHIP_COLORS = ["#dc2626", "#2563eb", "#059669", "#d97706", "#7c3aed", "#0891b2"]

export default class extends Controller {

    static targets = [
        "canvas", "shipSelect", "statusLine", "windSelect",
        "moveBadge", "forwardBtn", "fullAheadBtn", "helmFeedback",
        "helmForm", "helmSelect", "advantageBadge", "allArcsBtn"
    ]

    static values = {
        vehicles: Array,
        gridCols: { type: Number, default: 240 },
        gridRows: { type: Number, default: 140 },
        squareFeet: { type: Number, default: 5 },
        majorGridFeet: { type: Number, default: 50 }
    }

    connect() {
        const saved = this.loadState()
        this.positions = saved.positions || {}
        this.windHeading = typeof saved.windHeading === "number" ? saved.windHeading : 90
        if (this.hasWindSelectTarget) this.windSelectTarget.value = String(this.windHeading)

        this.ensureAllVehiclesPlaced()
        this.saveState()
        this.renderMap()
        this.broadcastPositions()
    }

    // Returns 0..360 clockwise relative to attacker's bow (0° = dead ahead, 90° = starboard, 180° = stern, 270° = port)
    relativeBearingBetween(attackerId, targetId) {
        const a = this.positions[String(attackerId)]
        const b = this.positions[String(targetId)]
        if (!a || !b) return null

        const dx = b.x - a.x
        const dy = -(b.y - a.y) // Invert Y because +y goes South/down on the grid
        if (dx === 0 && dy === 0) return 0

        const worldBearing = ((Math.atan2(dx, dy) * 180) / Math.PI + 360) % 360
        return (worldBearing - a.heading + 360) % 360
    }

    isTargetInArc(attackerId, targetId, facing = "swivel", arcDegrees = 30) {
        const normalized = String(facing || "swivel").toLowerCase()
        if (normalized === "swivel") return true

        const center = FACING_CENTER_ANGLES[normalized]
        if (center === undefined) return false

        const relBearing = this.relativeBearingBetween(attackerId, targetId)
        if (relBearing === null) return false

        let diff = Math.abs(relBearing - center) % 360
        if (diff > 180) diff = 360 - diff

        return diff <= arcDegrees / 2
    }

    validFacingsBetween(attackerId, targetId, arcDegrees = 30) {
        return ["swivel", "bow", "starboard", "stern", "port"].filter((facing) =>
            this.isTargetInArc(attackerId, targetId, facing, arcDegrees)
        )
    }

    storageKey() {
        const ids = this.vehiclesValue.map((v) => v.id).sort((a, b) => a - b).join("-")
        return `heroes2:battle_map:v2:${ids}`
    }

    loadState() {
        try {
            const raw = sessionStorage.getItem(this.storageKey())
            return raw ? JSON.parse(raw) : {}
        } catch {
            return {}
        }
    }

    saveState() {
        try {
            sessionStorage.setItem(
                this.storageKey(),
                JSON.stringify({ positions: this.positions, windHeading: this.windHeading })
            )
        } catch {
            // Ignore storage quota errors
        }
    }

    parseWeaponRangeBounds(rawRange, fallbackIncFt = 150, fallbackMinFt = 0) {
        const text = String(rawRange || "")
        const incMatch = text.match(/(\d+)\s*ft/i)
        const minMatch = text.match(/(\d+)\s*ft\.?\s*min/i)
        const incFt = incMatch ? parseInt(incMatch[1], 10) : (Number(fallbackIncFt) || 150)
        const minFt = minMatch ? parseInt(minMatch[1], 10) : (Number(fallbackMinFt) || 0)
        const maxIncrements = minFt > 0 ? 10 : 5
        return {
            incFt,
            minFt,
            maxIncrements,
            maxRangeFt: incFt * maxIncrements
        }
    }

    buildRangeIncrementArcsSvg(cx, cy, headingDeg, facing, bounds, cell, arcDegrees = 30, showLabels = false) {
        const { incFt, minFt, maxIncrements, maxRangeFt } = bounds
        const maxPx = (maxRangeFt / this.squareFeetValue) * cell
        const minPx = minFt > 0 ? (minFt / this.squareFeetValue) * cell : 0
        const normalized = String(facing || "swivel").toLowerCase()

        const renderLabel = (lx, ly, text, color, anchor = "start") => `
          <text x="${lx}" y="${ly}"
                text-anchor="${anchor}"
                dominant-baseline="middle"
                font-size="8"
                font-weight="700"
                font-family="monospace"
                fill="${color}"
                stroke="#ffffff"
                stroke-width="2.5"
                paint-order="stroke"
                opacity="0.95">${text}</text>
        `

        // 1. Swivel (360°): concentric dashed rings for each range increment up to max range
        if (normalized === "swivel") {
            let rings = ""
            for (let i = 1; i <= maxIncrements; i++) {
                const dist = incFt * i
                const r = (dist / this.squareFeetValue) * cell
                const isFirst = i === 1
                const isLast = i === maxIncrements
                rings += `
                  <circle cx="${cx}" cy="${cy}" r="${r}"
                          fill="none"
                          stroke="#64748b"
                          stroke-width="${isFirst || isLast ? 1.1 : 0.7}"
                          stroke-dasharray="${isFirst ? "none" : "3,3"}"
                          opacity="${Math.max(0.65 - (i - 1) * 0.08, 0.2)}" />
                `
                if (showLabels) {
                    const pen = i > 1 ? ` (-${2 * (i - 1)})` : ""
                    rings += renderLabel(cx, cy - r - 3, `${dist}'${pen}`, "#334155", "middle")
                }
            }
            if (minPx > 0) {
                rings += `<circle cx="${cx}" cy="${cy}" r="${minPx}" fill="none" stroke="#ef4444" stroke-width="1" stroke-dasharray="2,2" opacity="0.7" />`
                if (showLabels) {
                    rings += renderLabel(cx, cy - minPx + 6, `${minFt}' min`, "#dc2626", "middle")
                }
            }
            return rings
        }

        // 2. Directional 30° Wedge: outer cone out to maxRangeFt + curved increment dividers
        const centerOffset = FACING_CENTER_ANGLES[normalized]
        if (centerOffset === undefined) return ""

        const styles = {
            port:      { fill: "rgba(244, 63, 94, 0.12)",  stroke: "#e11d48", text: "#be123c" },
            starboard: { fill: "rgba(16, 185, 129, 0.12)", stroke: "#059669", text: "#047857" },
            bow:       { fill: "rgba(6, 182, 212, 0.12)",  stroke: "#0891b2", text: "#0e7490" },
            stern:     { fill: "rgba(249, 115, 22, 0.12)", stroke: "#ea580c", text: "#c2410c" }
        }
        const style = styles[normalized] || { fill: "rgba(148, 163, 184, 0.12)", stroke: "#64748b", text: "#334155" }

        const half = arcDegrees / 2
        const startRad = ((headingDeg + centerOffset - half - 90) * Math.PI) / 180
        const endRad   = ((headingDeg + centerOffset + half - 90) * Math.PI) / 180

        const x1 = cx + maxPx * Math.cos(startRad)
        const y1 = cy + maxPx * Math.sin(startRad)
        const x2 = cx + maxPx * Math.cos(endRad)
        const y2 = cy + maxPx * Math.sin(endRad)

        // Outer wedge to full max range
        let svg = `
          <path d="M ${cx} ${cy} L ${x1} ${y1} A ${maxPx} ${maxPx} 0 0 1 ${x2} ${y2} Z"
                fill="${style.fill}"
                stroke="${style.stroke}"
                stroke-width="1"
                stroke-dasharray="4,2" />
        `

        // Internal range-increment arcs + distance labels along the wedge edge
        for (let i = 1; i <= maxIncrements; i++) {
            const dist = incFt * i
            const r = (dist / this.squareFeetValue) * cell
            const ix1 = cx + r * Math.cos(startRad)
            const iy1 = cy + r * Math.sin(startRad)
            const ix2 = cx + r * Math.cos(endRad)
            const iy2 = cy + r * Math.sin(endRad)

            if (i < maxIncrements) {
                svg += `
                  <path d="M ${ix1} ${iy1} A ${r} ${r} 0 0 1 ${ix2} ${iy2}"
                        fill="none"
                        stroke="${style.stroke}"
                        stroke-width="${i === 1 ? 1.25 : 0.75}"
                        stroke-dasharray="${i === 1 ? "none" : "2,2"}"
                        opacity="${i === 1 ? 0.9 : 0.55}" />
                `
            }

            if (showLabels) {
                // Place label slightly outside the start edge of the wedge
                const perpRad = startRad - Math.PI / 2
                const lx = ix1 + 4 * Math.cos(perpRad)
                const ly = iy1 + 4 * Math.sin(perpRad)
                const anchor = Math.cos(perpRad) < -0.2 ? "end" : (Math.cos(perpRad) > 0.2 ? "start" : "middle")
                const pen = i > 1 ? ` (-${2 * (i - 1)})` : ""
                svg += renderLabel(lx, ly, `${dist}'${pen}`, style.text, anchor)
            }
        }

        // Optional minimum-range deadzone arc (e.g., 100 ft. min for catapults)
        if (minPx > 0) {
            const mx1 = cx + minPx * Math.cos(startRad)
            const my1 = cy + minPx * Math.sin(startRad)
            const mx2 = cx + minPx * Math.cos(endRad)
            const my2 = cy + minPx * Math.sin(endRad)
            svg += `
              <path d="M ${cx} ${cy} L ${mx1} ${my1} A ${minPx} ${minPx} 0 0 1 ${mx2} ${my2} Z"
                    fill="rgba(239, 68, 68, 0.14)"
                    stroke="#dc2626"
                    stroke-width="1" />
            `
            if (showLabels) {
                const perpRad = startRad - Math.PI / 2
                const lx = mx1 + 4 * Math.cos(perpRad)
                const ly = my1 + 4 * Math.sin(perpRad)
                const anchor = Math.cos(perpRad) < -0.2 ? "end" : (Math.cos(perpRad) > 0.2 ? "start" : "middle")
                svg += renderLabel(lx, ly, `${minFt}' min`, "#dc2626", anchor)
            }
        }

        return svg
    }

    ensureAllVehiclesPlaced() {
        const midY = Math.floor(this.gridRowsValue / 2)
        this.vehiclesValue.forEach((v, idx) => {
            const key = String(v.id)
            if (this.positions[key]) return

            const isLeftSide = idx % 2 === 0
            const rowOffset = Math.floor(idx / 2) * 20
            this.positions[key] = {
                x: isLeftSide ? 30 : Math.max(this.gridColsValue - 40, 40),
                y: Math.min(Math.max(midY - 20 + rowOffset, 10), this.gridRowsValue - 20),
                heading: isLeftSide ? 90 : 270,
                movedFt: 0
            }
        })
    }

    activeVehicleId() {
        return this.hasShipSelectTarget ? this.shipSelectTarget.value : String(this.vehiclesValue[0]?.id || "")
    }

    changeWind() {
        if (!this.hasWindSelectTarget) return
        this.windHeading = parseInt(this.windSelectTarget.value, 10) || 0
        this.commitAndRefresh()
    }

    onShipChange() {
        this.renderMap()
    }

    turnPort() {
        this.rotateShip(-45)
    }

    turnHardPort() {
        this.rotateShip(-90)
    }

    turnStarboard() {
        this.rotateShip(45)
    }

    turnHardStarboard() {
        this.rotateShip(90)
    }
    rotateShip(deltaDeg) {
        const id = this.activeVehicleId()
        const state = this.positions[id]
        const v = this.vehiclesValue.find((item) => String(item.id) === id)
        if (!state || !v) return

        const { remainingFt } = this.allowanceFor(id)
        if (remainingFt < this.squareFeetValue) {
            this.showHelmFeedback(`${v.name} has no movement remaining to turn.`, false)
            return
        }

        const dc = Math.abs(deltaDeg) >= 90 ? 20 : 15
        const sailorMod = Number(v.helmsmanMod || 0)
        const shipMod = Number(v.shipHandling || 0)
        const totalMod = sailorMod + shipMod
        const d20 = Math.floor(Math.random() * 20) + 1
        const total = d20 + totalMod
        const passed = total >= dc

        const dirName = deltaDeg < 0 ? "Port" : "Starboard"
        const modBreakdown = `${sailorMod >= 0 ? "+" : ""}${sailorMod} Sailor, ${shipMod >= 0 ? "+" : ""}${shipMod} Handling`

        // Spend 5 ft. of movement either way
        state.movedFt = (state.movedFt || 0) + this.squareFeetValue

        if (passed) {
            state.heading = (state.heading + deltaDeg + 360) % 360
            this.showHelmFeedback(
                `${v.name} (${v.helmsmanName}) PASSED DC ${dc} Turn ${dirName}: d20 (${d20}) [${modBreakdown}] = ${total}.`,
                true
            )
        } else {
            // Failed turn: ship carries forward 5 ft. on current heading instead
            const dir = DIRECTIONS.find((d) => d.deg === state.heading) || DIRECTIONS[0]
            state.x = Math.min(Math.max(state.x + dir.dx, 0), this.gridColsValue - 1)
            state.y = Math.min(Math.max(state.y + dir.dy, 0), this.gridRowsValue - 1)
            this.showHelmFeedback(
                `${v.name} (${v.helmsmanName}) FAILED DC ${dc} Turn ${dirName}: d20 (${d20}) [${modBreakdown}] = ${total} — carried 5 ft. ahead instead.`,
                false
            )
        }

        this.commitAndRefresh()
    }

    showHelmFeedback(message, passed) {
        if (!this.hasHelmFeedbackTarget) return

        this.helmFeedbackTarget.textContent = message
        this.helmFeedbackTarget.classList.remove("hidden", "bg-emerald-50", "text-emerald-900", "border-emerald-300", "bg-amber-50", "text-amber-900", "border-amber-300")
        if (passed) {
            this.helmFeedbackTarget.classList.add("bg-emerald-50", "text-emerald-900", "border-emerald-300")
        } else {
            this.helmFeedbackTarget.classList.add("bg-amber-50", "text-amber-900", "border-amber-300")
        }
    }

    moveForward() {
        this.stepShip(1, 1)
    }

    moveFullAhead() {
        this.stepShip(1, Infinity)
    }

    moveReverse() {
        this.stepShip(-1, 1)
    }

    stepShip(sign, maxSteps = 1) {
        const id = this.activeVehicleId()
        const state = this.positions[id]
        if (!state) return

        const { remainingFt } = this.allowanceFor(id)
        const allowedSteps = Math.floor(remainingFt / this.squareFeetValue)
        const stepsToTake = Math.min(allowedSteps, maxSteps)
        if (stepsToTake <= 0) return

        const dir = DIRECTIONS.find((d) => d.deg === state.heading) || DIRECTIONS[0]
        let actualSteps = 0

        for (let i = 0; i < stepsToTake; i++) {
            const nextX = Math.min(Math.max(state.x + dir.dx * sign, 0), this.gridColsValue - 1)
            const nextY = Math.min(Math.max(state.y + dir.dy * sign, 0), this.gridRowsValue - 1)
            if (nextX === state.x && nextY === state.y) break

            state.x = nextX
            state.y = nextY
            actualSteps += 1
        }

        if (actualSteps === 0) return

        state.movedFt = (state.movedFt || 0) + actualSteps * this.squareFeetValue
        this.commitAndRefresh()
    }

    newRound() {
        Object.values(this.positions).forEach((st) => {
            st.movedFt = 0
        })
        this.commitAndRefresh()
        this.dispatch("newRound")
    }


    resetMap() {
        sessionStorage.removeItem(this.storageKey())
        this.positions = {}
        this.ensureAllVehiclesPlaced()
        this.commitAndRefresh()
        this.dispatch("reset")
    }

    commitAndRefresh() {
        this.saveState()
        this.renderMap()
        this.broadcastPositions()
    }

    parseSpeeds(speedStr) {
        const text = String(speedStr || "")
        const windMatch = text.match(/wind\s*(?:[×x*]\s*)?(\d+)/i)
        const oarMatch = text.match(/oars?\s*(?:[×x*]\s*)?(\d+)/i)
        const fallbackMatch = text.match(/(\d+)/)

        const windFt = windMatch ? parseInt(windMatch[1], 10) : (!oarMatch && fallbackMatch ? parseInt(fallbackMatch[1], 10) : 0)
        const oarFt = oarMatch ? parseInt(oarMatch[1], 10) : 0
        return { windFt, oarFt }
    }

    windPointOfSail(heading) {
        const diff = Math.abs(((heading - this.windHeading + 540) % 360) - 180)
        if (diff <= 45) return { label: "Leeward / Running (1×)", mult: 1.0 }
        if (diff === 90) return { label: "Beam Reach (½×)", mult: 0.5 }
        return { label: "Windward / In Irons (0× sail)", mult: 0.0 }
    }

    allowanceFor(vehicleId) {
        const v = this.vehiclesValue.find((item) => String(item.id) === String(vehicleId))
        const st = this.positions[String(vehicleId)]
        if (!v || !st) return { maxFt: 0, remainingFt: 0, pointLabel: "" }

        const { windFt, oarFt } = this.parseSpeeds(v.speed)
        const point = this.windPointOfSail(st.heading)
        const sailAllowance = Math.floor((windFt * point.mult) * (this.weatherSailMult ?? 1.0) / this.squareFeetValue) * this.squareFeetValue
        const maxFt = Math.max(sailAllowance, oarFt)
        const movedFt = st.movedFt || 0
        return {
            maxFt,
            movedFt,
            remainingFt: Math.max(maxFt - movedFt, 0),
            pointLabel: point.label
        }
    }

    distanceFeet(idA, idB) {
        const a = this.positions[String(idA)]
        const b = this.positions[String(idB)]
        if (!a || !b) return null

        const squares = Math.max(Math.abs(a.x - b.x), Math.abs(a.y - b.y))
        return squares * this.squareFeetValue
    }

    broadcastPositions() {
        const arcs = {}
        this.vehiclesValue.forEach((attacker) => {
            arcs[String(attacker.id)] = {}
            this.vehiclesValue.forEach((target) => {
                if (attacker.id === target.id) return
                arcs[String(attacker.id)][String(target.id)] = {
                    distanceFt: this.distanceFeet(attacker.id, target.id),
                    relativeBearing: this.relativeBearingBetween(attacker.id, target.id),
                    validFacings: this.validFacingsBetween(attacker.id, target.id, 30)
                }
            })
        })

        this.dispatch("updated", {
            detail: {
                positions: this.positions,
                arcs,
                squareFeet: this.squareFeetValue,
                directions: DIRECTIONS
            }
        })
    }

    previewWeaponArc(event) {
        const detail = event?.detail
        this.previewArc = (detail && detail.facing) ? detail : null
        if (this.previewArc && this.showAllArcs) {
            this.toggleAllArcs()
            return
        }
        this.renderMap()
    }

    toggleAllArcs() {
        this.showAllArcs = !this.showAllArcs
        if (this.hasAllArcsBtnTarget) {
            this.allArcsBtnTarget.textContent = this.showAllArcs ? "Hide All Firing Arcs" : "Show All Firing Arcs"
            this.allArcsBtnTarget.classList.toggle("bg-indigo-600", this.showAllArcs)
            this.allArcsBtnTarget.classList.toggle("text-white", this.showAllArcs)
            this.allArcsBtnTarget.classList.toggle("border-indigo-600", this.showAllArcs)
            this.allArcsBtnTarget.classList.toggle("bg-white", !this.showAllArcs)
            this.allArcsBtnTarget.classList.toggle("text-gray-700", !this.showAllArcs)
        }
        this.renderMap()
    }

    buildArcWedgeSvg(cx, cy, headingDeg, facing, rangePx = 95, arcDegrees = 30) {
        const normalized = String(facing || "").toLowerCase()
        const centerOffset = FACING_CENTER_ANGLES[normalized]
        if (centerOffset === undefined) return ""

        const styles = {
            port: { fill: "rgba(244, 63, 94, 0.16)", stroke: "#e11d48" },
            starboard: { fill: "rgba(16, 185, 129, 0.16)", stroke: "#059669" },
            bow: { fill: "rgba(6, 182, 212, 0.16)", stroke: "#0891b2" },
            stern: { fill: "rgba(249, 115, 22, 0.16)", stroke: "#ea580c" }
        }
        const style = styles[normalized] || { fill: "rgba(148, 163, 184, 0.15)", stroke: "#64748b" }

        const half = arcDegrees / 2
        const startRad = ((headingDeg + centerOffset - half - 90) * Math.PI) / 180
        const endRad = ((headingDeg + centerOffset + half - 90) * Math.PI) / 180

        const x1 = cx + rangePx * Math.cos(startRad)
        const y1 = cy + rangePx * Math.sin(startRad)
        const x2 = cx + rangePx * Math.cos(endRad)
        const y2 = cy + rangePx * Math.sin(endRad)

        return `
          <path d="M ${cx} ${cy} L ${x1} ${y1} A ${rangePx} ${rangePx} 0 0 1 ${x2} ${y2} Z"
                fill="${style.fill}"
                stroke="${style.stroke}"
                stroke-width="1"
                stroke-dasharray="3,2" />
        `
    }

    renderMap() {
        if (!this.hasCanvasTarget) return

        const cols = this.gridColsValue
        const rows = this.gridRowsValue
        const cell = 3.2
        const majorStep = Math.max(Math.round(this.majorGridFeetValue / this.squareFeetValue), 1)
        const w = cols * cell
        const h = rows * cell

        let gridLines = ""
        for (let c = 0; c <= cols; c += majorStep) {
            gridLines += `<line x1="${c * cell}" y1="0" x2="${c * cell}" y2="${h}" stroke="#bae6fd" stroke-width="1" />`
        }
        for (let r = 0; r <= rows; r += majorStep) {
            gridLines += `<line x1="0" y1="${r * cell}" x2="${w}" y2="${r * cell}" stroke="#bae6fd" stroke-width="1" />`
        }

        const activeId = this.activeVehicleId()
        const shipTokens = this.vehiclesValue.map((v, idx) => {
            const state = this.positions[String(v.id)]
            if (!state) return ""

            const cx = state.x * cell + cell / 2
            const cy = state.y * cell + cell / 2
            const color = SHIP_COLORS[idx % SHIP_COLORS.length]
            const isSelected = String(v.id) === activeId
            const ring = isSelected ? `<circle cx="${cx}" cy="${cy}" r="14" fill="none" stroke="#facc15" stroke-width="2.5" />` : ""

            const hasAdv = String(v.id) === String(this.advantageId)
            const label = hasAdv ? `★ ${v.name}` : v.name

            return `
        <g>
          ${ring}
          <g transform="translate(${cx}, ${cy}) rotate(${state.heading})">
            <polygon points="0,-11 8,9 0,5 -8,9" fill="${color}" stroke="#0f172a" stroke-width="1.5" />
          </g>
          <text x="${cx}" y="${cy + 21}" text-anchor="middle" font-size="10" font-weight="700" fill="#0f172a">
            ${label}
          </text>
        </g>
      `
        }).join("")

        let arcOverlay = ""

        if (this.showAllArcs) {
            arcOverlay = this.vehiclesValue.map((v) => {
                const st = this.positions[String(v.id)]
                if (!st) return ""

                const cx = st.x * cell + cell / 2
                const cy = st.y * cell + cell / 2

                const seen = new Set()
                return (v.weapons || []).map((w) => {
                    const facing = String(w.facing || "swivel").toLowerCase()
                    const bounds = this.parseWeaponRangeBounds(w.rawRange, w.rangeFt, w.minRangeFt)
                    const key = `${facing}:${bounds.incFt}:${bounds.minFt}`
                    if (seen.has(key)) return ""
                    seen.add(key)

                    return this.buildRangeIncrementArcsSvg(cx, cy, st.heading, facing, bounds, cell, 30)
                }).join("")
            }).join("")
        } else if (this.previewArc && this.previewArc.facing) {
            const st = this.positions[String(this.previewArc.vehicleId)]
            if (st) {
                const cx = st.x * cell + cell / 2
                const cy = st.y * cell + cell / 2
                const bounds = this.parseWeaponRangeBounds(this.previewArc.rawRange, this.previewArc.rangeFt, 0)
                arcOverlay = this.buildRangeIncrementArcsSvg(
                    cx,
                    cy,
                    st.heading,
                    this.previewArc.facing,
                    bounds,
                    cell,
                    this.previewArc.arcDegrees || 30,
                    true
                )
            }
        }

        this.canvasTarget.innerHTML = `
      <svg viewBox="0 0 ${w} ${h}" class="w-full h-auto rounded border border-sky-300 bg-sky-50 select-none">
        ${gridLines}
        ${arcOverlay}
        ${shipTokens}
      </svg>
    `

        if (this.hasMoveBadgeTarget) {
            const { maxFt, remainingFt } = this.allowanceFor(activeId)
            this.moveBadgeTarget.textContent = `Move: ${remainingFt}/${maxFt} ft.`
            const outOfMove = remainingFt < this.squareFeetValue
            if (this.hasForwardBtnTarget) this.forwardBtnTarget.disabled = outOfMove
            if (this.hasFullAheadBtnTarget) this.fullAheadBtnTarget.disabled = outOfMove
        }

        if (this.hasHelmFormTarget && this.hasHelmSelectTarget) {
            const active = this.vehiclesValue.find((v) => String(v.id) === activeId)
            this.helmFormTarget.action = active ? `/vehicles/${active.id}/assign_helmsman` : "#"

            const select = this.helmSelectTarget
            select.innerHTML = ""
            select.add(new Option("Unassigned (+0)", ""))

                ; (active?.crew || []).forEach((member) => {
                    const sign = member.mod >= 0 ? `+${member.mod}` : `${member.mod}`
                    const opt = new Option(`${member.name} (${sign})`, String(member.id))
                    if (String(active.helmsmanId || "") === String(member.id)) opt.selected = true
                    select.add(opt)
                })
        }

        if (this.hasStatusLineTarget) {
            const active = this.vehiclesValue.find((v) => String(v.id) === activeId)
            const st = active ? this.positions[String(active.id)] : null
            const dirLabel = DIRECTIONS.find((d) => d.deg === st?.heading)?.label || "N"
            const windLabel = DIRECTIONS.find((d) => d.deg === this.windHeading)?.label || "E"
            const { pointLabel } = this.allowanceFor(activeId)
            const others = this.vehiclesValue
                .filter((v) => String(v.id) !== activeId)
                .map((v) => {
                    const dist = this.distanceFeet(activeId, v.id)
                    const valid = this.validFacingsBetween(activeId, v.id, 30)
                        .filter((f) => f !== "swivel")
                        .map((f) => f.toUpperCase())
                    const arcTag = valid.length ? ` [${valid.join("/")}]` : " [Swivel only]"
                    return `${v.name}: ${dist} ft.${arcTag}`
                })
                .join(" · ")

            this.statusLineTarget.textContent = active && st
                ? `${active.name} (${st.x + 1}, ${st.y + 1}) Heading ${dirLabel} · Wind → ${windLabel} (${pointLabel})${others ? " — " + others : ""}`
                : ""
        }

        this.renderAdvantageOrder()
    }

    setEncounterDistance(event) {
        const distFt = Number(event.detail?.distanceFt)
        if (!distFt || distFt < 0) return

        const squares = Math.round(distFt / this.squareFeetValue)
        const midX = Math.floor(this.gridColsValue / 2)
        const midY = Math.floor(this.gridRowsValue / 2)
        const halfSpan = Math.floor(squares / 2)

        this.vehiclesValue.forEach((v, idx) => {
            const isLeftSide = idx % 2 === 0
            const rowOffset = Math.floor(idx / 2) * 15
            const x = isLeftSide
                ? Math.max(midX - halfSpan, 2)
                : Math.min(midX + (squares - halfSpan), this.gridColsValue - 3)

            this.positions[String(v.id)] = {
                x,
                y: Math.min(Math.max(midY - 15 + rowOffset, 5), this.gridRowsValue - 10),
                heading: isLeftSide ? 90 : 270,
                movedFt: 0
            }
        })

        this.commitAndRefresh()
    }

    updateAdvantage(event) {
        const prevStarted = this.setupStarted
        const prevAdvantageId = this.advantageId
        this.advantageId = event.detail?.advantageId || null
        this.setupStarted = Boolean(event.detail?.started)

        // Default the active helm selector to the ship that must move FIRST (non-advantage)
        // whenever Round 1 starts or Tactical Advantage changes hands on a new round
        const advantageChanged = String(prevAdvantageId || "") !== String(this.advantageId || "")
        if (this.setupStarted && this.advantageId && (!prevStarted || advantageChanged) && this.hasShipSelectTarget) {
            const firstMover = this.vehiclesValue.find((v) => String(v.id) !== String(this.advantageId))
            if (firstMover) this.shipSelectTarget.value = String(firstMover.id)
        }

        this.renderMap()
    }

    renderAdvantageOrder() {
        if (!this.hasAdvantageBadgeTarget) return

        if (!this.advantageId) {
            this.advantageBadgeTarget.textContent = "Helm Order: Roll Setup Advantage"
            this.advantageBadgeTarget.className = "rounded bg-gray-100 border border-gray-300 px-2 py-1 font-mono text-[11px] font-semibold text-gray-700"
            return
        }

        const advShip = this.vehiclesValue.find((v) => String(v.id) === String(this.advantageId))
        const otherShips = this.vehiclesValue.filter((v) => String(v.id) !== String(this.advantageId))
        const allOthersMoved = otherShips.every((v) => (this.positions[String(v.id)]?.movedFt || 0) > 0)
        const activeIsAdv = String(this.activeVehicleId()) === String(this.advantageId)

        if (activeIsAdv && !allOthersMoved) {
            this.advantageBadgeTarget.textContent = `★ ${advShip?.name} holds Advantage (moves LAST — waiting on opponent)`
            this.advantageBadgeTarget.className = "rounded bg-amber-50 border border-amber-300 px-2 py-1 font-mono text-[11px] font-bold text-amber-900"
        } else if (activeIsAdv && allOthersMoved) {
            this.advantageBadgeTarget.textContent = `★ ${advShip?.name} holds Advantage — Your Reactive Helm Turn`
            this.advantageBadgeTarget.className = "rounded bg-emerald-50 border border-emerald-300 px-2 py-1 font-mono text-[11px] font-bold text-emerald-900"
        } else {
            this.advantageBadgeTarget.textContent = `Moves First (★ ${advShip?.name} holds Advantage)`
            this.advantageBadgeTarget.className = "rounded bg-sky-50 border border-sky-200 px-2 py-1 font-mono text-[11px] font-semibold text-sky-900"
        }
    }

    updateEnvironment(event) {
        const { windHeading, sailMult, weatherLabel } = event.detail || {}
        if (typeof windHeading === "number") {
            this.windHeading = windHeading
            if (this.hasWindSelectTarget) this.windSelectTarget.value = String(windHeading)
        }
        if (typeof sailMult === "number") {
            this.weatherSailMult = sailMult
        }
        if (weatherLabel) {
            this.weatherLabel = weatherLabel
        }
        this.commitAndRefresh()
    }
}
