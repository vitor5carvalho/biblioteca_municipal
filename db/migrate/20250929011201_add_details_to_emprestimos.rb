class AddDetailsToEmprestimos < ActiveRecord::Migration[8.0]
  def change
    #add_reference :emprestimos, :livro, null: false, foreign_key: true
    #add_reference :emprestimos, :usuario_biblioteca, null: false, foreign_key: true
    #add_column :emprestimos, :data_emprestimo, :date
    #add_column :emprestimos, :data_devolucao, :date
    #add_column :emprestimos, :status, :string
  end
end
