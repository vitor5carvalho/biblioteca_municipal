class PasswordMailer < ApplicationMailer
  default from: 'nao-responda@biblioteca.com'

  def reset_email
    @bibliotecario = params[:bibliotecario]
    @token = params[:token]
    
    mail(to: @bibliotecario.email, subject: 'Instruções para Recuperação de Senha')
  end
end