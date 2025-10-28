# Chef Recipe to Install a Package
#
# This recipe installs the curl package using the package resource.
# It will work on various platforms like Ubuntu, CentOS, etc.

# Install the curl package
package 'curl' do
  action :install
end

# Optional: You can also specify a particular version
# package 'curl' do
#   version '7.68.0-1ubuntu2.8'  # Example version
#   action :install
# end

# Additional packages can be installed by adding more package resources
# package 'wget' do
#   action :install
# end