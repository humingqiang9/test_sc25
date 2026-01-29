-- Función que calcula el volumen de una esfera
-- V = (4/3) * π * r³

function calcularVolumenEsfera(radio)
    local pi = math.pi
    local volumen = (4/3) * pi * (radio ^ 3)
    return volumen
end

-- Ejemplo de uso
-- local r = 5
-- print("El volumen de la esfera con radio " .. r .. " es: " .. calcularVolumenEsfera(r))
