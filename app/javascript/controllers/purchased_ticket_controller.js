import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modalText", "hiddenPlan"]

  openModal(event) {
    const button = event.currentTarget
    const planName = button.dataset.plan
    const tickets = button.dataset.tickets

    this.modalTextTarget.textContent = `${planName} プランを購入しますか？`
    this.hiddenPlanTarget.value = planName
  }
}
