class PasswordResetMailer < ApplicationMailer
 def reset_email
   @bibliotecario = params[:bibliotecario]
   @token = params[:token]
   mail(to: @bibliotecario.email, subject: 'Instruções para Redefinição de Senha')
 end
end
    
