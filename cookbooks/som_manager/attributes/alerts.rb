# Cookbook Name:: som-manager
# Attributes:: alerts
# Author:: Som <info@som.com

default['ossec']['conf']['alerts'] = {
    'log_alert_level' => 3,
    'email_alert_level' => 12
}