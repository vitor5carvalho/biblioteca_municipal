class Emprestimo < ApplicationRecord
  belongs_to :usuario_biblioteca
  belongs_to :livro
  
  before_create :definir_datas_padrao

  validates :usuario_biblioteca, :livro, presence: true
  validate :livro_deve_estar_disponivel, on: :create

  private

  def definir_datas_padrao
    self.data_emprestimo ||= Date.today
    self.data_devolucao ||= calcular_15_dias_uteis(self.data_emprestimo)
  end

  def calcular_15_dias_uteis(data)
    dias_uteis = 0
    dia = data
    while dias_uteis < 15
      dia += 1.day
      dias_uteis += 1 unless dia.saturday? || dia.sunday?
    end
    dia
  end

  def livro_deve_estar_disponivel
    unless livro&.status == 'disponivel'
      errors.add(:livro, "não está disponível no momento")
    end
  end
end