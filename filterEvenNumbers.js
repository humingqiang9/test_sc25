// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            throw new Error('Array must contain only integers');
        }
        return num % 2 === 0;
    });
}

// Function to save even numbers to a randomly named file
function saveEvenNumbersToFile(inputArray, outputDir = './') {
    const evenNumbers = filterEvenNumbers(inputArray);
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = `${outputDir}${randomFileName}`;
    
    // Convert to JSON and save to file
    const fs = require('fs');
    const data = JSON.stringify(evenNumbers, null, 2);
    
    fs.writeFileSync(filePath, data);
    
    console.log(`Even numbers saved to: ${filePath}`);
    return filePath;
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const evenNumbers = filterEvenNumbers(numbers);
console.log('Original array:', numbers);
console.log('Even numbers:', evenNumbers);

// Save to random file
saveEvenNumbersToFile(numbers);

// Export functions for use in other modules
module.exports = { filterEvenNumbers, saveEvenNumbersToFile };