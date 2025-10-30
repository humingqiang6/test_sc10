open System
open System.IO
open System.Text

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let random = Random()
    let randomPart = String.init 8 (fun _ -> 
        let num = random.Next(0, 36)
        if num < 10 then char (48 + num) else char (55 + num)) // 0-9, A-Z
    sprintf "processed_data_%s%s" randomPart extension

// Função principal com pipeline para processar dados
let processDataAndSave () =
    // Dados de exemplo
    let data = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    let processedData = 
        data
        |> List.filter (fun x -> x % 2 = 0)  // Filtrar números pares
        |> List.map (fun x -> x * x)         // Elevar ao quadrado
        |> List.map string                   // Converter para string
        |> String.concat "\n"                // Juntar com quebras de linha
    
    // Gerar nome de arquivo aleatório
    let fileName = generateRandomFileName ".txt"
    
    // Salvar os dados processados no arquivo
    File.WriteAllText(fileName, processedData, Encoding.UTF8)
    
    printfn "Dados processados e salvos no arquivo: %s" fileName
    fileName

// Executar a função
let result = processDataAndSave()
printfn "Processo concluído. Arquivo criado: %s" result