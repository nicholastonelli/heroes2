import { Controller } from "@hotwired/stimulus"

const DIRECTIONS = [
  { deg: 0,   label: "N",  dx: 0,  dy: -1 },
  { deg: 45,  label: "NE", dx: 1,  dy: -1 },
  { deg: 90,  label: "E",  dx: 1,  dy: 0  },
  { deg: 135, label: "SE", dx: 1,  dy: 1  },
  { deg: 180, label: "S",  dx: 0,  dy: 1  },
  { deg: 225, label: "SW", dx: -1, dy: 1  },
  { deg: 270, label: "W",  dx: -1, dy: 0  },
  { deg: 315, label: "NW", dx: -1, dy: -1 }
]

const SHIP_COLORS = ["#dc2626", "#2563eb", "#059669", "#d97706", "#7c3aed", "#0891b2"]

export default class extends Controller {
  
  static targets = ["canvas", "shipSelect", "statusLine", "windSelect", "moveBadge", "forwardBtn"]

  static values = {
    vehicles: Array,
    gridCols: { type: Number, default: 24 },
    gridRows: { type: Number, default: 14 },
    squareFeet: { type: Number, default: 50 }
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


  activeVehicleId() {
    return this.hasShipSelectTarget ? this.shipSelectTarget.value : String(this.vehiclesValue[0]?.id || "")
  }

  turnPort() {
    this.rotateShip(-45)
  }

  turnStarboard() {
    this.rotateShip(45)
  }

  rotateShip(deltaDeg) {
    const id = this.activeVehicleId()
    const state = this.positions[id]
    if (!state) return

    state.heading = (state.heading + deltaDeg + 360) % 360
    this.commitAndRefresh()
  }

  moveForward() {
    this.stepShip(1)
  }

  moveReverse() {
    this.stepShip(-1)
  }

  stepShip(sign) {
    const id = this.activeVehicleId()
    const state = this.positions[id]
    if (!state) return

    const dir = DIRECTIONS.find((d) => d.deg === state.heading) || DIRECTIONS[0]
    state.x = Math.min(Math.max(state.x + dir.dx * sign, 0), this.gridColsValue - 1)
    state.y = Math.min(Math.max(state.y + dir.dy * sign, 0), this.gridRowsValue - 1)
    this.commitAndRefresh()
  }

  resetMap() {
    sessionStorage.removeItem(this.storageKey())
    this.positions = {}
    this.ensureAllVehiclesPlaced()
    this.commitAndRefresh()
  }

  commitAndRefresh() {
    this.saveState()
    this.renderMap()
    this.broadcastPositions()
  }

  storageKey() {
    const ids = this.vehiclesValue.map((v) => v.id).sort((a, b) => a - b).join("-")
    return `heroes2:battle_map:${ids}`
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

  changeWind() {
    if (!this.hasWindSelectTarget) return
    this.windHeading = parseInt(this.windSelectTarget.value, 10) || 0
    this.commitAndRefresh()
  }

  onShipChange() {
    this.renderMap()
  }

  newRound() {
    Object.values(this.positions).forEach((st) => {
      st.movedFt = 0
    })
    this.commitAndRefresh()
  }

  parseSpeeds(speedStr) {
    const text = String(speedStr || "")
    const windMatch = text.match(/wind\s*(?:[×x*]\s*)?(\d+)/i)
    const oarMatch = text.match(/oars?\s*(?:[×x*]\s*)?(\d+)/i)
    const fallbackMatch = text.match(/(\d+)/)

    const windFt = windMatch ? parseInt(windMatch[1], 10) : (!oarMatch && fallbackMatch ? parseInt(fallbackMatch[1], 10) : 0)
    const oarFt = oarMatch ? parseInt(oarMatch[1], 10) : 0
    console.log(windFt, oarFt);
    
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
    const sailAllowance = Math.floor((windFt * point.mult) / this.squareFeetValue) * this.squareFeetValue
    const maxFt = Math.max(sailAllowance, oarFt)
    const movedFt = st.movedFt || 0
    return {
      maxFt,
      movedFt,
      remainingFt: Math.max(maxFt - movedFt, 0),
      pointLabel: point.label
    }
  }

  stepShip(sign) {
    const id = this.activeVehicleId()
    const state = this.positions[id]
    if (!state) return

    const { remainingFt } = this.allowanceFor(id)
    if (remainingFt < this.squareFeetValue) return

    const dir = DIRECTIONS.find((d) => d.deg === state.heading) || DIRECTIONS[0]
    const nextX = Math.min(Math.max(state.x + dir.dx * sign, 0), this.gridColsValue - 1)
    const nextY = Math.min(Math.max(state.y + dir.dy * sign, 0), this.gridRowsValue - 1)
    if (nextX === state.x && nextY === state.y) return

    state.x = nextX
    state.y = nextY
    state.movedFt = (state.movedFt || 0) + this.squareFeetValue
    this.commitAndRefresh()
  }

  ensureAllVehiclesPlaced() {
    const midY = Math.floor(this.gridRowsValue / 2)
    this.vehiclesValue.forEach((v, idx) => {
      const key = String(v.id)
      if (this.positions[key]) return

      // Place opposing sides on west vs. east edges facing each other
      const isLeftSide = idx % 2 === 0
      const rowOffset = Math.floor(idx / 2) * 2
      this.positions[key] = {
        x: isLeftSide ? 3 : Math.max(this.gridColsValue - 4, 4),
        y: Math.min(Math.max(midY - 2 + rowOffset, 1), this.gridRowsValue - 2),
        heading: isLeftSide ? 90 : 270
      }
    })
  }

  distanceFeet(idA, idB) {
    const a = this.positions[String(idA)]
    const b = this.positions[String(idB)]
    if (!a || !b) return null

    // D&D 3.5 grid distance (Chebyshev) scaled by squareFeet
    const squares = Math.max(Math.abs(a.x - b.x), Math.abs(a.y - b.y))
    return squares * this.squareFeetValue
  }

  broadcastPositions() {
    this.dispatch("updated", {
      detail: {
        positions: this.positions,
        squareFeet: this.squareFeetValue,
        directions: DIRECTIONS
      }
    })
  }

  renderMap() {
    if (!this.hasCanvasTarget) return

    const cols = this.gridColsValue
    const rows = this.gridRowsValue
    const cell = 32
    const w = cols * cell
    const h = rows * cell

    let gridLines = ""
    for (let c = 0; c <= cols; c++) {
      gridLines += `<line x1="${c * cell}" y1="0" x2="${c * cell}" y2="${h}" stroke="#bae6fd" stroke-width="1" />`
    }
    for (let r = 0; r <= rows; r++) {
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

      return `
        <g>
          ${ring}
          <g transform="translate(${cx}, ${cy}) rotate(${state.heading})">
            <polygon points="0,-11 8,9 0,5 -8,9" fill="${color}" stroke="#0f172a" stroke-width="1.5" />
          </g>
          <text x="${cx}" y="${cy + 21}" text-anchor="middle" font-size="10" font-weight="700" fill="#0f172a">
            ${v.name}
          </text>
        </g>
      `
    }).join("")

    this.canvasTarget.innerHTML = `
      <svg viewBox="0 0 ${w} ${h}" class="w-full h-auto rounded border border-sky-300 bg-sky-50 select-none">
        ${gridLines}
        ${shipTokens}
      </svg>
    `

    if (this.hasMoveBadgeTarget) {
      const { maxFt, remainingFt } = this.allowanceFor(activeId)
      this.moveBadgeTarget.textContent = `Move: ${remainingFt}/${maxFt} ft.`
      if (this.hasForwardBtnTarget) {
        this.forwardBtnTarget.disabled = remainingFt < this.squareFeetValue
      }
    }

    if (this.hasStatusLineTarget) {
      const active = this.vehiclesValue.find((v) => String(v.id) === activeId)
      const st = active ? this.positions[String(active.id)] : null
      const dirLabel = DIRECTIONS.find((d) => d.deg === st?.heading)?.label || "N"
      const windLabel = DIRECTIONS.find((d) => d.deg === this.windHeading)?.label || "E"
      const { pointLabel } = this.allowanceFor(activeId)
      const others = this.vehiclesValue
        .filter((v) => String(v.id) !== activeId)
        .map((v) => `${v.name}: ${this.distanceFeet(activeId, v.id)} ft.`)
        .join(" · ")

      this.statusLineTarget.textContent = active && st
        ? `${active.name} (${st.x + 1}, ${st.y + 1}) Heading ${dirLabel} · Wind → ${windLabel} (${pointLabel})${others ? " — " + others : ""}`
        : ""
    }
  }
}
