# Recipe to install vim package using Chef

package 'vim' do
  action :install
  notifies :run, 'execute[update-vim-cache]', :immediately
end

execute 'update-vim-cache' do
  command 'vim --version'
  action :nothing
end