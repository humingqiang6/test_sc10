// Example usage of the filter even numbers function

// Import the functions from the module
const { saveEvenNumbersToFile } = require('./filter_even_numbers');

// Example array of numbers
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];

// Save even numbers to a randomly named file
console.log('Original array:', numbers);
const savedFilePath = saveEvenNumbersToFile(numbers);

console.log(`File saved at: ${savedFilePath}`);