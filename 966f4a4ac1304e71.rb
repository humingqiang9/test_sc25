# Recipe to install python3 package using Chef

package 'python3' do
  action :install
end

# Create a simple Python script to verify installation
file '/workspace/hello_python.py' do
  content '#!/usr/bin/env python3\nprint("Hello from Python!")\n'
  mode '0755'
  action :create
end

# Execute the Python script to verify it works
execute 'run-python-script' do
  command 'python3 /workspace/hello_python.py'
  action :run
end