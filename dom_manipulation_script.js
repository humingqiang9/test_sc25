// JavaScript script to manipulate DOM and save to a file with random name

// Function to generate a random filename
function generateRandomFileName(extension = '.txt') {
    const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
    return `file_${randomString}${extension}`;
}

// Function to manipulate DOM and save content
function manipulateDOMAndSave() {
    // Find an element to manipulate (create one if it doesn't exist)
    let targetElement = document.getElementById('target-text');
    
    if (!targetElement) {
        // Create a new element if one doesn't exist
        targetElement = document.createElement('div');
        targetElement.id = 'target-text';
        targetElement.textContent = 'Original Text';
        document.body.appendChild(targetElement);
    }
    
    // Change the text content
    const newText = 'This text has been changed by the DOM manipulation script!';
    targetElement.textContent = newText;
    
    console.log('DOM element text changed to:', newText);
    
    // Create content to save to file
    const contentToSave = `DOM Manipulation Result:\nElement ID: ${targetElement.id}\nNew Text: ${newText}\nTimestamp: ${new Date().toISOString()}`;
    
    // Generate random filename
    const randomFileName = generateRandomFileName('.txt');
    
    // Save to file using Blob and download
    const blob = new Blob([contentToSave], { type: 'text/plain' });
    const url = URL.createObjectURL(blob);
    
    // Create a temporary link element to trigger download
    const link = document.createElement('a');
    link.href = url;
    link.download = randomFileName;
    
    // Trigger the download
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    
    // Clean up the URL object
    URL.revokeObjectURL(url);
    
    console.log(`Content saved to file: ${randomFileName}`);
}

// Alternative function for Node.js environment (if needed)
function saveToFileInNodeJS(content, fileName) {
    try {
        // Check if we're in a Node.js environment
        if (typeof module !== 'undefined' && module.exports) {
            const fs = require('fs');
            const path = require('path');
            
            fs.writeFileSync(fileName, content);
            console.log(`Content saved to file: ${fileName}`);
        }
    } catch (error) {
        console.error('Error saving file:', error);
    }
}

// Execute the function when DOM is loaded
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', manipulateDOMAndSave);
} else {
    // If already loaded, run immediately
    manipulateDOMAndSave();
}

// Export for use in Node.js if needed
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { manipulateDOMAndSave, generateRandomFileName };
}