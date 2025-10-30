# test_sc10

# Скрипт для диаграммы рассеяния в R

Созданный файл `scatter_plot.R` содержит скрипт на языке R, который:

1. Генерирует случайные данные (100 точек с нормальным распределением)
2. Создает диаграмму рассеяния с этими данными
3. Добавляет линию тренда (линейную регрессию)
4. Сохраняет график в файл формата PNG со случайным именем в формате `scatter_plot_XXXXX.png`, где XXXXX - случайное число
5. Выводит сообщение о том, в какой файл был сохранен график

Для запуска скрипта вам понадобится установленная среда R. Вы можете выполнить скрипт командой:
```
Rscript scatter_plot.R
```

График будет сохранен в текущей директории как PNG файл со случайным именем.

# Programa Haskell - Leitura e Gravação de Entrada do Usuário

Este projeto também contém um programa Haskell que lê entrada do usuário e salva em um arquivo com nome aleatório.

## Funcionalidades

- Lê entrada do usuário até que uma linha vazia seja digitada
- Gera um nome de arquivo aleatório baseado em timestamp e número aleatório
- Salva a entrada do usuário em um arquivo com nome no formato: `user_input_YYYYMMDD_HHMMSS_RRRR.txt`

## Como usar

Para compilar e executar o programa, você precisará do GHC (Glasgow Haskell Compiler) instalado:

```bash
# Instale o GHC (no Debian/Ubuntu)
sudo apt-get install ghc

# Compile o programa
ghc random_file_writer.hs

# Execute o programa
./random_file_writer
```

Ou execute diretamente com o interpretador:

```bash
runhaskell random_file_writer.hs
```

## Exemplo de uso

Ao executar o programa, você verá:

```
Digite sua entrada (pressione Enter em uma linha vazia para finalizar):
Esta é uma linha de exemplo
Esta é outra linha
[pressione Enter para finalizar]
Entrada salva no arquivo: user_input_20231031_143022_1234.txt
```

O programa criará um arquivo com um nome único contendo as linhas digitadas.

## Módulos utilizados

- `System.Random`: para gerar números aleatórios
- `Data.Time`: para obter timestamp atual
- `Text.Printf`: para formatar o nome do arquivo
- `System.IO`: para operações de entrada/saída

## Estrutura do código

- `generateRandomFileName`: função que gera um nome de arquivo aleatório
- `readUserInput`: função que lê entrada do usuário até linha vazia
- `main`: função principal que coordena as operações