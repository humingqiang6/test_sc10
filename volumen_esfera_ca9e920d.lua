-- Función para calcular el volumen de una esfera
-- Fórmula: V = (4/3) * π * r³

function calcularVolumenEsfera(radio)
    local pi = math.pi
    local volumen = (4/3) * pi * radio^3
    return volumen
end

-- Ejemplo de uso
local radio = 5
local resultado = calcularVolumenEsfera(radio)
print(string.format("El volumen de una esfera con radio %.2f es: %.4f unidades cúbicas", radio, resultado))
