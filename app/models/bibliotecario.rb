class Bibliotecario < ApplicationRecord
  # Ativa a autenticação segura de senha
  has_secure_password

  # Validações dos dados
  validates :nome, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }

  # A sua lógica de redefinição de senha (mantida)
  def gerar_token_redefinicao!
    token = SecureRandom.urlsafe_base64
    update(
      reset_password_token: token,
      reset_password_sent_at: Time.current
    )
    token
  end

  def token_valido?(token)
    self.reset_password_token == token && reset_password_sent_at > 30.minutes.ago
  end

  def redefinir_senha!(nova_senha)
    self.password = nova_senha
    self.reset_password_token = nil
    self.reset_password_sent_at = nil
    self.senha_provisoria = false
    save
  end
end