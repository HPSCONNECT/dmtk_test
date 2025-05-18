import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.element.addEventListener('show.bs.modal', () => {
      const token = document.querySelector("meta[name='csrf-token']").content
      this.element.querySelectorAll("form input[name='authenticity_token']").forEach(input => {
        input.value = token
      })
    })
  }
}
