# Definir la variable para el nombre del ejecutable
EXECUTABLE_NAME := myprogram

# Generar un nombre aleatorio para el archivo (usando timestamp y proceso ID)
RANDOM_FILE := temp_$(shell date +%s)_$(shell echo $$RANDOM).txt

# Regla para crear el archivo con el nombre aleatorio
save_executable_name:
	@echo "Guardando el nombre del ejecutable: $(EXECUTABLE_NAME)"
	@echo $(EXECUTABLE_NAME) > $(RANDOM_FILE)
	@echo "Nombre del ejecutable guardado en: $(RANDOM_FILE)"

# Regla por defecto
.PHONY: all save_executable_name
all: save_executable_name