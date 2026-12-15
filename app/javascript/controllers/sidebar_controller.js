import { Controller } from "@hotwired/stimulus"

const STORAGE_KEY = "heroes_sidebar_collapsed"

export default class extends Controller {
  static targets = ["drawer", "desktopSidebar", "openButton"]

  connect() {
    const collapsed = localStorage.getItem(STORAGE_KEY) === "true"
    this.applyDesktopState(collapsed)
  }

  open() {
    this.drawerTarget.classList.remove("hidden")
  }

  close() {
    this.drawerTarget.classList.add("hidden")
  }

  toggleDesktop() {
    const isCollapsed = this.desktopSidebarTarget.classList.contains("lg:hidden")
    const nextCollapsed = !isCollapsed
    localStorage.setItem(STORAGE_KEY, String(nextCollapsed))
    this.applyDesktopState(nextCollapsed)
  }

  applyDesktopState(collapsed) {
    if (this.hasDesktopSidebarTarget) {
      this.desktopSidebarTarget.classList.toggle("lg:flex", !collapsed)
      this.desktopSidebarTarget.classList.toggle("lg:hidden", collapsed)
    }

    if (this.hasOpenButtonTarget) {
      this.openButtonTarget.classList.toggle("hidden", !collapsed)
      this.openButtonTarget.classList.toggle("lg:inline-flex", collapsed)
    }

    const layoutOffset = document.querySelector(".lg\\:pl-72, [data-sidebar-offset]")
    if (layoutOffset) {
      layoutOffset.setAttribute("data-sidebar-offset", "")
      layoutOffset.classList.toggle("lg:pl-72", !collapsed)
      layoutOffset.classList.toggle("lg:pl-0", collapsed)
    }
  }
}
