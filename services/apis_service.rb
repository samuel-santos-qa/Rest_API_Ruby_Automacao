class DummyJson
  include HTTParty

  base_uri 'https://dummyjson.com'

  headers(
    'Content-Type' => 'application/json'
  )
end

class JsonPlaceholder
  include HTTParty

  base_uri 'https://jsonplaceholder.typicode.com'

  headers(
    'Content-Type' => 'application/json'
  )
end
