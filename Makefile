# Definir la variable para el nombre del ejecutable
EXECUTABLE_NAME := my_program

# Generar un nombre aleatorio para el archivo
RANDOM_FILE := $(shell mktemp --suffix=.txt)

# Regla por defecto
all: create_file

# Crear archivo con el nombre aleatorio que contiene el nombre del ejecutable
create_file:
	@echo "$(EXECUTABLE_NAME)" > $(RANDOM_FILE)
	@echo "Nombre del ejecutable guardado en archivo: $(RANDOM_FILE)"

# Limpiar archivos temporales
clean:
	rm -f $(RANDOM_FILE)

.PHONY: all create_file clean