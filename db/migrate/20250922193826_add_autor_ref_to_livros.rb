class AddAutorRefToLivros < ActiveRecord::Migration[8.0]
  def change
    #add_reference :livros, :autor, null: false, foreign_key: true
  end
end
