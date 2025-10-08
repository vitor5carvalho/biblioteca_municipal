class AddSupervisorToBibliotecarios < ActiveRecord::Migration[8.0]
  def change
    add_column :bibliotecarios, :supervisor, :boolean
  end
end
