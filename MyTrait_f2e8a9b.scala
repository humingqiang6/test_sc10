// Scala trait with both abstract and concrete methods
trait MyTrait {
  // Abstract methods (no implementation)
  def abstractMethod1(): String
  def abstractMethod2(x: Int): Int
  
  // Concrete method (with implementation)
  def concreteMethod(): String = {
    "This is a concrete method with implementation"
  }
  
  // Another concrete method
  def anotherConcreteMethod(x: Int, y: Int): Int = {
    x + y
  }
}

// Example implementation of the trait
class MyClass extends MyTrait {
  def abstractMethod1(): String = {
    "Implementation of abstract method 1"
  }
  
  def abstractMethod2(x: Int): Int = {
    x * 2
  }
}

// Example usage
object TraitExample extends App {
  val obj = new MyClass()
  println(obj.abstractMethod1())
  println(obj.abstractMethod2(5))
  println(obj.concreteMethod())
  println(obj.anotherConcreteMethod(3, 4))
}