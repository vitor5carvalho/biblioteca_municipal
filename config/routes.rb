Rails.application.routes.draw do
  get "recuperacao_senhas/new"
  get "recuperacao_senhas/create"
  get "recuperacao_senhas/edit"
  get "recuperacao_senhas/update"
  get "password_resets/new"
  get "password_resets/create"
  get "password_resets/edit"
  get "password_resets/update"
  root "livros#index"

  if Rails.env.development?
    mount LetterOpenerWeb::Engine, at: "/letter_opener"
  end
  get "up" => "rails/health#show", as: :rails_health_check

  get "/login", to: "sessoes#new"
  post "/login", to: "sessoes#create"
  get "/logout", to: "sessoes#destroy"


  resources :categorias
  resources :livros
  resources :autors, path: 'autores' 
  resources :usuario_bibliotecas
  resources :bibliotecarios

  resources :emprestimos do
    member do
      
      patch :devolver
    end
    collection do
      
      get :relatorio
      get :busca_usuario
    end
  end

  
  resources :password_resets, only: [:new, :create, :edit, :update]
  resources :recuperacao_senhas, only: [:new, :create, :edit, :update]

  
end