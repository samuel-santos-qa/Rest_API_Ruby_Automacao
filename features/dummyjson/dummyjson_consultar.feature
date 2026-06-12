#language: pt
@consultar_dummy
Funcionalidade: Consultar produtos na API Dummyjson

    Cenário: Consultar produto por ID com sucesso

        Dado que eu tenha um id válido de um produto
        Quando eu fizer uma requisição GET para consultar o produto na API
        Entao eu devo obter uma resposta positiva da API com status code 200
        E devo validar os dados do produto recebido 


