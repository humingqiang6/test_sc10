import macros, random, strutils, os

# 定义一个宏来生成重复代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  ## 生成重复的代码块
  result = newStmtList()
  for i in 0..<count:
    let repeatedCode = code.copy()
    result.add(repeatedCode)

# 示例：使用宏生成重复的print语句
proc exampleUsage() =
  echo "Generating repeated code..."
  
  # 使用宏生成重复代码
  generateRepeatedCode(5):
    echo "This is repeated code line"
  
  echo "Done!"

# 生成随机命名的.nim文件
proc generateRandomNimFile() =
  # 生成随机文件名
  var randomName = ""
  for i in 0..7:
    randomName.add(char(rand(25) + ord('A')))
  
  let fileName = randomName & ".nim"
  echo "Generated random filename: " & fileName
  
  # 创建包含宏生成代码的文件内容
  var fileContent = ""
  fileContent.add("import macros\n\n")
  
  # 添加宏定义
  fileContent.add("# Generated macro for repeating code\n")
  fileContent.add("macro repeatCode(times: static[int], code: untyped): untyped =\n")
  fileContent.add("  result = newStmtList()\n")
  fileContent.add("  for i in 0..<times:\n")
  fileContent.add("    let stmt = code.copy()\n")
  fileContent.add("    result.add(stmt)\n\n")
  
  # 添加使用示例
  fileContent.add("# Example usage of the macro\n")
  fileContent.add("proc main() =\n")
  fileContent.add("  repeatCode(3):\n")
  fileContent.add("    echo \"Repeated line\"\n\n")
  fileContent.add("main()\n")
  
  # 写入文件
  writeFile(fileName, fileContent)
  echo "Successfully wrote to " & fileName

# 主程序
when isMainModule:
  exampleUsage()
  echo ""
  generateRandomNimFile()