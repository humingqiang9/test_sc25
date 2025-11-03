const { filterEvenNumbersAndSave } = require('./filterEvenNumbers');

// 示例1：基本用法
console.log('示例1：基本用法');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath1 = filterEvenNumbersAndSave(numbers1);
console.log(`文件已创建: ${filePath1}\n`);

// 示例2：包含负数和零的数组
console.log('示例2：包含负数和零');
const numbers2 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const filePath2 = filterEvenNumbersAndSave(numbers2, '/workspace');
console.log(`文件已创建: ${filePath2}\n`);

// 示例3：没有偶数的数组
console.log('示例3：没有偶数的数组');
const numbers3 = [1, 3, 5, 7, 9];
const filePath3 = filterEvenNumbersAndSave(numbers3, '/workspace');
console.log(`文件已创建: ${filePath3}\n`);

// 示例4：全是偶数的数组
console.log('示例4：全是偶数的数组');
const numbers4 = [2, 4, 6, 8, 10, 12];
const filePath4 = filterEvenNumbersAndSave(numbers4, '/workspace');
console.log(`文件已创建: ${filePath4}\n`);