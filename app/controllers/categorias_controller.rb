class CategoriasController < ApplicationController
  before_action :set_categoria, only: %i[ show edit update destroy ]
  before_action :autenticar_bibliotecario!

  def index
    @categorias = Categoria.all.order(:nome)
  end

  def show
  end

  def new
    @categoria = Categoria.new
  end

  def edit
  end

  def create
    @categoria = Categoria.new(categoria_params)
    if @categoria.save
      redirect_to categorias_url, notice: "Categoria criada com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @categoria.update(categoria_params)
      redirect_to categorias_url, notice: "Categoria atualizada com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @categoria.destroy!
    redirect_to categorias_url, notice: "Categoria apagada com sucesso."
  end

  private
    def set_categoria
      @categoria = Categoria.find(params[:id])
    end

    def categoria_params
      params.require(:categoria).permit(:nome)
    end
end