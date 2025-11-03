# Recipe to install mysql-server package using Chef

package 'mysql-server' do
  action :install
end

# Configure mysql service
service 'mysql' do
  action [:enable, :start]
  supports :status => true, :restart => true
end

# Create a basic MySQL configuration file
template '/etc/mysql/mysql.conf.d/custom.cnf' do
  source 'custom.cnf.erb'
  owner 'mysql'
  group 'mysql'
  mode '0644'
  action :create
  notifies :restart, 'service[mysql]', :delayed
end

# Execute a basic MySQL command to verify installation
execute 'mysql-version-check' do
  command 'mysql --version'
  action :run
end