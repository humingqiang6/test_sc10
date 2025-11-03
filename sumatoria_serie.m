% Script MATLAB para calcular la suma de una serie
% Guardado en un archivo con nombre aleatorio

% Parámetros
n = 100; % Número de términos
suma = 0; % Inicializar la suma

% Bucle para calcular la suma de la serie
for i = 1:n
    suma = suma + 1/(i^2); % Ejemplo: serie de 1/i^2
end

% Mostrar el resultado
fprintf('La suma de la serie es: %f\n', suma);