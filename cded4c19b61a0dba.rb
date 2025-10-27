# Chef recipe to create a user

user 'demo_user' do
  comment 'Demo User Account'
  uid 1234
  gid 'users'
  home '/home/demo_user'
  shell '/bin/bash'
  password '$1$hashedpassword$example'  # This is a placeholder hash
  action :create
end