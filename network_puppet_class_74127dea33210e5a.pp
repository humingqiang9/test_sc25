# Puppet class for network configuration
class network_config (
  # Parameters for network configuration
  String $hostname = $facts['hostname'],
  String $domain = $facts['domain'],
  Optional[Array[String]] $dns_servers = undef,
  Optional[Array[String]] $search_domains = undef,
) {
  # Set the hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}.${domain}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure hosts file
  file { '/etc/hosts':
    ensure  => file,
    content => template('network_config/hosts.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure DNS settings if provided
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('network_config/resolv.conf.epp'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Configure network interfaces
  define network_interface (
    String $ip,
    String $netmask,
    Optional[String] $gateway = undef,
    Boolean $onboot = true,
    String $bootproto = 'static',
  ) {
    $interface_file = "/etc/sysconfig/network-scripts/ifcfg-${name}"

    file { $interface_file:
      ensure  => file,
      content => epp('network_config/ifcfg.epp',
        {
          'name'      => $name,
          'ip'        => $ip,
          'netmask'   => $netmask,
          'gateway'   => $gateway,
          'onboot'    => $onboot,
          'bootproto' => $bootproto,
        }
      ),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Example usage of the defined type
  # network_interface { 'eth0':
  #   ip      => '192.168.1.10',
  #   netmask => '255.255.255.0',
  #   gateway => '192.168.1.1',
  # }
}