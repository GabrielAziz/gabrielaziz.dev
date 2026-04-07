source "https://rubygems.org"

gem "rails", "~> 8.1.2"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
# gem "jbuilder"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
gem "bcrypt", "~> 3.1.22"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

# SOLID Cache
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Serialização (Global)
# blueprinter: Para serialização JSON rápida e flexível com suporte a views.
gem "blueprinter"
# oj: Para acelerar o processamento de JSON no Rails.
gem "oj"

# Segurança e Performance (Global)
# rack-attack: Para implementar Throttle e Rate Limiting (proteção de endpoints).
gem "rack-attack"

# Autenticação JWT stateless
gem "jwt", "~> 2.9"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem "kamal", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
gem "image_processing", "~> 1.2"

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin Ajax possible
# gem "rack-cors"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # Audits gems for known security defects (use config/bundler-audit.yml to ignore issues)
  gem "bundler-audit", require: false

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", require: false

  # simplecov: Para análise de cobertura de código.
  gem "simplecov", require: false
  gem "simplecov-console", require: false

  # rspec-rails: Framework de testes principal.
  gem "rspec-rails"
  # factory_bot_rails: Para criação de instâncias de teste.
  gem "factory_bot_rails"
  # shoulda-matchers: Para testes de models e controllers mais expressivos.
  gem "shoulda-matchers"
  # faker: Para gerar dados aleatórios nos testes e seeds.
  gem "faker"

  # rubocop*: Para manter o padrão de código sênior.
  gem "rubocop", require: false
  gem "rubocop-rails", require: false
  gem "rubocop-performance", require: false
  gem "rubocop-rspec", require: false

  # bullet: Para detectar queries N+1 e melhorar a performance do banco.
  gem "bullet"
end

group :development do
  # Ferramentas de Console e Debug interativo.
  gem "pry-rails"
  gem "pry-byebug"
  gem "pry-doc"

  # amazing_print: Para formatar o output do console com cores e indentação.
  gem "amazing_print"

  # rack-mini-profiler: Para analisar o tempo de resposta da API no ambiente de dev.
  gem "rack-mini-profiler", require: false
end
