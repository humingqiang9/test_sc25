# Recipe to install git package using Chef

package 'git' do
  action :install
  version '2.30.0' # Example version, actual available version depends on the platform
end

log 'Git installation completed' do
  message 'Git package has been installed successfully'
  level :info
end