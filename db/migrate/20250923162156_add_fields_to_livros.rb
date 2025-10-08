class AddFieldsToLivros < ActiveRecord::Migration[8.0]
  def change
    add_reference :livros, :categoria, null: false, foreign_key: true
    add_column :livros, :status, :string
    add_column :livros, :observacoes, :text
  end
end
