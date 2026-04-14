# Função para gerar histograma e salvar em arquivo com nome aleatório
gerar_histograma <- function(dados = NULL, n_bins = 30, prefixo = "histograma", diretorio = ".") {
  # Se nenhum dado for fornecido, gera dados aleatórios normais
  if (is.null(dados)) {
    dados <- rnorm(1000)
  }
  
  # Gera um nome de arquivo aleatório
  nome_aleatorio <- paste0(prefixo, "_", sample(letters, 6, replace = TRUE), collapse = "")
  nome_arquivo <- file.path(diretorio, paste0(nome_aleatorio, ".png"))
  
  # Cria o histograma e salva em arquivo
  png(nome_arquivo, width = 800, height = 600)
  hist(dados, 
       breaks = n_bins, 
       main = "Histograma", 
       xlab = "Valores", 
       col = "lightblue", 
       border = "white")
  dev.off()
  
  # Retorna o caminho do arquivo salvo
  return(nome_arquivo)
}

# Exemplo de uso:
# arquivo_salvo <- gerar_histograma()
# print(paste("Histograma salvo em:", arquivo_salvo))
