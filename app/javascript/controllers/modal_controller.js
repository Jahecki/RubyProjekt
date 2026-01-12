import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["dialog"]

  connect() {
    console.log("Modal controller connected")
  }

  open(event) {
    if (event) event.preventDefault()
    this.dialogTarget.showModal()
    document.body.style.overflow = 'hidden' // Prevent background scrolling
  }

  close(event) {
    if (event) event.preventDefault()
    this.dialogTarget.close()
    document.body.style.overflow = '' // Restore background scrolling
  }

  clickOutside(event) {
    if (event.target === this.dialogTarget) {
      this.close(event)
    }
  }
}
