class SessoesController < ApplicationController
  def new
  end

  def create
    bibliotecario = Bibliotecario.find_by(email: params[:email].downcase)
    
    if bibliotecario && bibliotecario.authenticate(params[:password])
      session[:bibliotecario_id] = bibliotecario.id
      
      if bibliotecario.senha_provisoria?
        redirect_to edit_bibliotecario_path(bibliotecario), notice: "Este é seu primeiro acesso. Por favor, atualize sua senha."
      else
        redirect_to root_path, notice: 'Login efetuado com sucesso!'
      end
    else
      flash.now[:alert] = 'Email ou senha inválidos'
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:bibliotecario_id] = nil
    redirect_to root_path, notice: 'Logout efetuado com sucesso!'
  end
end