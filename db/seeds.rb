# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Plant.destroy_all

plants = [
  { name: "Tomate cerise", description: "Petites tomates sucrées, adore le soleil.", instruction: "À planter près du basilic, arroser au pied.", difficulty: 2 },
  { name: "Basilic", description: "Aromatique de l'été, à arroser sans mouiller les feuilles.", instruction: "À planter près des tomates.", difficulty: 1 },
  { name: "Lavande", description: "Résiste à la sécheresse et attire les abeilles.", instruction: "Plein soleil, très peu d'eau.", difficulty: 2 },
  { name: "Menthe", description: "Pousse partout, mieux vaut la garder en pot.", instruction: "À garder en pot pour qu'elle n'envahisse pas le jardin.", difficulty: 1 },
  { name: "Fraisier", description: "Demande un sol riche et beaucoup d'eau.", instruction: "Pailler le sol pour garder l'humidité.", difficulty: 3 },
  { name: "Courgette", description: "Très productive, a besoin de place.", instruction: "Prévoir un mètre carré par pied.", difficulty: 3 }
]

puts "creating ..."
plants.each do |plant|
  p plant[:name]
  Plant.create!(
    name: plant[:name],
    description: plant[:description],
    instruction: plant[:instruction],
    difficulty: plant[:difficulty]
  )
end

puts "Finished! #{Plant.count} plants created"
