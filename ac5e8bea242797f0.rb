# Recipe to install nodejs package using Chef

package 'nodejs' do
  action :install
end

# Additional configuration for nodejs
execute 'npm-init' do
  command 'npm init -y'
  creates '/workspace/package.json'
  only_if { ::File.directory?('/workspace') }
end