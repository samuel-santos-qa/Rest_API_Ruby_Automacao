Dado('que eu tenha uma página válida de usuários') do
  massa = @massa['get_usuario']

  @pagina = massa['pagina_valida']
end

Quando('eu realizar uma requisição GET para listar usuários') do
  @resposta_api = @api_service.get("/users/#{@pagina}")
  @dados_usuario = @resposta_api
end

Entao('eu devo obter uma resposta positiva da API') do
  expect(@resposta_api.code).to eql(200)
end

Entao('devo validar os usuários retornados') do
  massa = @massa['get_usuario']

  expect(@dados_usuario['name']).to eql(massa['nome_esperado'])
  expect(@dados_usuario['username']).to eql(massa['user_esperado'])
  expect(@dados_usuario['email']).to eql(massa['email_esperado'])
end

Dado('que eu tenha os dados válidos para criar um usuário') do
  massa = @massa['post_usuario']

  @body = {
    name: massa['nome'],
    job: massa['job']
  }
end

Quando('eu realizar uma requisição POST para criar usuário') do
  @resposta_api = @api_service.post(
    '/users',
    body: @body.to_json
  )
end

Entao('eu devo obter uma resposta positiva com status code 201') do
  expect(@resposta_api.code).to eql(201)
end

Entao('devo validar os dados do usuário criado') do
  massa = @massa['post_usuario']

  expect(@resposta_api['name']).to eql(massa['nome_esperado'])
  expect(@resposta_api['job']).to eql(massa['job_esperado'])

  expect(@resposta_api).to have_key('id')
  expect(@resposta_api['id']).not_to be_nil
end

Dado('que eu tenha um payload inválido no campo name com o valor {string}') do |tipo_nome|
  massa = @massa['post_usuario']

  @body = { job: massa['job'] }

  case tipo_nome
  when 'vazio'
    @body[:name] = ''
  when 'nulo'
    @body[:name] = nil
  when 'ausente'
    # não adiciona o campo name
  else
    raise "Tipo de nome inválido: #{tipo_nome}"
  end
end

Entao('devo validar o comportamento do campo name para {string}') do |tipo_nome|
  case tipo_nome
  when 'vazio'
    expect(@resposta_api['name']).to eql('')
  when 'nulo'
    expect(@resposta_api['name']).to be_nil
  when 'ausente'
    expect(@resposta_api).not_to have_key('name')
  else
    raise "Tipo de nome inválido: #{tipo_nome}"
  end
end

Dado('que eu tenha um payload inválido no campo job com o valor {string}') do |tipo_job|
  massa = @massa['post_usuario']

  @body = { name: massa['nome'] }

  case tipo_job
  when 'vazio'
    @body[:job] = ''
  when 'nulo'
    @body[:job] = nil
  when 'ausente'
    # não adiciona o campo job
  else
    raise "Tipo de job inválido: #{tipo_job}"
  end
end

Entao('devo validar o comportamento do campo job para {string}') do |tipo_job|
  case tipo_job
  when 'vazio'
    expect(@resposta_api['job']).to eql('')
  when 'nulo'
    expect(@resposta_api['job']).to be_nil
  when 'ausente'
    expect(@resposta_api).not_to have_key('job')
  else
    raise "Tipo de job inválido: #{tipo_job}"
  end
end
