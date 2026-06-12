
#language: pt 

Funcionalidade: Consultar usuários na Jsonplaceholder

    Cenário: Consultar usuário por ID com sucesso

        Dado que eu tenha uma página válida de usuários
        Quando eu realizar uma requisição GET para listar usuários
        Entao eu devo obter uma resposta positiva da API 
        E devo validar os usuários retornados


