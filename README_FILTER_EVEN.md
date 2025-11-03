# JavaScript偶数过滤和保存函数

这个项目包含一个JavaScript函数，用于过滤数组中的偶数并将结果保存到随机命名的文件中。

## 功能

- 过滤输入数组中的所有偶数
- 将过滤后的偶数数组保存到JSON格式的文件中
- 文件名使用随机生成的方式，格式为 `even_numbers_[时间戳]_[随机数].json`

## 文件说明

- `filter_even_numbers.js` - 主函数文件，包含过滤偶数和保存文件的核心功能
- `example_usage.js` - 使用示例，展示了函数在不同场景下的应用

## 函数API

```javascript
filterEvenNumbersAndSave(array, outputDir = './')
```

参数:
- `array`: 要过滤的数字数组
- `outputDir`: 输出目录，默认为当前目录

返回值:
- 生成的文件路径

## 使用方法

```javascript
const { filterEvenNumbersAndSave } = require('./filter_even_numbers');

// 示例
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterEvenNumbersAndSave(numbers);
// 这将创建一个包含 [2, 4, 6, 8, 10] 的JSON文件
```

## 示例输出

对于输入数组 `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`，函数将创建一个JSON文件，内容如下：

```json
[
  2,
  4,
  6,
  8,
  10
]
```

文件名会是类似 `even_numbers_1762177608640_6194.json` 的格式。