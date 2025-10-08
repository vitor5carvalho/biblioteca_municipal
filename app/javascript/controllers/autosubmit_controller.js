import { Controller } from "@hotwired/stimulus"

// Este controlador vai submeter o formulário com um pequeno atraso (debounce).
export default class extends Controller {
  // O método `search` será chamado a cada input do utilizador.
  search() {
    // Limpa qualquer temporizador anterior. Se o utilizador digitar rápido,
    // a pesquisa anterior é cancelada, e esperamos novamente.
    clearTimeout(this.timeout)

    // Cria um novo temporizador. A pesquisa só acontecerá depois de
    // 300 milissegundos de inatividade.
    this.timeout = setTimeout(() => {
      this.element.requestSubmit()
    }, 300)
  }
}

