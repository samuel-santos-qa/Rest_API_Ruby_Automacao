# GET

Dado('que eu tenha um id válido de um produto') do
  massa = @massa['get_produto']

  @id = massa['id_valido']
end

Quando('eu fizer uma requisição GET para consultar o produto na API') do
  @resposta_api = @api_service.get("/products/#{@id}")
  @dados_api = @resposta_api
end

Entao('eu devo obter uma resposta positiva da API com status code 200') do
  expect(@resposta_api.code).to eql(200)
end

Entao('devo validar os dados do produto recebido') do
  massa = @massa['get_produto']

  expect(@dados_api['title']).to eql(massa['title_esperado'])
  expect(@dados_api['category']).to eql(massa['category_esperada'])
  expect(@dados_api['price']).to eql(massa['price_esperado'])
  expect(@dados_api).to have_key('tags')
end

# POST

Dado('que eu tenha os dados para criação de um produto') do
  massa = @massa['post_produto']

  @body = {
    title: massa['title'],
    category: massa['category'],
    price: massa['price']
  }
end

Quando('eu fizer uma requisição POST para a criação de um produto') do
  @resposta_api = @api_service.post(
    '/products/add',
    body: @body.to_json
  )
end

Entao('eu devo receber uma resposta positiva com status code 201') do
  expect(@resposta_api.code).to eql(201)
end

Entao('eu devo validar os dados recebidos') do
  massa = @massa['post_produto']

  expect(@resposta_api['title']).to eql(massa['title_esperado'])
  expect(@resposta_api['category']).to eql(massa['category_esperada'])
  expect(@resposta_api['price']).to eql(massa['price_esperado'])
  expect(@resposta_api).to have_key('id')
end

Dado('que eu tenha um payload inválido para o campo title com o valor {string}') do |tipo_title|
  massa = @massa['post_produto']

  @body = {
    category: massa['category'],
    price: massa['price']
  }

  case tipo_title
  when 'vazio'
    @body[:title] = ''
  when 'ausente'
    # não salva nada.
  when 'nulo'
    @body[:title] = nil
  when 'integer'
    @body[:title] = 123
  when 'float'
    @body[:title] = 1.2
  else
    raise "tipo title inválido: #{tipo_title}"
  end
end

Entao('eu devo validar o comportamento do campo title para {string}') do |tipo_title|
  case tipo_title
  when 'vazio'
    expect(@resposta_api['title']).to eql('')
  when 'ausente'
    expect(@resposta_api).not_to have_key('title')
  when 'nulo'
    expect(@resposta_api['title']).to be_nil
  when 'integer'
    expect(@resposta_api['title']).to eql(123)
  when 'float'
    expect(@resposta_api['title']).to eql(1.2)
  else
    raise "Tipo title inválido: #{tipo_title}"
  end
end

Dado('que eu tenha um payload inválido para o campo price com o valor {string}') do |tipo_price|
  massa = @massa['post_produto']

  @body = {
    title: massa['title'],
    category: massa['category']
  }

  case tipo_price
  when 'vazio'
    @body[:price] = ''
  when 'ausente'
  # não salva nada
  when 'nulo'
    @body[:price] = nil
  when 'string'
    @body[:price] = 'abc'
  else
    raise "Tipo price inválido: #{tipo_price}"
  end
end

Entao('eu devo validar o comportamento do campo price para {string}') do |tipo_price|
  case tipo_price
  when 'vazio'
    expect(@resposta_api['price']).to eql('')
  when 'ausente'
    expect(@resposta_api).not_to have_key('price')
  when 'nulo'
    expect(@resposta_api['price']).to be_nil
  when 'string'
    expect(@resposta_api['price']).to eql('abc')
  else
    raise "Tipo price inválido: #{tipo_price}"
  end
end
