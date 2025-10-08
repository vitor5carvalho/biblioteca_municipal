# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_10_04_230514) do
  create_table "autors", force: :cascade do |t|
    t.string "nome"
    t.string "nacionalidade"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "bibliotecarios", force: :cascade do |t|
    t.string "nome"
    t.string "email"
    t.string "password_digest"
    t.boolean "senha_provisoria"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.boolean "supervisor"
  end

  create_table "categorias", force: :cascade do |t|
    t.string "nome"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "emprestimos", force: :cascade do |t|
    t.integer "usuario_biblioteca_id", null: false
    t.integer "livro_id", null: false
    t.date "data_emprestimo"
    t.date "data_devolucao"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "status"
    t.index ["livro_id"], name: "index_emprestimos_on_livro_id"
    t.index ["usuario_biblioteca_id"], name: "index_emprestimos_on_usuario_biblioteca_id"
  end

  create_table "livros", force: :cascade do |t|
    t.string "titulo"
    t.integer "autor_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "categoria_id", null: false
    t.string "status"
    t.text "observacoes"
    t.index ["autor_id"], name: "index_livros_on_autor_id"
    t.index ["categoria_id"], name: "index_livros_on_categoria_id"
  end

  create_table "usuario_bibliotecas", force: :cascade do |t|
    t.string "nome_completo", null: false
    t.string "cpf", null: false
    t.string "telefone", null: false
    t.string "email", null: false
    t.string "senha_emprestimo", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cpf"], name: "index_usuario_bibliotecas_on_cpf", unique: true
  end

  add_foreign_key "emprestimos", "livros"
  add_foreign_key "emprestimos", "usuario_bibliotecas"
  add_foreign_key "livros", "autors"
  add_foreign_key "livros", "categorias"
end
