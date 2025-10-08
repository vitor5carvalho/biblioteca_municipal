class CreateBibliotecarios < ActiveRecord::Migration[8.0]
  def change
    create_table :bibliotecarios do |t|
      t.string :nome
      t.string :email
      t.string :password_digest
      t.boolean :senha_provisoria

      t.timestamps
    end
  end
end
