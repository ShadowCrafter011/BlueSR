import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="reload"
export default class extends Controller {
  static values = {
    timeout: Number
  }

  connect() {
    this.interval = setInterval(this.reload.bind(this), this.timeoutValue * 1000);
  }

  disconnect() {
    clearInterval(this.interval);
  }

  reload() {
    this.element.reload();
  }
}
