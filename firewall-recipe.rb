#
# Cookbook:: firewall
# Recipe:: default
#
# Copyright:: 2023, Your Name
#

# Configure firewall rules using Chef

# Allow SSH connections (port 22)
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTP connections (port 80)
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTPS connections (port 443)
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action   :allow
end

# Allow specific application port (example: port 3000)
firewall_rule 'application_port' do
  port     3000
  protocol :tcp
  direction :in
  action   :allow
end

# Optionally, you can also configure more specific rules
# Example: Allow connections from specific IP range
firewall_rule 'allow_internal_network' do
  source   '192.168.1.0/24'
  protocol :tcp
  direction :in
  action   :allow
end

# Example: Block specific IP
firewall_rule 'block_ip' do
  source   '10.0.0.100'
  action   :block
end

# By default, you might want to deny all other incoming connections
firewall_rule 'deny_all_other_incoming' do
  direction :in
  action   :deny
end