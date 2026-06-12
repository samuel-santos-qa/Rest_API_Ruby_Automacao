API_SERVICES = {
  'dummyjson' => DummyJson,
  'jsonplaceholder' => JsonPlaceholder
}.freeze

Before do |scenario|
  binding.pry
  caminho_feature = scenario.location.file
  partes_caminho = caminho_feature.split(%r{[\\/]})
  indice_features = partes_caminho.index('features')

  @api_nome = partes_caminho[indice_features + 1] if indice_features
  @massa = MASSA[@api_nome]
  @api_service = API_SERVICES[@api_nome]

  raise "Nao foi possivel identificar a API pelo caminho da feature: #{caminho_feature}" if @api_nome.nil?
  raise "Massa nao encontrada para a API: #{@api_nome}" if @massa.nil?
  raise "Service nao encontrado para a API: #{@api_nome}" if @api_service.nil?
end
