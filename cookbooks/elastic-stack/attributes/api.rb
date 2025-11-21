# frozen_string_literal: true

# Cookbook Name:: elastic-stack
# Attributes:: api
# Author:: Som <info@som.com>

default['kibana']['som_api_credentials'] = [
  {
    'id' => 'default',
    'url' => 'https://localhost',
    'port' => 55000,
    'username' => 'som',
    'password' => 'som',
  }
]
