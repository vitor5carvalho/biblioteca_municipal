class UsuarioMailer < ApplicationMailer
end
class UsuarioMailer < ApplicationMailer
  default from: ENV['EMAIL_USERNAME']

  def enviar_senha(bibliotecario, senha)
    @bibliotecario = bibliotecario
    @senha = senha
    mail(to: @bibliotecario.email, subject: 'Sua senha de acesso')
  end

  def recuperar_senha(bibliotecario, token)
    @bibliotecario = bibliotecario
    @token = token
    mail(to: @bibliotecario.email, subject: 'Recuperação de senha')
  end
end
