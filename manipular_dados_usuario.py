import json
import random
import string

def manipular_dados_usuario(dados_usuario, caminho_base=""):
    """
    Manipula um dicionário de dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        dados_usuario (dict): Dicionário contendo os dados do usuário
        caminho_base (str): Caminho base onde o arquivo será salvo (opcional)
    
    Returns:
        str: Nome do arquivo onde os dados foram salvos
    """
    # Gera um nome de arquivo aleatório
    nome_arquivo = gerar_nome_aleatorio()
    
    # Adiciona extensão .json ao nome do arquivo
    nome_arquivo_completo = f"{caminho_base}/{nome_arquivo}.json" if caminho_base else f"{nome_arquivo}.json"
    
    # Salva os dados do usuário no arquivo
    with open(nome_arquivo_completo, 'w', encoding='utf-8') as arquivo:
        json.dump(dados_usuario, arquivo, ensure_ascii=False, indent=4)
    
    return nome_arquivo_completo

def gerar_nome_aleatorio(tamanho=10):
    """
    Gera um nome aleatório composto por letras e números.
    
    Args:
        tamanho (int): Tamanho do nome gerado (padrão: 10)
    
    Returns:
        str: Nome aleatório gerado
    """
    caracteres = string.ascii_letters + string.digits
    return ''.join(random.choice(caracteres) for _ in range(tamanho))

# Exemplo de uso da função
if __name__ == "__main__":
    # Dados de exemplo de um usuário
    dados_exemplo = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo",
        "profissao": "Desenvolvedor"
    }
    
    # Chama a função para manipular e salvar os dados
    nome_arquivo_salvo = manipular_dados_usuario(dados_exemplo)
    print(f"Dados do usuário salvos no arquivo: {nome_arquivo_salvo}")
    
    # Lê e exibe o conteúdo do arquivo para verificar
    with open(nome_arquivo_salvo, 'r', encoding='utf-8') as arquivo:
        conteudo = json.load(arquivo)
        print("Conteúdo do arquivo:")
        print(json.dumps(conteudo, indent=4, ensure_ascii=False))