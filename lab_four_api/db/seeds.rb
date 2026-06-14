require 'faker'

puts 'Seeding database...'

10.times do
  user = User.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email
  )

  rand(1..5).times do
    user.posts.create!(
      title: Faker::Lorem.sentence(word_count: 3),
      body: Faker::Lorem.paragraph(sentence_count: 5)
    )
  end
end

puts "Created #{User.count} users and #{Post.count} posts"
