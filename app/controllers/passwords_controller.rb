class PasswordsController < ApplicationController
  def new
  end

  def create
    @bibliotecario = Bibliotecario.find_by(email: params[:email])

    if @bibliotecario.present?
      @token = @bibliotecario.signed_id(purpose: "password_reset", expires_in: 15.minutes)
      PasswordMailer.with(bibliotecario: @bibliotecario, token: @token).reset_email.deliver_later
    end

    redirect_to login_path, notice: "Se o seu e-mail estiver no nosso sistema, você receberá um link para recuperação de senha."
  end

  def edit
    @bibliotecario = Bibliotecario.find_signed!(params[:id], purpose: "password_reset")
  rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to login_path, alert: "O seu link de recuperação de senha expirou ou é inválido. Por favor, tente novamente."
  end

  def update
    @bibliotecario = Bibliotecario.find_signed!(params[:id], purpose: "password_reset")

    if @bibliotecario.update(password_params)
     
      @bibliotecario.update(senha_provisoria: false) if @bibliotecario.senha_provisoria?
      
      redirect_to login_path, notice: "A sua senha foi alterada com sucesso. Por favor, faça o login."
    else
      render :edit, status: :unprocessable_entity
    end
  rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to login_path, alert: "O seu link de recuperação de senha expirou ou é inválido. Por favor, tente novamente."
  end

  private

  def password_params
    params.require(:bibliotecario).permit(:password, :password_confirmation)
  end
end