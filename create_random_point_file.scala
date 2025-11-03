// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 生成随机文件名并保存样例类定义
val randomFileName = s"Point_${System.currentTimeMillis()}_${scala.util.Random.nextInt(1000)}.scala"

import java.io.PrintWriter
val writer = new PrintWriter(randomFileName)
writer.write(
  s"""// Scala样例类：坐标点
     |case class Point(x: Double, y: Double) {
     |  override def toString: String = s"Point($$x, $$y)"
     |}
     |
     |// 示例坐标点
     |val point = Point(5.0, 3.7)
     |
     |println("坐标点: " + point)
     |""".stripMargin
)
writer.close()

println(s"样例类定义已保存到文件: $randomFileName")