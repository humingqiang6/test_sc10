import random
import string
import time

# 生成随机文件名
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
timestamp = int(time.time() * 1000)  # 毫秒时间戳
random_filename = f"Point_{timestamp}_{random_string}.scala"

# Scala样例类内容
scala_content = '''// Scala样例类：坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($$x, $$y)"
}

// 示例坐标点
val point = Point(5.0, 3.7)

println("坐标点: " + point)
'''

# 写入文件
with open(random_filename, 'w') as f:
    f.write(scala_content)

print(f"样例类定义已保存到文件: {random_filename}")
print("文件内容:")
print(scala_content)