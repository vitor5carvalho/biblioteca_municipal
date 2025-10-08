class AddStatusToEmprestimos < ActiveRecord::Migration[8.0]
  def change
    add_column :emprestimos, :status, :string
  end
end
