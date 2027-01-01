import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="countdown"
export default class extends Controller {
  static values = {
    timeLeft: Number
  }

  connect() {
    this.update();
    this.interval = setInterval(this.update.bind(this), 1000);
  }

  disconnect() {
    clearInterval(this.interval);
  }

  update() {
    if (this.timeLeftValue <= 0) {
      this.element.innerText = "00:00";
      return;
    }

    let seconds = this.timeLeftValue % 60;
    let minutes = Math.floor((this.timeLeftValue - seconds) / 60);
    let text = minutes.toString().padStart(2, "0") + ":" + seconds.toString().padStart(2, "0");
    this.element.innerText = text;
    this.timeLeftValue -= 1;
  }
}
