Rails.application.routes.draw do
  root to: "pages#home"
  get "/search", to: "songs#search"
  get "/songs/named/:name", to: "songs#search_two"
  # resources :songs
  # verb '/path', to: 'controller#action', as: :prefix
  # get '/songs', to: 'songs#index', as: :songs
  # post '/songs', to: 'songs#create'
  # get '/songs/new', to: 'songs#new', as: :new_song
  # get '/songs/:id', to: 'songs#show', as: :song
  # patch '/songs/:id', to: 'songs#update'
  # delete '/songs/:id', to: 'songs#destroy'
  # get '/songs/:id/edit', to: 'songs#edit', as: :edit_song
  resources :songs do
    resources :reviews, only: [:new, :create]
  end
end

# link
# songs_path
# form
# patch songs_path
# form
# post songs_path
