class UserBlueprint < Blueprinter::Base
  identifier :id

  # View padrão: campos públicos do usuário
  fields :email, :nickname, :name, :role, :biography
end
