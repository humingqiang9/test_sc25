/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} 包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            console.warn(`跳过非整数值: ${num}`);
            return false;
        }
        return num % 2 === 0;
    });
}

/**
 * 生成随机文件名
 * @param {string} extension - 文件扩展名
 * @returns {string} 随机文件名
 */
function generateRandomFileName(extension = 'txt') {
    const timestamp = Date.now();
    const randomNum = Math.floor(Math.random() * 10000);
    return `output_${timestamp}_${randomNum}.${extension}`;
}

/**
 * 将过滤后的偶数数组保存到随机命名的文件中
 * @param {number[]} arr - 输入的数字数组
 * @param {string} extension - 文件扩展名，默认为 'txt'
 * @returns {string} 生成的文件名
 */
function saveEvenNumbersToFile(arr, extension = 'txt') {
    try {
        const evenNumbers = filterEvenNumbers(arr);
        const fileName = generateRandomFileName(extension);
        
        // 使用Node.js的文件系统模块
        const fs = require('fs');
        
        // 将偶数数组转换为字符串并保存到文件
        const content = evenNumbers.join(', ');
        fs.writeFileSync(fileName, content);
        
        console.log(`偶数数组已保存到文件: ${fileName}`);
        console.log(`过滤出的偶数: [${content}]`);
        console.log(`共找到 ${evenNumbers.length} 个偶数`);
        
        return fileName;
    } catch (error) {
        console.error('保存文件时出错:', error.message);
        throw error;
    }
}

// 示例用法
const inputArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
const resultFile = saveEvenNumbersToFile(inputArray);

// 导出函数以便其他模块使用
module.exports = { filterEvenNumbers, saveEvenNumbersToFile };