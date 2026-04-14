// F# программа для обработки списка чисел и сохранения в файл со случайным именем

open System
open System.IO

// Функция для генерации случайного имени файла
let generateRandomFileName () =
    let randomString = 
        Path.GetRandomFileName().Replace(".", "")
    sprintf "output_%s.txt" randomString

// Функция для обработки списка чисел (пример: возведение в квадрат, фильтрация четных)
let processNumbers (numbers: int list) =
    numbers 
    |> List.filter (fun x -> x % 2 = 0)  // Оставляем только четные числа
    |> List.map (fun x -> x * x)         // Возводим в квадрат

[<EntryPoint>]
let main argv =
    // Исходный список чисел
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    printfn "Исходный список: %A" numbers
    
    // Обработка чисел
    let processedNumbers = processNumbers numbers
    printfn "Обработанный список (четные числа в квадрате): %A" processedNumbers
    
    // Генерация случайного имени файла
    let fileName = generateRandomFileName ()
    printfn "Сохранение в файл: %s" fileName
    
    // Запись результатов в файл
    let filePath = Path.Combine(Directory.GetCurrentDirectory(), fileName)
    processedNumbers 
    |> List.iter (fun x -> File.AppendAllText(filePath, string x + "\n"))
    
    printfn "Результаты успешно сохранены в файл: %s" filePath
    printfn "Содержимое файла:"
    printfn "%s" (File.ReadAllText(filePath))
    
    0
