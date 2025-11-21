# frozen_string_literal: true

# Cookbook Name:: elastic-stack
# Attributes:: versions
# Author:: Som <info@som.com>

# ELK
default['elk']['major_version'] = '7.x'
default['elk']['patch_version'] = '7.11.2'

# Som
default['som']['major_version'] = '4.x'
default['som']['minor_version'] = '4.4'
default['som']['patch_version'] = '4.4.0'

# Kibana
default['som']['kibana_plugin_version'] = '4.4.0_7.10.2'
