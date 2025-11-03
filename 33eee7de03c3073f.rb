# Recipe to install nginx package using Chef

package 'nginx' do
  action :install
end

# Configure nginx service
service 'nginx' do
  action [:enable, :start]
  supports :status => true, :restart => true, :reload => true
end

# Create a custom index.html file
file '/var/www/html/index.html' do
  content '<html><body><h1>Hello from Nginx Server!</h1></body></html>'
  mode '0644'
  owner 'www-data'
  group 'www-data'
  action :create
  notifies :restart, 'service[nginx]', :delayed
end