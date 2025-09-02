# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Ordem de criar o Seed
# 1 - Criar Usuário
# 2 - Criar Chats que pertencem a um usuário. Chat.create(user_id)
# 3 - Criar mensagens que pertencem a um chat Mensagem.create(chat_id)
# 4 - Criaçao do Itinerario que pertencem a um chat Itinerary.create(chat_id)
user1 = User.create(email: "otavioemail@gmail.com", password: "123456")

chat1 = Chat.create!(content: "QQ coisa", user_id: user1.id)

message1 = Message.create!(content: "Criar um roteiro de 5 dias no Rio de Janeiro, quero conhecer trilhas e praias mais vazias")

iti1 = Itinerary.create!(title: "Rio Trip", destination: "Rio de Janeiro", content: "Conhecer Copacabana, Ipanema, Leblon em 5 dias", trip_duration: 5, how_many_people: 2, chat_id: 1)



# Itinerary.create!(title: "São Paulo Cultural", destination: "São Paulo", content: "Museus, gastronomia e vida noturna em 3 dias", trip_duration: 3, how_many_people: 1)

# Chat.create!

# Message.create!(content: "Quero um roteiro de 3 dias em São Paulo para explorar museus, restaurantes e bares descolados")

# Itinerary.create!(title: "Aventura na Patagônia", destination: "Patagônia", content: "Explorar geleiras, montanhas e lagos em 3 dias", trip_duration: 3, how_many_people: 4)

# Chat.create!

# Message.create!(content: "Montar um roteiro de 3 dias na Patagônia focado em trilhas e contato com a natureza")

# Itinerary.create!(title: "História em Roma", destination: "Roma", content: "Conhecer monumentos históricos, Vaticano e gastronomia em 4 dias", trip_duration: 4, how_many_people: 2)

# Chat.create!

# Message.create!(content: "Criar um roteiro de 4 dias em Roma para visitar pontos históricos e experimentar a culinária local")

# Itinerary.create!(title: "Descanso em Bali", destination: "Bali", content: "Relaxar em praias paradisíacas e templos em 5 dias", trip_duration: 5, how_many_people: 2)

# Chat.create!

# Message.create!(content: "Preciso de um roteiro de 5 dias em Bali com foco em praias tranquilas e templos tradicionais")
