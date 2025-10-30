# Recurso Chef para gestionar archivos
#
# Este recurso permite crear, actualizar o eliminar archivos en el sistema

file '/tmp/ejemplo.txt' do
  content 'Este es un archivo de ejemplo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Ejemplo de recurso para eliminar un archivo
file '/tmp/archivo_a_eliminar.txt' do
  action :delete
end

# Ejemplo de recurso para crear un archivo con contenido dinámico
file '/tmp/configuracion.conf' do
  content <<~EOF
    # Archivo de configuración generado por Chef
    puerto=8080
    host=localhost
    debug=true
  EOF
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end