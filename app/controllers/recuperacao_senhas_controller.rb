class RecuperacaoSenhasController < ApplicationController
  # GET /recuperacao_senhas/new
  def new
    # Apenas mostra o formulário para inserir o email
  end

  # POST /recuperacao_senhas
  def create
    @bibliotecario = Bibliotecario.find_by(email: params[:email])
    if @bibliotecario
      token = @bibliotecario.gerar_token_redefinicao!
      
      # AGORA ENVIAMOS O E-MAIL DE VERDADE (em modo de teste)
      PasswordResetMailer.with(bibliotecario: @bibliotecario, token: token).reset_email.deliver_now
      
      redirect_to login_path, notice: "Se o e-mail estiver no nosso sistema, receberá um link para redefinir a senha."
    else
      # Usamos flash.now para que a mensagem de erro apareça na mesma página
      flash.now[:alert] = "Email não encontrado."
      render :new, status: :unprocessable_entity
    end
  end

  # GET /recuperacao_senhas/:id/edit
  def edit
    @bibliotecario = Bibliotecario.find_by(reset_password_token: params[:id])
    unless @bibliotecario&.token_valido?(params[:id])
      redirect_to new_recuperacao_senha_path, alert: "Token inválido ou expirado. Tente novamente."
    end
  end

  # PATCH /recuperacao_senhas/:id
  def update
    @bibliotecario = Bibliotecario.find_by(reset_password_token: params[:id])
    if @bibliotecario&.token_valido?(params[:id])
      # Usamos 'password_params' que agora valida a confirmação
      if @bibliotecario.update(password_params)
        # O método update já salva. A linha abaixo é redundante mas garante a limpeza.
        @bibliotecario.redefinir_senha!(@bibliotecario.password)
        redirect_to login_path, notice: "Senha redefinida com sucesso. Faça login."
      else
        # Se a validação falhar (ex: senhas não batem), renderiza o form de novo
        render :edit, status: :unprocessable_entity
      end
    else
      redirect_to new_recuperacao_senha_path, alert: "Token inválido ou expirado."
    end
  end

  private

  # Adicionámos o método password_params para validar os dois campos de senha
  def password_params
    params.require(:bibliotecario).permit(:password, :password_confirmation)
  end
end

