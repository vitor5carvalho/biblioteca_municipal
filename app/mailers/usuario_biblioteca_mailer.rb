class UsuarioBibliotecaMailer < ApplicationMailer
  default from: 'nao-responda@biblioteca.com'

  def comunicar_senha(usuario)
    @usuario = usuario
    @senha = usuario.senha_emprestimo

    mail(to: @usuario.email, subject: 'Sua Senha de Empréstimo - Biblioteca Municipal')
  end
end