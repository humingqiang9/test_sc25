# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  if (is.null(datos) || length(datos) == 0) {
    stop("El vector de datos está vacío o es nulo")
  }
  
  if (!is.numeric(datos)) {
    stop("Los datos deben ser numéricos")
  }
  
  # Calcular la media
  media <- mean(datos)
  
  # Calcular la varianza
  varianza <- sum((datos - media)^2) / (length(datos) - 1)
  
  # Calcular la desviación estándar (raíz cuadrada de la varianza)
  desviacion_estandar <- sqrt(varianza)
  
  return(desviacion_estandar)
}

# Ejemplo de uso
# datos_ejemplo <- c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
# resultado <- calcular_desviacion_estandar(datos_ejemplo)
# print(paste("La desviación estándar es:", resultado))