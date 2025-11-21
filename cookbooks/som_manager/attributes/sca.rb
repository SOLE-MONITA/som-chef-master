# Cookbook Name:: som-manager
# Attributes:: sca
# Author:: Som <info@som.com

default['ossec']['conf']['sca'] = {
    'enabled' => true,
    'scan_on_start' => true,
    'interval' => "12h",
    'skip_nfs' => true
}