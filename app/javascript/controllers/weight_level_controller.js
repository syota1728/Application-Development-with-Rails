import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["slider", "label", "low", "mid", "high"]

  connect() {
    this.levels = ["低重量", "中重量", "高重量"]
  }

  change() {
    const index = parseInt(this.sliderTarget.value)
    this.labelTarget.textContent = this.levels[index]

    const weight = this.weightForLevel(index)
    if (weight === null) return

    const inputs = this.element.querySelectorAll("input.inline-input[name*='weight']")
    inputs.forEach(input => {
      input.value = weight
      input.dispatchEvent(new Event("change", { bubbles: true }))
    })
  }

  weightForLevel(index) {
    const targets = [this.lowTarget, this.midTarget, this.highTarget]
    const val = parseFloat(targets[index].value)
    return isNaN(val) ? null : val
  }
}
