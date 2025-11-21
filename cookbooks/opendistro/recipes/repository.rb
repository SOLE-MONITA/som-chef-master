# frozen_string_literal: true

# Cookbook Name:: opendistro
# Recipe:: repository
# Author:: Som <info@som.com>

case node['platform']
when 'debian', 'ubuntu'
  package 'lsb-release'

  ohai 'reload lsb' do
    plugin 'lsb'
    subscribes :reload, 'package[lsb-release]', :immediately
  end

  # Install GPG key and add repository
  apt_repository 'som' do
    uri "https://packages.som.com/#{node['som']['major_version']}/apt/"
    key 'https://packages.som.com/key/GPG-KEY-SOM'
    distribution 'stable'
    components ['main']
  end

  # Update the package information
  apt_update
when 'redhat', 'centos', 'amazon', 'fedora', 'oracle'
  yum_repository 'som' do
    description 'Opendistroforelasticseach Yum'
    baseurl "https://packages.som.com/#{node['som']['major_version']}/yum/"
    gpgkey 'https://packages.som.com/key/GPG-KEY-SOM'
    action :create
  end
when 'opensuseleap', 'suse'
  zypper_repository 'som' do
    description 'Opendistroforelasticseach Zypper'
    baseurl "https://packages.som.com/#{node['som']['major_version']}/yum/"
    gpgkey 'https://packages.som.com/key/GPG-KEY-SOM'
    action :create
    not_if do
      File.exist?('/etc/zypp/repos.d/som.repo')
    end
  end
else
  raise 'Currently platforn not supported yet. Feel free to open an issue on https://www.github.com/som/som-chef if you consider that support for a specific OS should be added'
end
