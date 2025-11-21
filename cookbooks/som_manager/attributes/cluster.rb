# Cookbook Name:: som-manager
# Attributes:: cluster
# Author:: Som <info@som.com

# Cluster settings
default['ossec']['conf']['cluster'] = {
    'name' => 'som',
    'node_name' => 'node01',
    'node_type' => 'master',
    'key' => '',
    'port' => 1516,
    'bind_addr' => '0.0.0.0',
    'nodes' => {
        'node' => "NODE_IP"
    },
    'hidden' => false,
    'disabled' => true
}
