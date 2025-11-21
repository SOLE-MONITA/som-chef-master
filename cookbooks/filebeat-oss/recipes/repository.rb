# Cookbook Name:: filebeat-oss
# Recipe:: repository
# Author:: Som <info@som.com>

case node['platform']
when 'ubuntu', 'debian'
  package 'lsb-release'

  ohai 'reload lsb' do
    plugin 'lsb'
    subscribes :reload, 'package[lsb-release]', :immediately
  end

  apt_repository 'som' do
    key 'https://packages.som.com/key/GPG-KEY-SOM'
    uri "https://packages.som.com/#{node['som']['major_version']}/apt/"
    components ['main']
    distribution 'stable'
    action :add
    not_if {
      File.exist?('/etc/apt/sources.list.d/som.list')
    }
  end

  apt_update
when 'redhat', 'centos', 'amazon', 'fedora', 'oracle'
  yum_repository 'som' do
    description 'SOM Yum Repository - www.som.com'
    gpgcheck true
    gpgkey 'https://packages.som.com/key/GPG-KEY-SOM'
    enabled true 
    baseurl "https://packages.som.com/#{node['som']['major_version']}/yum/"
    action :create
  end
when 'opensuseleap', 'suse'
  zypper_repository 'som' do   
    description 'SOM Zypper Repository - www.som.com'
    gpgcheck true
    gpgkey 'https://packages.som.com/key/GPG-KEY-SOM'
    enabled true 
    baseurl "https://packages.som.com/#{node['som']['major_version']}/yum/"
    action :create
  end
else
  raise "Currently platforn not supported yet. Feel free to open an issue on https://www.github.com/som/som-chef if you consider that support for a specific OS should be added"
end