# Recipe to install docker package using Chef

package 'docker.io' do
  action :install
end

# Configure docker service
service 'docker' do
  action [:enable, :start]
  supports :status => true, :restart => true
end

# Add the current user to docker group
group 'docker' do
  action :modify
  members 'root' # In a real scenario, you would add the appropriate user
  append true
end

# Pull a basic Docker image to verify installation
execute 'pull-alpine-image' do
  command 'docker pull alpine:latest'
  action :run
  not_if 'docker images | grep alpine'
end