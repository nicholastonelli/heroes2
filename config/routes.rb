Rails.application.routes.draw do
  resources :feats
  resource :session
  resources :passwords, param: :token
  resources :character_slots
  resources :character_items
  resource :registration, only: [ :new, :create ]
  resource :profile, only: [ :edit, :update ]
  resources :user_messages, only: [ :new, :create ]
  resources :character_classes
  resources :races



  get "ogl", to: "pages#ogl", as: :ogl

  concern :vehicle_subresources do
    member do
      patch :adjust_section
      post :repair_all
      patch :assign_helmsman
      patch :assign_captain
    end
    resources :vehicle_weapons, only: [ :create, :update, :destroy ] do
      member do
        post :advance_reload
        post :attempt_reload
        post :fire
        patch :update_crew
        patch :assign_npc
        delete :unassign_npc
        post :reload_ammo
        patch :adjust_hp
      end
    end
  end

  resources :npcs do
  member do
    patch :assign
    patch :adjust_hp
    post :add_class_level
    delete :remove_class_level
    patch :update_skills
  end
  collection do
    post :pay_wages
  end
end

  resources :vehicles, concerns: :vehicle_subresources do
    collection do
      get :battle
      post :battle_attack
    end
    member do
      patch :battle_adjust_hp
    end
  end

  # Characters and everything owned by a specific character
  resources :characters do
    resources :character_items
    resources :npcs do
    collection do
      post :pay_wages
    end
    member do
      patch :assign
      patch :adjust_hp
    end
  end
    member do
      post :claim
    end
    resources :character_items, only: [ :create, :edit, :update, :destroy ] do
      member do
        post :consume
      end
    end
    resources :character_slots, only: [ :update ]
    resources :vehicles, concerns: :vehicle_subresources
    resources :loadouts, only: [ :create, :update, :destroy ] do
      member do
        post :equip
      end
      resources :loadout_slots, only: [ :update ]
    end
    resources :character_class_levels, only: %i[ create update destroy ]
    resources :character_feats, only: [ :create, :destroy ]
    resources :vehicles
    resources :character_assets, only: [ :create, :update, :destroy ] do
      collection do
        post :deposit
      end
      member do
        post :withdraw
      end
    end
  end

  # Global rulebook / system tables
  resources :items
  resources :slot_types
  resources :special_abilities, except: [ :show ]

  # Keep your existing health check, PWA, root, and avery routes below:
  get "up" => "rails/health#show", as: :rails_health_check
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker



  # Defines the root path route ("/")
  # root "posts#index"
  root "main_page#index"
  get "/character", to: redirect("/characters")

  get "/avery", to: "avery#index"
  get "/phearon", to: "phearon#index"
  get "/roberts", to: "roberts#index"
  get "/feargus", to: "feargus#index"

  get "/ritza", to: "ritza#index"
  get "/gerald", to: "gerald#index"
  get "/francis", to: "francis#index"
end
