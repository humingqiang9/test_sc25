# Definir variable para el nombre del ejecutable
EXECUTABLE_NAME = my_program

# Generar un nombre aleatorio para el archivo
RANDOM_FILE = temp_$(shell date +%s%N | tail -c 6).txt

# Regla por defecto
.PHONY: all
all: create_file

# Regla para crear el archivo con nombre aleatorio que contiene el nombre del ejecutable
create_file:
	@echo $(EXECUTABLE_NAME) > $(RANDOM_FILE)
	@echo "Archivo creado: $(RANDOM_FILE) con contenido: $(EXECUTABLE_NAME)"

# Regla para limpiar archivos temporales
.PHONY: clean
clean:
	rm -f temp_*.txt