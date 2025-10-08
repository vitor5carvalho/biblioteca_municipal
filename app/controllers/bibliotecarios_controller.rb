class BibliotecariosController < ApplicationController
  before_action :autenticar_bibliotecario!
  before_action :set_bibliotecario, only: %i[ show edit update destroy ]
  before_action :require_supervisor, except: %i[ edit update ]

  def index
    @bibliotecarios = Bibliotecario.order(:nome)
  end

  def show
  end

  def new
    @bibliotecario = Bibliotecario.new
  end

  def edit
    unless @bibliotecario == bibliotecario_atual || bibliotecario_atual.supervisor?
      redirect_to root_path, alert: "Acesso não autorizado." and return
    end
  end

  def create
    @bibliotecario = Bibliotecario.new(bibliotecario_params)
    senha_provisoria_gerada = SecureRandom.hex(4)
    @bibliotecario.password = senha_provisoria_gerada
    @bibliotecario.password_confirmation = senha_provisoria_gerada
    @bibliotecario.senha_provisoria = true
    if @bibliotecario.save
      redirect_to bibliotecarios_path, notice: "Bibliotecário cadastrado! A senha provisória é: #{senha_provisoria_gerada}"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if !bibliotecario_atual.supervisor?
      params[:bibliotecario].delete(:supervisor)
    end
    if @bibliotecario.update(bibliotecario_params_update)
      if @bibliotecario.senha_provisoria? && params[:bibliotecario][:password].present?
        @bibliotecario.update_column(:senha_provisoria, false)
      end
      redirect_to bibliotecarios_path, notice: "Dados atualizados com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @bibliotecario == bibliotecario_atual
      redirect_to bibliotecarios_path, alert: "Você não pode apagar a sua própria conta."
    else
      @bibliotecario.destroy!
      redirect_to bibliotecarios_path, notice: "Bibliotecário removido com sucesso."
    end
  end

  private
    def set_bibliotecario
      @bibliotecario = Bibliotecario.find(params[:id])
    end

    def require_supervisor
      unless bibliotecario_atual.supervisor?
        redirect_to root_path, alert: "Acesso não autorizado." and return
      end
    end

    def bibliotecario_params
      params.require(:bibliotecario).permit(:nome, :email, :supervisor)
    end

    def bibliotecario_params_update
      if params[:bibliotecario][:password].blank? && params[:bibliotecario][:password_confirmation].blank?
        params[:bibliotecario].delete(:password)
        params[:bibliotecario].delete(:password_confirmation)
      end
      params.require(:bibliotecario).permit(:nome, :email, :supervisor, :password, :password_confirmation)
    end
end