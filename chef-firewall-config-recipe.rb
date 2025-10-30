#
# Firewall Configuration Recipe for Chef
# Random filename: chef-firewall-config-recipe.rb
#

# Configure firewall rules using Chef

# Allow SSH connections (port 22) - important for remote administration
firewall_rule 'ssh_access' do
  port     22
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTP connections (port 80) - for web traffic
firewall_rule 'http_access' do
  port     80
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTPS connections (port 443) - for secure web traffic
firewall_rule 'https_access' do
  port     443
  protocol :tcp
  direction :in
  action   :allow
end

# Example: Allow a custom application port (e.g., 8080)
firewall_rule 'custom_app_port' do
  port     8080
  protocol :tcp
  direction :in
  action   :allow
end

# Allow connections from trusted internal network
firewall_rule 'internal_network_access' do
  source   '10.0.0.0/8'
  protocol :tcp
  direction :in
  action   :allow
end

# Block specific malicious IP addresses (example)
firewall_rule 'block_malicious_ip' do
  source   '192.168.0.100'
  action   :block
end

# Example: Allow outbound connections (usually allowed by default)
firewall_rule 'allow_outbound' do
  direction :out
  action   :allow
end

# Final rule: deny all other incoming connections (uncomment if needed)
# firewall_rule 'default_deny_incoming' do
#   direction :in
#   action   :deny
# end