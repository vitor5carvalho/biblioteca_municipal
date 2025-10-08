class LivrosController < ApplicationController
  before_action :set_livro, only: %i[ show edit update destroy ]
  before_action :autenticar_bibliotecario!

  def index
    livros = Livro.includes(:autor, :categoria)

    if params[:query].present?
      query_param = params[:query]
      query_text = "%#{query_param}%"
      
      # --- CORREÇÃO APLICADA AQUI ---
      # Trocámos os dois 'ILIKE' por 'LIKE' para ser compatível com SQLite3
      livros = livros.left_joins(:autor).where(
        "livros.id = :id OR livros.titulo LIKE :query OR autors.nome LIKE :query",
        id: query_param.to_i,
        query: query_text
      )
    end

    @livros = livros.order(:titulo)
  end

  def show
  end

  def new
    @livro = Livro.new
  end

  def edit
  end

  def create
    @livro = Livro.new(livro_params)
    if @livro.save
      redirect_to livros_url, notice: "Livro criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @livro.update(livro_params)
      redirect_to livros_url, notice: "Livro atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @livro.destroy!
    redirect_to livros_url, notice: "Livro apagado com sucesso."
  end

  private
    def set_livro
      @livro = Livro.find(params[:id])
    end

    def livro_params
      params.require(:livro).permit(:titulo, :autor_id, :categoria_id, :status, :observacoes)
    end
end

