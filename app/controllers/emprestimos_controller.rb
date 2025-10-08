class EmprestimosController < ApplicationController
  before_action :set_emprestimo, only: %i[ show edit update destroy devolver ]
  before_action :autenticar_bibliotecario!

  def index
    emprestimos = Emprestimo.where(status: 'ativo').includes(:livro, :usuario_biblioteca)

    if params[:query].present?
      query = "%#{params[:query]}%"
      emprestimos = emprestimos.joins(:livro, :usuario_biblioteca)
                               .where("livros.titulo ILIKE ? OR usuario_bibliotecas.nome_completo ILIKE ?", query, query)
    end

    @emprestimos = emprestimos.order(data_emprestimo: :desc)
  end

  def show
  end

  def new
    @emprestimo = Emprestimo.new
    recarregar_dados_do_formulario
  end

  def create
    @emprestimo = Emprestimo.new(emprestimo_params)
    
    begin
      usuario = UsuarioBiblioteca.find(emprestimo_params[:usuario_biblioteca_id])
    rescue ActiveRecord::RecordNotFound
      @emprestimo.errors.add(:usuario_biblioteca_id, "deve ser selecionado")
      recarregar_dados_do_formulario
      render :new, status: :unprocessable_entity
      return
    end
    
    senha_digitada = params[:emprestimo][:senha_emprestimo_digitada]

    if usuario.senha_emprestimo == senha_digitada
      @emprestimo.status = 'ativo'
      if @emprestimo.save
        @emprestimo.livro.update(status: 'emprestado')
        redirect_to emprestimos_path, notice: 'Empréstimo realizado com sucesso.'
      else
        recarregar_dados_do_formulario
        render :new, status: :unprocessable_entity
      end
    else
      @emprestimo.errors.add(:base, "Senha de empréstimo incorreta!")
      recarregar_dados_do_formulario
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
    @livros = Livro.where(status: 'disponivel').or(Livro.where(id: @emprestimo.livro_id)).order(:titulo)
    @usuarios = UsuarioBiblioteca.order(:nome_completo)
  end
  
  def update
    if @emprestimo.update(emprestimo_params)
      redirect_to @emprestimo, notice: 'Empréstimo atualizado com sucesso.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @emprestimo.livro.update(status: 'disponivel')
    @emprestimo.destroy!
    redirect_to emprestimos_path, notice: "Registro de empréstimo apagado com sucesso."
  end

  def devolver
    if @emprestimo.update(status: 'devolvido')
      @emprestimo.livro.update(status: 'disponivel')
      redirect_to emprestimos_path, notice: 'Livro devolvido com sucesso.'
    else
      redirect_to emprestimos_path, alert: 'Não foi possível processar a devolução.'
    end
  end

  def relatorio
    @emprestimos_atrasados = Emprestimo.where(status: 'ativo')
                                       .where("data_devolucao < ?", Date.current)
                                       .includes(:livro, :usuario_biblioteca)
                                       .order(data_devolucao: :asc)
  end

  private

  def recarregar_dados_do_formulario
    @livros_disponiveis = Livro.where(status: 'disponivel').order(:titulo)
    @usuarios = UsuarioBiblioteca.order(:nome_completo)
  end

  def set_emprestimo
    @emprestimo = Emprestimo.find(params[:id])
  end

  def emprestimo_params
    params.require(:emprestimo).permit(:livro_id, :usuario_biblioteca_id, :data_emprestimo, :data_devolucao)
  end
end