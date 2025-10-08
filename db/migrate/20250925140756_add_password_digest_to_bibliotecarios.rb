class AddPasswordDigestToBibliotecarios < ActiveRecord::Migration[8.0]
  def change
    add_column :bibliotecarios, :password_digest, :string unless column_exists?(:bibliotecarios, :password_digest)
  end
end
