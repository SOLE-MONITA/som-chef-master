# Cookbook Name:: som-manager
# Attributes:: remote
# Author:: Som <info@som.com

# Remoted settings
default['ossec']['conf']['remote'] = {
    'connection' => 'secure',
    'port' => "1514",
    'protocol' => "tcp",
    'queue_size' => "131072"
}