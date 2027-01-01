import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="countdown"
export default class extends Controller {
  static values = {
    lastFished: Number,
    cooldown: Number
  }

  connect() {
    this.update();
    this.interval = setInterval(this.update.bind(this), 1000);
  }

  disconnect() {
    clearInterval(this.interval);
  }

  update() {
    let current_seconds = Date.now() / 1000;
    let delta_time = this.cooldownValue - current_seconds + this.lastFishedValue;

    if (delta_time <= 0) {
      this.element.innerText = "00:00";
      return;
    }

    let seconds = Math.floor(delta_time % 60);
    let minutes = Math.floor((delta_time - seconds) / 60);
    let text = minutes.toString().padStart(2, "0") + ":" + seconds.toString().padStart(2, "0");
    this.element.innerText = text;
  }
}
