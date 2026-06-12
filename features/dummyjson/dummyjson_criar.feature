#language: pt 

Funcionalidade: Testar Criação de Produto na API

    Cenário: Criação de produto com sucesso

        Dado que eu tenha os dados para criação de um produto
        Quando eu fizer uma requisição POST para a criação de um produto
        Entao eu devo receber uma resposta positiva com status code 201 
        E eu devo validar os dados recebidos 

    Esquema do Cenário: Tentar criar produto com dados inválidos para o campo "title"

        Dado que eu tenha um payload inválido para o campo title com o valor "<tipo_title>"
        Quando eu fizer uma requisição POST para a criação de um produto
        Entao eu devo receber uma resposta positiva com status code 201
        E eu devo validar o comportamento do campo title para "<tipo_title>"

        Exemplos:

        | tipo_title |
        | vazio      |
        | ausente    |
        | nulo       |
        | integer    |
        | float      |

    Esquema do Cenário: Tentar criar produto com dados inválidos para o campo "price"
        
        Dado que eu tenha um payload inválido para o campo price com o valor "<tipo_price>"
        Quando eu fizer uma requisição POST para a criação de um produto
        Entao eu devo receber uma resposta positiva com status code 201
        E eu devo validar o comportamento do campo price para "<tipo_price>"

        Exemplos: 

        | tipo_price |
        | vazio      |
        | ausente    |
        | nulo       |
        | string     |