# Função que gera um histograma e salva em um arquivo com nome aleatório
gerar_histograma_aleatorio <- function(dados = NULL, titulo = "Histograma", xlabel = "Valores", ylabel = "Frequência", diretorio = ".") {
  # Se não forem fornecidos dados, gera dados aleatórios
  if (is.null(dados)) {
    dados <- rnorm(1000, mean = 50, sd = 15)
  }
  
  # Gera um nome de arquivo aleatório
  nome_arquivo <- paste0(diretorio, "/histograma_", 
                         format(Sys.time(), "%Y%m%d_%H%M%S_"), 
                         sample(1000:9999, 1), 
                         ".png")
  
  # Salva o histograma em um arquivo PNG
  png(nome_arquivo, width = 800, height = 600)
  
  # Cria o histograma
  hist(dados, 
       main = titulo,
       xlab = xlabel,
       ylab = ylabel,
       col = "lightblue",
       border = "black")
  
  # Fecha o dispositivo gráfico
  dev.off()
  
  # Retorna o nome do arquivo salvo
  cat("Histograma salvo em:", nome_arquivo, "\n")
  return(nome_arquivo)
}

# Exemplo de uso:
# gerar_histograma_aleatorio()
# gerar_histograma_aleatorio(rnorm(500), "Meu Histograma Personalizado", "Valores", "Frequência")