# frozen_string_literal: true

# Cookbook Name:: opendistro
# Attributes:: versions
# Author:: Som <info@som.com>

# Elastic Stack
default['elk']['patch_version'] = '7.10.2'

# Opendistro
default['odfe']['patch_version'] = '1.13.2'

# Som
default['som']['major_version'] = '4.x'
default['som']['minor_version'] = '4.4'
default['som']['patch_version'] = '4.4.0'

# Kibana
default['som']['kibana_plugin_version'] = '4.4.0_7.10.2'

# Search guard
default['searchguard']['version'] = '1.8'
