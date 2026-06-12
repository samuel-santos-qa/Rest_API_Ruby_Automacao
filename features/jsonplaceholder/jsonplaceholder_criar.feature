
#language: pt 

Funcionalidade: Criar um usuário na Jsonplaceholder 

    Cenário: Criar usuário com sucesso 

        Dado que eu tenha os dados válidos para criar um usuário 
        Quando eu realizar uma requisição POST para criar usuário
        Entao eu devo obter uma resposta positiva com status code 201 
        E devo validar os dados do usuário criado

    Esquema do Cenário: Tentar criar usuário com dados inválidos no campo "name"

        Dado que eu tenha um payload inválido no campo name com o valor "<tipo_nome>"
        Quando eu realizar uma requisição POST para criar usuário
        Entao eu devo obter uma resposta positiva com status code 201
        E devo validar o comportamento do campo name para "<tipo_nome>"

        Exemplos:
        | tipo_nome |
        | vazio     |
        | nulo      |
        | ausente   |

    Esquema do Cenário: Tentar criar usuário com dados inválidos no campo "job"

        Dado que eu tenha um payload inválido no campo job com o valor "<tipo_job>"
        Quando eu realizar uma requisição POST para criar usuário
        Entao eu devo obter uma resposta positiva com status code 201
        E devo validar o comportamento do campo job para "<tipo_job>" 

        Exemplos:
        | tipo_job |
        | vazio    |
        | nulo     |
        | ausente  |

        