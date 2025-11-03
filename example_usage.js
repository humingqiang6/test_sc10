const { filterEvenNumbersAndSave } = require('./filter_even_numbers');

console.log('=== JavaScript偶数过滤和保存函数示例 ===\n');

// 示例1: 基本用法
console.log('示例1: 基本用法');
const array1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const file1 = filterEvenNumbersAndSave(array1);
console.log('生成的文件:', file1);
console.log('');

// 示例2: 包含负数的数组
console.log('示例2: 包含负数的数组');
const array2 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const file2 = filterEvenNumbersAndSave(array2);
console.log('生成的文件:', file2);
console.log('');

// 示例3: 只有奇数的数组
console.log('示例3: 只有奇数的数组');
const array3 = [1, 3, 5, 7, 9];
const file3 = filterEvenNumbersAndSave(array3);
console.log('生成的文件:', file3);
console.log('');

// 示例4: 只有偶数的数组
console.log('示例4: 只有偶数的数组');
const array4 = [2, 4, 6, 8, 10];
const file4 = filterEvenNumbersAndSave(array4);
console.log('生成的文件:', file4);
console.log('');

// 示例5: 空数组
console.log('示例5: 空数组');
const array5 = [];
const file5 = filterEvenNumbersAndSave(array5);
console.log('生成的文件:', file5);
console.log('');

console.log('所有示例完成！检查当前目录下的JSON文件。');