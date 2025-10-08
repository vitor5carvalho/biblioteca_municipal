class Autor < ApplicationRecord
  has_many :livros, dependent: :destroy
end
