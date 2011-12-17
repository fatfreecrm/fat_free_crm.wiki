$:.unshift(File.expand_path('./lib', ENV['rvm_path'])) # Add RVM's lib directory to the load path.
require "rvm/capistrano"                  # Load RVM's capistrano plugin.
require "bundler/capistrano"

set :application, (exists?(:edge) ? "ffcrm-edge" : "ffcrm")
set :user, 'fat_free_crm'
set :group, 'www-data'
set :domain, 'www.fatfreecrm.com'

set :rvm_ruby_string, 'ruby-1.9.2-p290'

set :scm, :git

role :web, domain
role :app, domain
role :db,  domain, :primary => true

set :repository,  "git://github.com/fatfreecrm/fat_free_crm_guides.git"

if exists?(:edge)
  set :branch, "master"
else
  set :branch, "0.10.1-rc3"
end

set :deploy_to,   "/opt/guides/#{application}"
set :deploy_via,  :remote_cache
set :use_sudo,    false

default_run_options[:pty] = true
set :ssh_options, { :forward_agent => true }

namespace :deploy do
  desc "Builds static html for guides"
  task :build_guides do
    cmd = "cd #{release_path} && bundle exec guides build --clean --ga"
    if exists?(:edge)
      cmd << " --edge"
    end
    run cmd
  end

  desc "Symlink shared configs and folders on each release."
  task :symlink_shared do
    if exists?(:edge)
      run "ln -nfs #{shared_path}/config/robots.txt #{release_path}/output/robots.txt"
    else
      run "ln -nfs #{shared_path}/legacy #{release_path}/output/legacy"
    end
  end
end

after 'deploy:update_code', 'deploy:build_guides'
after 'deploy:build_guides', 'deploy:symlink_shared'
