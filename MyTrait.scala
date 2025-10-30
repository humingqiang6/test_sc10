/**
 * Um trait Scala com exemplos de métodos abstratos e concretos.
 */
trait MyTrait {
  // Método abstrato (sem implementação)
  def abstractMethod(): String
  
  // Método concreto (com implementação)
  def concreteMethod(): String = {
    "Este é um método concreto implementado no trait."
  }
  
  // Outro método abstrato
  def anotherAbstractMethod(x: Int): Int
  
  // Outro método concreto
  def anotherConcreteMethod(x: Int, y: Int): Int = {
    x + y
  }
}

// Exemplo de classe que implementa o trait
class MyClass extends MyTrait {
  def abstractMethod(): String = {
    "Implementação do método abstrato em MyClass"
  }
  
  def anotherAbstractMethod(x: Int): Int = {
    x * 2
  }
}