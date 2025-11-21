# Cookbook Name:: som-manager
# Attributes:: logging
# Author:: Som <info@som.com

# Choose between plain or json format (or both) for internal logs
default['ossec']['conf']['logging'] = {
    'log_format' => 'plain'
}