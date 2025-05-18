import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modalText"]

  openModal(event) {
    const button = event.currentTarget
    const planName = button.dataset.plan
    const currentURL = window.location.pathname;
    const lang = currentURL.split('/')[1];
    let labels = {}

    if(lang == 'ja'){
      labels = localeDataJA.js
      this.modalTextTarget.textContent = `${planName} ${labels.do_you_buy} ?`
    } else {
      labels = localeDataEN.js
      this.modalTextTarget.textContent = `${labels.do_you_buy} ${planName} ?`
    }

    // モーダル内のhidden inputをDOMから直接取得
    const hiddenPlan = document.querySelector("#confirmModal input[name='plan']")
    if (hiddenPlan) {
      hiddenPlan.value = planName
    }
  }
}
