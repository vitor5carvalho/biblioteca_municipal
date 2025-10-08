module SessaoHelper
  def bibliotecario_atual
    @bibliotecario_atual ||= Bibliotecario.find_by(id: session[:bibliotecario_id]) if session[:bibliotecario_id]
  end

  def bibliotecario_logado?
    bibliotecario_atual.present?
  end

  def require_login
    unless bibliotecario_logado?
      redirect_to login_path, alert: "Você precisa estar logado para acessar esta página."
    end
  end
end