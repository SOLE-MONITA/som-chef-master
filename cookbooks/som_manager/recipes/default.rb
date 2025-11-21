# Cookbook Name:: som-manager
# Recipe:: default
# Author:: Som <info@som.com>

include_recipe 'som_manager::prerequisites'
include_recipe 'som_manager::repository'
include_recipe 'som_manager::manager'
