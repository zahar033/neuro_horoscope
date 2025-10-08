require 'Faraday'
require 'json'

zodiac = ["Овен = 1", 'Телец = 2', 'Близнецы = 3', 'Рак = 4', 'Лев = 5', 'Дева = 6', 'Весы = 7 ', 'Скорпион = 8', 'Стрелец = 9', 'Козорог = 10', 'Водолей = 11', 'Рыбы = 12']
puts  "Виберіть свій знак зодіаку " + zodiac.join(", ")

people_zodiac = gets.to_i
if people_zodiac < 1 || people_zodiac > zodiac.length
  puts " Не коректний вибір, виберіть заново " + zodiac.join(", ")
  people_zodiac = gets.to_i
end
selected_zodiac = zodiac[people_zodiac - 1].gsub(/[= 1-9]/i,'').downcase

puts selected_zodiac
puts "нажміть Enter для підтвердження або любу іншу клавішу для вибору знаку зодіаку"
Enter = gets.strip

while Enter != ""
  puts  "Виберіть свій знак зодіаку " + zodiac.join(", ")
  people_zodiac = gets.to_i
  
  while people_zodiac < 1 || people_zodiac > zodiac.length
    puts " Не коректний вибір, виберіть заново " + zodiac.join(", ")
    people_zodiac = gets.to_i
  end
  selected_zodiac = zodiac[people_zodiac - 1].gsub(/[= 1-9]/i, '').downcase

  puts selected_zodiac
  puts "нажміть Enter для підтвердження або любу іншу клавішу для вибору знаку зодіаку"
  Enter = gets.strip
  
end

token = 'Your API key should be used here.'
url = 'https://api.x.com/2/users/1340584098075717635/tweets'

tweets = Faraday.get(url, 
{max_results: 12}, 
{ "Authorization" => " Bearer #{token}" }
)

data = JSON.parse(tweets.body)
tweet = data['data'].map { |t| t["text"]}

found = tweet.select do |twet|
  twet.downcase.include?(selected_zodiac)
end
puts found.first