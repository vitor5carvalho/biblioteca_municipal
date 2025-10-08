class UsuarioBiblioteca < ApplicationRecord
  # Se um utilizador for apagado, todos os seus empréstimos também serão.
  has_many :emprestimos, dependent: :destroy

  # Validações para garantir a qualidade dos dados
  validates :nome_completo, presence: true
  validates :telefone, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }
  
  # --- VALIDAÇÃO DE CPF ÚNICO ADICIONADA AQUI ---
  # Garante que o CPF esteja presente e seja único, com uma mensagem em português.
  validates :cpf, presence: true, uniqueness: { message: "já está em uso" }
end

