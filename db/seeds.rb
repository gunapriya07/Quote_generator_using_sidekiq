# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

quotes = [
	{ content: "The only way to do great work is to love what you do.", author: "Steve Jobs" },
	{ content: "Life is what happens when you're busy making other plans.", author: "John Lennon" },
	{ content: "Success is not final, failure is not fatal: It is the courage to continue that counts.", author: "Winston Churchill" }
]

quotes.each do |attrs|
	Quote.find_or_create_by!(attrs)
end
