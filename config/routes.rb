Rails.application.routes.draw do
  # routes for Hist
  mount Hist::Engine => '/hist'

  devise_for :users
  mount Hydra::RoleManagement::Engine => '/'

  #get 'search/index'
  get 'search/:id' => 'vocabulary#search', as: :vocabulary_search_results
  get 'tree' => 'graph#tree', as: :tree
  get 'tree_data' => 'graph#tree_data', as: :tree_data
  get 'indented_tree' => 'graph#indented_tree', as: :indented_tree

  get 'about' => 'homepage#about', as: :about
  post 'about' => 'homepage#about', as: :reveal_emails
  get 'contact' => 'homepage#contact', as: :contact
  post 'contact' => 'homepage#contact'
  get 'feedback_complete' => 'homepage#feedback_complete', as: :feedback_complete

  get 'profile/:user_id/discussion/post_comment' => 'homepage#profile_post_comment', as: :profile_post_comment
  get 'profile/:user_id/discussion/edit_comment' => 'homepage#profile_edit_comment', as: :profile_edit_comment
  get 'profile/:user_id/discussion' => 'homepage#profile_discussion', as: :profile_discussion
  post 'profile/:user_id/update' => 'homepage#update_profile', as: :update_profile
  get 'profile/:user_id/block' => 'homepage#block_profile', as: :block_profile
  get 'profile/:user_id' => 'homepage#profile', as: :profile_for
  get 'profile' => 'homepage#profile', as: :profile

  # releases
  get 'releases' => 'release#index', as: :release
  #get 'releases/show/:release_id' => 'release#show', as: :release_show, constraints: { release_id: /.*/ }
  get 'releases/show/:release_id' => 'release#show', as: :release_show, constraints: { release_id: /[\d\.]+/ }
  #get '/:releases/show/:release_id' => 'release#version_release', constraints: { release_id: /[\d\.]+/, format: [:json, :csv] }
    
  

  # Archives releases
  get 'releases/archive/release_notes_2_1' => 'release#release_notes_2_1', as: :archive_release_2_1
  get 'releases/archive/release_notes_2_2' => 'release#release_notes_2_2', as: :archive_release_2_2
  get 'releases/archive/release_notes_2_3' => 'release#release_notes_2_3', as: :archive_release_2_3
  get 'releases/archive/release_notes_3_0' => 'release#release_notes_3_0', as: :archive_release_3_0
  get 'releases/archive/release_notes_3_1' => 'release#release_notes_3_1', as: :archive_release_3_1
  get 'releases/archive/release_notes_3_2' => 'release#release_notes_3_2', as: :archive_release_3_2

  # Autocomplete Routes
  get '/autocomplete/exact_match_lcsh', to: "autocomplete#lcsh_subject", as: :exact_match_lcsh_autocomplete
  get '/autocomplete/close_match_lcsh', to: "autocomplete#lcsh_subject", as: :close_match_lcsh_autocomplete
  get '/autocomplete/languages', to: "autocomplete#languages", as: :languages_autocomplete

  # Admin Routes
  post '/admin/version/new/:release_type' => 'admin#version_new', as: :version_publish_new
  post '/admin/version/publish/:release_identifier' => 'admin#version_publish', as: :version_publish, constraints: { release_identifier: /.*/ }
  get '/admin/version/manage' => 'admin#version_manage', as: :version_manage
  get '/admin/users/manage' => 'admin#user_manage', as: :user_manage
  post '/admin/users/update_role' => 'admin#user_update', as: :user_update
  post '/admin/users/:id/reset_link' => 'admin#user_reset_link', as: :user_reset_link
  post '/admin/version/publish' => 'admin#version_create', as: :version_publish_create
  get '/admin/site/reload' => 'admin#restart_application', as: :restart_application


  # Reconcile Routes
  get '/reconcile' => 'reconcile#index', as: :reconcile_index
  get '/reconcile/suggest' => 'reconcile#suggest', as: :reconcile_suggest

  # These should be next to last
  get ':vocab_id/new_term' => 'vocabulary#new', as: :vocabulary_term_new
  get ':vocab_id/new_term/:release_id' => 'vocabulary#new', as: :vocabulary_term_new_versioned, constraints: { release_id: /[\d\.]+/ }
  post ':vocab_id/new_term' => 'vocabulary#create', as: :vocabulary_term_create
  get ':vocab_id/:id/edit' => 'vocabulary#edit', as: :vocabulary_term_edit
  get ':vocab_id/:id/edit/:release_id' => 'vocabulary#edit', as: :vocabulary_term_edit_version, constraints: { release_id: /[\d\.]+/ }
  patch ':vocab_id/:id/update' => 'vocabulary#update', as: :vocabulary_term_update
  #patch ':vocab_id/:id/update_immediate' => 'vocabulary#update_immediate', as: :vocabulary_term_update_immediate
  delete ':vocab_id/:id/delete' => 'vocabulary#destroy', as: :vocabulary_term_delete
  delete ':vocab_id/:id/delete_version' => 'vocabulary#destroy_version', as: :vocabulary_term_delete_version
  get ':vocab_id/:id/restore' => 'vocabulary#restore', as: :vocabulary_term_restore
  get ':vocab_id/:id/replace' => 'vocabulary#replace', as: :replace

  get ':vocab_id/:id/history' => 'vocabulary#history', as: :vocabulary_term_history
  get ':vocab_id/:id/:release_id' => 'vocabulary#discussion', as: :edit_request_discussion, constraints: { release_id: /[\d\.]+/ }
  get ':vocab_id/:id/:release_id/post_comment' => 'vocabulary#post_comment', as: :edit_request_discussion_post_comment, constraints: { release_id: /[\d\.]+/ }
  get ':vocab_id/:id/:release_id/edit_comment' => 'vocabulary#edit_comment', as: :edit_request_discussion_edit_comment, constraints: { release_id: /[\d\.]+/ }

  post ':vocab_id/:id/:release_id/approve_release' => 'vocabulary#approve_release', as: :edit_request_approve_release, constraints: { release_id: /[\d\.]+/ }

  post ':vocab_id/:id/:release_id/unapprove_release' => 'vocabulary#unapprove_release', as: :edit_request_unapprove_release, constraints: { release_id: /[\d\.]+/ }

  post ':vocab_id/:id/:release_id/reject_release' => 'vocabulary#reject_release', as: :edit_request_reject_release, constraints: { release_id: /[\d\.]+/ }

  
  get ':vocab_id/:id/discussion' => 'vocabulary#discussion', as: :vocabulary_term_discussion  
  get ':vocab_id/:id/discussion/post_comment' => 'vocabulary#post_comment', as: :vocabulary_discussion_post_comment

  get ':vocab_id/:id/discussion/edit_comment' => 'vocabulary#edit_comment', as: :vocabulary_discussion_edit_comment

  #LCSH handling
  post '/add_lcsh' => 'vocabulary#add_new_LCSH', as: :vocabulary_add_lcsh
   
 #get '/:vocab_id/:release_id' => 'vocabulary#version_release', constraints: { release_id: /[\d\.]+/, format: [:json, :csv] }
  
  # These have to be last
  get ':id' => 'vocabulary#index', as: :vocabulary_index
  get ':vocab_id/:id' => 'vocabulary#show', as: :vocabulary_show


  #resources :vocabs_v3, only: [:index, :show], :path => '/v3'

  #resources :vocabs_v2, only: [:index, :show], :path => '/v2'

  #resources :vocabs, only: [:index, :show], :path => :terms


  root to: 'homepage#index'

end
