# Puppet class for network configuration
class Puppet {
  # Network configuration parameters
  attr_accessor :interface_name, :ip_address, :netmask, :gateway, :dns_servers

  def initialize(interface_name = 'eth0', ip_address = '192.168.1.100', netmask = '255.255.255.0', gateway = '192.168.1.1', dns_servers = ['8.8.8.8', '8.8.4.4'])
    @interface_name = interface_name
    @ip_address = ip_address
    @netmask = netmask
    @gateway = gateway
    @dns_servers = dns_servers
  end

  # Method to generate network configuration
  def configure_network
    puts "Configuring network interface: #{@interface_name}"
    puts "IP Address: #{@ip_address}"
    puts "Netmask: #{@netmask}"
    puts "Gateway: #{@gateway}"
    puts "DNS Servers: #{@dns_servers.join(', ')}"
    
    # In a real implementation, this would apply the network configuration
    # For example, using system commands or Puppet manifests
    network_config = {
      interface: @interface_name,
      ip: @ip_address,
      netmask: @netmask,
      gateway: @gateway,
      dns: @dns_servers
    }
    
    return network_config
  end

  # Method to save network configuration to a file
  def save_config_to_file(filename)
    config = configure_network
    File.open(filename, 'w') do |file|
      file.puts "# Network Configuration for Puppet"
      file.puts "Interface: #{config[:interface]}"
      file.puts "IP Address: #{config[:ip]}"
      file.puts "Netmask: #{config[:netmask]}"
      file.puts "Gateway: #{config[:gateway]}"
      file.puts "DNS Servers: #{config[:dns].join(', ')}"
    end
    puts "Network configuration saved to #{filename}"
  end
}

# Example usage:
# puppet = Puppet.new('eth0', '10.0.0.10', '255.255.255.0', '10.0.0.1', ['8.8.8.8', '1.1.1.1'])
# puppet.configure_network
# puppet.save_config_to_file('network_config.txt')