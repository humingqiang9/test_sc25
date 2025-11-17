# 偶数过滤器

这个JavaScript模块提供了一个函数来过滤数组中的偶数，并将结果保存到一个随机命名的文件中。

## 功能

- `filterEvenNumbers(arr)` - 从数组中过滤出偶数
- `saveEvenNumbersToFile(arr, extension)` - 将过滤后的偶数保存到随机命名的文件中

## 使用方法

```javascript
const { filterEvenNumbers, saveEvenNumbersToFile } = require('./filter_even_numbers');

// 示例数组
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// 只过滤偶数
const evenNumbers = filterEvenNumbers(numbers);
console.log(evenNumbers); // [2, 4, 6, 8, 10]

// 过滤偶数并保存到随机命名的文件
const fileName = saveEvenNumbersToFile(numbers);
console.log(`文件已保存为: ${fileName}`);
```

## 特性

- 输入验证：检查输入是否为数组，以及数组元素是否为整数
- 错误处理：捕获并报告可能的错误
- 随机文件名生成：基于时间戳和随机数生成唯一的文件名
- 支持自定义文件扩展名
- 详细日志输出

## 文件名格式

生成的文件名格式为：`output_[时间戳]_[随机数].txt`

例如：`output_1763384267132_4687.txt`