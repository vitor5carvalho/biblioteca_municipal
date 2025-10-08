class AddSenhaProvisoriaToBibliotecarios < ActiveRecord::Migration[8.0]
  def change
    unless column_exists?(:bibliotecarios, :senha_provisoria)
      add_column :bibliotecarios, :senha_provisoria, :string
    end
  end
end
