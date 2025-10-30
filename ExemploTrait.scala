/**
 * Um trait Scala de exemplo contendo métodos abstratos e concretos.
 */
trait ExemploTrait {
  // Método abstrato (não tem implementação)
  def metodoAbstrato(): String
  
  // Método concreto (tem implementação)
  def metodoConcreto(): String = {
    "Este é um método concreto implementado no trait."
  }
  
  // Outro método abstrato
  def calcular(valor: Int): Int
  
  // Outro método concreto
  def mensagemPadrao(): String = {
    "Mensagem padrão do trait"
  }
}

// Classe concreta que implementa o trait
class ImplementacaoExemplo extends ExemploTrait {
  override def metodoAbstrato(): String = {
    "Implementação do método abstrato na classe concreta"
  }
  
  override def calcular(valor: Int): Int = {
    valor * 2
  }
}