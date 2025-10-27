// F# program to process a list of numbers and save to a file with a random name

open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let randomPart = 
        [1..8] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)]) 
        |> List.toArray 
        |> System.String
    sprintf "output_%s%s" randomPart extension

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    
    sprintf "Original list: %A\nSum: %d\nAverage: %.2f\nMax: %d\nMin: %d\nSquared values: %A\n" numbers sum average max min squared

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let result = processNumbers numbers

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Save the result to the file
File.WriteAllText(fileName, result)

printfn "Processed numbers and saved to: %s" fileName
printfn "%s" result