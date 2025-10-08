class SessaoController < ApplicationController
  def new
  end

  def create
    bibliotecario = Bibliotecario.find_by(email: params[:email])

    if bibliotecario&.authenticate(params[:password])
      session[:bibliotecario_id] = bibliotecario.id

      if bibliotecario.senha_provisoria?
        redirect_to edit_bibliotecario_path(bibliotecario), notice: "Defina uma nova senha para continuar."
      else
        redirect_to root_path, notice: "Login realizado com sucesso!"
      end
    else
      flash.now[:alert] = "E-mail ou senha inválidos"
      render :new
    end
  end

  def destroy
    session[:bibliotecario_id] = nil
    redirect_to login_path, notice: "Logout realizado com sucesso!"
  end
end
