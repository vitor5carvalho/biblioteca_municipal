class UsuarioBibliotecasController < ApplicationController
  before_action :set_usuario_biblioteca, only: %i[ show edit update destroy ]
  before_action :autenticar_bibliotecario!

  # GET /usuario_bibliotecas
  def index
    @usuario_bibliotecas = UsuarioBiblioteca.order(:nome_completo)
  end

  # GET /usuario_bibliotecas/1
  def show
  end

  # GET /usuario_bibliotecas/new
  def new
    @usuario_biblioteca = UsuarioBiblioteca.new
  end

  # GET /usuario_bibliotecas/1/edit
  def edit
  end

  # POST /usuario_bibliotecas
  def create
    @usuario_biblioteca = UsuarioBiblioteca.new(usuario_biblioteca_params)

    # --- AQUI ESTÁ A CORREÇÃO ---
    # Geramos uma senha de empréstimo aleatória e segura antes de salvar
    @usuario_biblioteca.senha_emprestimo = SecureRandom.hex(4)

    if @usuario_biblioteca.save
      redirect_to usuario_biblioteca_url(@usuario_biblioteca), notice: "Usuário criado com sucesso! A senha de empréstimo é: #{@usuario_biblioteca.senha_emprestimo}"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /usuario_bibliotecas/1
  def update
    if @usuario_biblioteca.update(usuario_biblioteca_params)
      redirect_to usuario_biblioteca_url(@usuario_biblioteca), notice: "Usuário atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /usuario_bibliotecas/1
  def destroy
    @usuario_biblioteca.destroy!
    redirect_to usuario_bibliotecas_url, notice: "Usuário apagado com sucesso."
  end

  private
    def set_usuario_biblioteca
      @usuario_biblioteca = UsuarioBiblioteca.find(params[:id])
    end

    def usuario_biblioteca_params
      params.require(:usuario_biblioteca).permit(:nome_completo, :cpf, :telefone, :email)
    end
end

