import { Controller } from "@hotwired/stimulus"
import TomSelect from "tom-select"

// Conecta-se a data-controller="tomselect"
export default class extends Controller {
  connect() {
    // Inicializa o Tom Select no elemento HTML
    new TomSelect(this.element, {
      create: false, // Impede a criação de novas opções
      sortField: {
        field: "text",
        direction: "asc"
      }
    });
  }
}