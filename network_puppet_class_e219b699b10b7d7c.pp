# Puppet class for network configuration
class network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Exec['restart-network'],
  }

  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('network_config/resolv.conf.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Restart network service after changes
  exec { 'restart-network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Install necessary network packages
  package { ['network-manager', 'net-tools']:
    ensure => installed,
  }

  # Manage network interface state
  exec { "enable-${interface}":
    command => "/sbin/ifup ${interface}",
    onlyif  => "/bin/expr '${interface}' : 'eth[0-9]'",
  }
}

# Alternative implementation for systemd-based systems
class network_config::systemd {
  # Network interface configuration using systemd-networkd
  define network_interface(
    String $name,
    String $address,
    String $gateway,
    Array[String] $dns = ['8.8.8.8', '8.8.4.4'],
    String $mode = 'static'
  ) {
    file { "/etc/systemd/network/${name}.network":
      ensure  => file,
      content => epp('
        [Match]
        Name = <%= $name %>
        
        [Network]
        Address = <%= $address %>
        Gateway = <%= $gateway %>
        DNS = <%= join($dns, " ") %>
        '), 
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }
}