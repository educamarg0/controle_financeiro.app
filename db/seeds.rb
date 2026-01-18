user = User.first

categories = [
  { name: "Aluguel", fixed: true },
  { name: "Luz", fixed: true },
  { name: "Água", fixed: true },
  { name: "Internet", fixed: true },
  { name: "Plano de Celular", fixed: true },
  { name: "Cartão de Crédito", fixed: false },
  { name: "Alimentação", fixed: false },
  { name: "Lazer", fixed: false }
]

categories.each do |category|
  user.categories.create!(category)
end






# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
