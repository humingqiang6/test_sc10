-- Tabela com métodos usando metatables em Lua

-- Definindo a classe/base table
Personagem = {}
Personagem.__index = Personagem

-- Construtor
function Personagem:novo(nome, vida, poder)
    local self = setmetatable({}, Personagem)
    self.nome = nome
    self.vida = vida
    self.poder = poder
    return self
end

-- Método para atacar
function Personagem:atacar(alvo)
    if alvo and alvo.vida then
        local dano = self.poder * 2
        alvo.vida = alvo.vida - dano
        print(self.nome .. " atacou " .. alvo.nome .. " causando " .. dano .. " de dano!")
        print(alvo.nome .. " agora tem " .. alvo.vida .. " de vida.")
    end
end

-- Método para curar
function Personagem:curar(quantidade)
    self.vida = self.vida + quantidade
    print(self.nome .. " foi curado em " .. quantidade .. " pontos de vida!")
    print(self.nome .. " agora tem " .. self.vida .. " de vida.")
end

-- Método para mostrar status
function Personagem:mostrarStatus()
    print("=== Status de " .. self.nome .. " ===")
    print("Vida: " .. self.vida)
    print("Poder: " .. self.poder)
    print("==============================")
end

-- Método especial tostring
function Personagem:__tostring()
    return self.nome .. " (Vida: " .. self.vida .. ", Poder: " .. self.poder .. ")"
end

-- Exemplo de uso
print("Criando personagens...")
guerreiro = Personagem:novo("Guerreiro", 100, 15)
mago = Personagem:novo("Mago", 80, 25)

print("\n" .. tostring(guerreiro))
print(tostring(mago))

print("\nIniciando batalha...")
guerreiro:mostrarStatus()
mago:mostrarStatus()

guerreiro:atacar(mago)
mago:curar(10)
mago:atacar(guerreiro)

print("\nStatus final:")
guerreiro:mostrarStatus()
mago:mostrarStatus()
