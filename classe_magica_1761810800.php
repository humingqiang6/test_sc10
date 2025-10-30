<?php

class ClasseMagica
{
    private $propriedades = array();

    // Método mágico __set
    public function __set($nome, $valor) {
        echo "Definindo propriedade '$nome' para '$valor'\n";
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico __get
    public function __get($nome) {
        echo "Acessando propriedade '$nome'\n";
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        } else {
            echo "Aviso: Propriedade '$nome' não existe\n";
            return null;
        }
    }

    // Método mágico __isset
    public function __isset($nome) {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }

    // Método mágico __unset
    public function __unset($nome) {
        echo "Removendo propriedade '$nome'\n";
        unset($this->propriedades[$nome]);
    }

    // Método mágico __call
    public function __call($nome, $argumentos) {
        echo "Chamando método mágico '$nome' com argumentos: " . implode(', ', $argumentos) . "\n";
    }

    // Método mágico __toString
    public function __toString() {
        return "Esta é uma instância da classe ClasseMagica com " . count($this->propriedades) . " propriedades.\n";
    }

    // Método mágico __construct
    public function __construct($valores = array()) {
        echo "Construindo uma nova instância de ClasseMagica\n";
        foreach ($valores as $chave => $valor) {
            $this->propriedades[$chave] = $valor;
        }
    }

    // Método mágico __destruct
    public function __destruct() {
        echo "Destruindo a instância de ClasseMagica\n";
    }

    // Método mágico __sleep
    public function __sleep() {
        echo "Preparando para serializar o objeto\n";
        return array('propriedades'); // Retorna os nomes das variáveis a serem serializadas
    }

    // Método mágico __wakeup
    public function __wakeup() {
        echo "Restaurando objeto após desserialização\n";
    }

    // Método mágico __clone
    public function __clone() {
        echo "Clonando a instância de ClasseMagica\n";
        $this->propriedades = unserialize(serialize($this->propriedades));
    }

    // Método mágico __invoke
    public function __invoke($parametro = null) {
        echo "Objeto sendo invocado como função";
        if ($parametro) {
            echo " com parâmetro: $parametro";
        }
        echo "\n";
    }
}

// Exemplo de uso
$objeto = new ClasseMagica(['nome' => 'Exemplo', 'idade' => 25]);
echo $objeto;
$objeto->nova_propriedade = "Valor novo";
echo $objeto->nova_propriedade;
$objeto->metodo_inexistente("arg1", "arg2");
var_dump(isset($objeto->nova_propriedade));
unset($objeto->nova_propriedade);
var_dump(isset($objeto->nova_propriedade));

// Testando __invoke
$objeto("teste");

// Testando clone
$novo_objeto = clone $objeto;

// Testando serialização
$serializado = serialize($objeto);
$novo_objeto2 = unserialize($serializado);