User.create!(
  name: "Gabriel Aziz", nickname: "gabriel_aziz",
  email: ENV["ADMIN_EMAIL"],
  password: ENV["ADMIN_PASSWORD"], password_confirmation: ENV["ADMIN_PASSWORD"],
  role: :admin,
  biography: "Desenvolvedor Ruby on Rails apaixonado por código limpo, performance e comunidade."
) unless User.exists?(email: ENV["ADMIN_EMAIL"])
