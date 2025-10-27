import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .fsx extension"""
    letters = string.ascii_lowercase
    random_part = ''.join(random.choice(letters) for i in range(8))
    return f"number_processor_{random_part}.fsx"

def create_fsharp_program():
    """Create an F# program that processes a list of numbers"""
    fsharp_code = '''// F# program to process a list of numbers

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let avgList lst = 
    match lst with
    | [] -> 0.0
    | _ -> (float (List.sum lst)) / (float (List.length lst))

// Function to find the maximum value in a list
let maxList lst = 
    match lst with
    | [] -> 0
    | _ -> List.max lst

// Function to find the minimum value in a list
let minList lst = 
    match lst with
    | [] -> 0
    | _ -> List.min lst

// Function to filter even numbers
let evenNumbers lst = List.filter (fun x -> x % 2 = 0) lst

// Function to filter odd numbers
let oddNumbers lst = List.filter (fun x -> x % 2 <> 0) lst

// Function to square each number
let squareNumbers lst = List.map (fun x -> x * x) lst

// Sample list of numbers
let numbers = [5; 12; 8; 21; 3; 17; 4; 9; 15; 1]

// Process the list
let sum = sumList numbers
let avg = avgList numbers
let max = maxList numbers
let min = minList numbers
let evens = evenNumbers numbers
let odds = oddNumbers numbers
let squares = squareNumbers numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Maximum: %d" max
printfn "Minimum: %d" min
printfn "Even numbers: %A" evens
printfn "Odd numbers: %A" odds
printfn "Squared numbers: %A" squares

// Create a report string
let report = 
    sprintf "Number Processing Report\\n========================\\nOriginal list: %A\\nSum: %d\\nAverage: %.2f\\nMaximum: %d\\nMinimum: %d\\nEven numbers: %A\\nOdd numbers: %A\\nSquared numbers: %A" 
        numbers sum (int(avg*100)/100.0) max min evens odds squares

// Generate a random filename
let random = System.Random()
let randomFileName = sprintf "processed_numbers_%d.txt" (random.Next(10000, 99999))

// Save the report to a file with random name
System.IO.File.WriteAllText(randomFileName, report)
printfn "\\nReport saved to %s" randomFileName
'''
    return fsharp_code

def main():
    # Generate the F# program
    fsharp_program = create_fsharp_program()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the F# program to the file with random name
    with open(random_filename, 'w') as f:
        f.write(fsharp_program)
    
    print(f"F# program created and saved to: {random_filename}")
    print("The program processes a list of numbers and saves results to a file with a random name.")

if __name__ == "__main__":
    main()