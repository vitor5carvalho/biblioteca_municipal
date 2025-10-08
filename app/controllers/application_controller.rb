class ApplicationController < ActionController::Base
  
  helper_method :bibliotecario_atual, :bibliotecario_logado?

  private

  def bibliotecario_atual
    if session[:bibliotecario_id]
      @bibliotecario_atual ||= Bibliotecario.find_by(id: session[:bibliotecario_id])
    end
  end

  def bibliotecario_logado?
    bibliotecario_atual.present?
  end

  def autenticar_bibliotecario!
    unless bibliotecario_logado?
      redirect_to login_path, alert: "Você precisa estar logado para acessar esta página."
    end
  end
end
