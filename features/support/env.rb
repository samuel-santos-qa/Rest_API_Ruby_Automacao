require 'pry'
require 'httparty'
require 'rspec'
require 'yaml'

require_relative '../../services/apis_service'

MASSA = YAML.load_file(File.expand_path('../../config/default_data.yaml', __dir__))
