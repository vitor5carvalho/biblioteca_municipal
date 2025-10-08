class AddUniqueIndexToCpfInUsuarioBibliotecas < ActiveRecord::Migration[8.0]
  def change
    # A MÁGICA ESTÁ AQUI:
    # Esta linha verifica se o índice JÁ EXISTE antes de tentar criá-lo.
    # Se já existir, não faz nada e não dá erro.
    unless index_exists?(:usuario_bibliotecas, :cpf, unique: true)
      add_index :usuario_bibliotecas, :cpf, unique: true
    end
  end
end