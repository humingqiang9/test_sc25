#
# Cookbook:: sample_cookbook
# Recipe:: default
#
# Copyright:: 2025, Your Name
#

# Install a package (using 'curl' as an example)
package 'curl' do
  action :install
end

# Additional example: Install multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# Log a message after installation
log 'Package installation completed' do
  level :info
end