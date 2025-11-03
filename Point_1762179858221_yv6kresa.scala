// Scala样例类：坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($$x, $$y)"
}

// 示例坐标点
val point = Point(5.0, 3.7)

println("坐标点: " + point)
