# db/migrate/20250923_create_emprestimos.rb
class CreateEmprestimos < ActiveRecord::Migration[7.0]
  def change
    create_table :emprestimos do |t|
      t.references :usuario_biblioteca, null: false, foreign_key: true
      t.references :livro, null: false, foreign_key: true
      t.date :data_emprestimo
      t.date :data_devolucao

      t.timestamps
    end
  end
end
