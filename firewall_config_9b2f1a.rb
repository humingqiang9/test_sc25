# Chef Recipe for Firewall Configuration
#
# This recipe configures firewall rules using the iptables or ufw resources
# depending on the operating system.

# Configure firewall using iptables (for systems that support it)
# This example allows SSH, HTTP, and HTTPS traffic while blocking everything else

# Allow loopback connections
iptables_rule 'loopback' do
  variables({ :loopback => true })
  action :enable
end

# Allow established connections
iptables_rule 'allow_established' do
  variables({ :allow_established => true })
  action :enable
end

# Allow SSH access
iptables_rule 'ssh' do
  variables({ :port => 22, :protocol => 'tcp' })
  action :enable
end

# Allow HTTP access
iptables_rule 'http' do
  variables({ :port => 80, :protocol => 'tcp' })
  action :enable
end

# Allow HTTPS access
iptables_rule 'https' do
  variables({ :port => 443, :protocol => 'tcp' })
  action :enable
end

# For Ubuntu/Debian systems, we can use the ufw cookbook approach
if platform?('ubuntu', 'debian')
  # Enable UFW
  package 'ufw' do
    action :install
  end

  # Enable the firewall
  execute 'enable-ufw' do
    command 'ufw --force enable'
    not_if 'ufw status | grep -q "Status: active"'
  end

  # Allow SSH
  execute 'allow-ssh' do
    command 'ufw allow ssh'
    not_if 'ufw status | grep -q "22/tcp.*ALLOW"'
  end

  # Allow HTTP
  execute 'allow-http' do
    command 'ufw allow 80/tcp'
    not_if 'ufw status | grep -q "80/tcp.*ALLOW"'
  end

  # Allow HTTPS
  execute 'allow-https' do
    command 'ufw allow 443/tcp'
    not_if 'ufw status | grep -q "443/tcp.*ALLOW"'
  end
end

# For RHEL/CentOS systems, we can use firewalld
if platform?('redhat', 'centos', 'fedora')
  # Install and enable firewalld
  package 'firewalld' do
    action [:install, :enable]
  end

  service 'firewalld' do
    action [:enable, :start]
  end

  # Add services to firewall
  %w[ssh http https].each do |svc|
    firewalld_service svc do
      action :add
      zone 'public'
      permanent true
      notifies :reload, 'firewalld_service[ssh]', :immediately
    end
  end
end

# Custom iptables rule example
template '/etc/iptables/rules.v4' do
  source 'firewall_rules.erb'
  owner 'root'
  group 'root'
  mode '0644'
  notifies :restart, 'service[iptables]', :delayed
end if platform?('ubuntu', 'debian')

# Block all other incoming traffic by default
iptables_rule 'default_deny' do
  variables({ :policy => 'DROP' })
  action :enable
end