// Gera um nome aleatório para o arquivo
const randomName = `dom-manipulation-${Math.random().toString(36).substring(7)}.js`;

// Função para manipular o DOM e alterar o texto de um elemento
function alterarTextoElemento(idElemento, novoTexto) {
    // Verifica se o elemento existe no DOM
    const elemento = document.getElementById(idElemento);
    
    if (elemento) {
        elemento.textContent = novoTexto;
        console.log(`Texto do elemento "${idElemento}" alterado para: "${novoTexto}"`);
        return true;
    } else {
        console.error(`Elemento com ID "${idElemento}" não encontrado no DOM.`);
        return false;
    }
}

// Exemplo de uso - altera o texto de um elemento com ID "texto-alvo"
// Para testar, adicione um elemento <p id="texto-alvo">Texto original</p> ao seu HTML
alterarTextoElemento('texto-alvo', 'Este texto foi alterado via JavaScript!');

// Exporta a função para uso em outros módulos (Node.js)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { alterarTextoElemento };
}

console.log(`Script salvo em: ${randomName}`);