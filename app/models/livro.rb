class Livro < ApplicationRecord
  has_many :emprestimos
  belongs_to :autor
  belongs_to :categoria

  validates :titulo, presence: true
  validates :autor_id, presence: { message: "é obrigatório" }
  validates :categoria_id, presence: { message: "é obrigatória" }
  
  has_many :emprestimos, dependent: :destroy
  def disponivel?
    !emprestimos.where("data_devolucao >= ?", Date.today).exists?
  end
end
