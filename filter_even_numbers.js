// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, outputDir = './') {
    const evenNumbers = filterEvenNumbers(arr);
    const randomFilename = generateRandomFilename('.json'); // Using .json to store the array
    const filePath = outputDir + randomFilename;
    
    // Convert the array to JSON string
    const dataToSave = JSON.stringify(evenNumbers);
    
    // Using Node.js fs module to write the file
    const fs = require('fs');
    
    try {
        fs.writeFileSync(filePath, dataToSave);
        console.log(`Even numbers filtered and saved to: ${filePath}`);
        console.log(`Filtered even numbers: [${evenNumbers.join(', ')}]`);
        return filePath;
    } catch (error) {
        console.error('Error writing file:', error);
        throw error;
    }
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
// saveEvenNumbersToFile(numbers);

// Export functions for use in other modules
module.exports = {
    filterEvenNumbers,
    generateRandomFilename,
    saveEvenNumbersToFile
};