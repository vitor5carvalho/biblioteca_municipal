class AutorsController < ApplicationController
  before_action :set_autor, only: %i[ show edit update destroy ]

  def index
    @autores = Autor.all
  end

  def show
  end

  def new
    @autor = Autor.new
  end

  def edit
  end

  def create
    @autor = Autor.new(autor_params)

    respond_to do |format|
      if @autor.save
        format.html { redirect_to @autor, notice: "Autor criado com SUCESSO" }
        format.json { render :show, status: :created, location: @autor }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @autor.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @autor.update(autor_params)
        format.html { redirect_to @autor, notice: "Autor criado com SUCESSO", status: :see_other }
        format.json { render :show, status: :ok, location: @autor }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @autor.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @autor.destroy!

    respond_to do |format|
      format.html { redirect_to autors_path, notice: "O autor foi EXCLUIDO", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    
    def set_autor
      @autor = Autor.find(params.expect(:id))
    end

    def autor_params
      params.expect(autor: [ :nome, :nacionalidade ])
    end
end
