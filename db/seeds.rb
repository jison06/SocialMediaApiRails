# db/seeds.rb

puts "🌱 Starting seed..."

# Clear existing data
puts "🧹 Cleaning database..."
Post.destroy_all
Block.destroy_all
Relationship.destroy_all
User.destroy_all

puts "✅ Database cleaned"

# Create users
puts "👤 Creating users..."

alice = User.create!(
  username: 'alice',
  email: 'alice@example.com',
  password: 'password123',
  full_name: 'Alice Johnson',
  bio: 'Software engineer passionate about Ruby on Rails',
  location: 'San Francisco, CA',
  website: 'https://alice.dev',
  verified: true
)

bob = User.create!(
  username: 'bob',
  email: 'bob@example.com',
  password: 'password123',
  full_name: 'Bob Smith',
  bio: 'Product designer | Coffee enthusiast',
  location: 'New York, NY',
  verified: true
)

charlie = User.create!(
  username: 'charlie',
  email: 'charlie@example.com',
  password: 'password123',
  full_name: 'Charlie Brown',
  bio: 'Full-stack developer',
  location: 'Austin, TX',
  verified: false
)

diana = User.create!(
  username: 'diana',
  email: 'diana@example.com',
  password: 'password123',
  full_name: 'Diana Prince',
  bio: 'Tech lead | Speaker | Mentor',
  location: 'Seattle, WA',
  website: 'https://diana.io',
  verified: true
)

eve = User.create!(
  username: 'eve',
  email: 'eve@example.com',
  password: 'password123',
  full_name: 'Eve Martinez',
  bio: 'Data scientist | ML enthusiast',
  location: 'Boston, MA',
  verified: false
)

puts "✅ Created 5 users"

# Create relationships (follows)
puts "🤝 Creating relationships..."

# Alice follows everyone
alice.follow(bob)
alice.follow(charlie)
alice.follow(diana)
alice.follow(eve)

# Bob follows Alice and Charlie
bob.follow(alice)
bob.follow(charlie)

# Charlie follows Alice and Bob
charlie.follow(alice)
charlie.follow(bob)

# Diana follows Alice and Bob
diana.follow(alice)
diana.follow(bob)

# Eve follows Diana and Alice
eve.follow(diana)
eve.follow(alice)

puts "✅ Created #{Relationship.count} relationships"

# Create blocks
puts "🚫 Creating blocks..."

# Alice blocks Charlie
alice.block(charlie)

puts "✅ Created #{Block.count} blocks"

# Create posts
puts "📝 Creating posts..."

# Alice's posts
alice.posts.create!(
  content: "Just deployed my new Rails app to production! 🚀 Feeling great!",
  published_at: 2.days.ago
)

alice.posts.create!(
  content: "Working on a new feature for our API. Redis rate limiting is pretty neat!",
  published_at: 1.day.ago
)

alice.posts.create!(
  content: "Coffee + Code = Perfect morning ☕️💻",
  published_at: 12.hours.ago
)

alice.posts.create!(
  content: "Anyone have experience with N+1 queries? Just optimized a slow endpoint!",
  published_at: 6.hours.ago
)

# Bob's posts
bob.posts.create!(
  content: "New design system launch today! Check out the components 🎨",
  published_at: 3.days.ago
)

bob.posts.create!(
  content: "Thoughts on dark mode: it's not just inverting colors. There's a science to it.",
  published_at: 1.day.ago
)

bob.posts.create!(
  content: "Sketch vs Figma debate is finally over. Figma won.",
  published_at: 8.hours.ago
)

# Charlie's posts
charlie.posts.create!(
  content: "Just contributed to my favorite open source project! PRs are the best way to learn.",
  published_at: 4.days.ago
)

charlie.posts.create!(
  content: "Anyone else debugging at 2 AM? Just me? 🐛",
  published_at: 10.hours.ago
)

charlie.posts.create!(
  content: "TIL: Ruby's method_missing can be both powerful and dangerous.",
  published_at: 5.hours.ago
)

# Diana's posts
diana.posts.create!(
  content: "Speaking at RailsConf next month! Topic: Scaling Rails APIs 📈",
  published_at: 5.days.ago
)

diana.posts.create!(
  content: "Mentoring session went great today. Love helping junior devs grow! 🌱",
  published_at: 2.days.ago
)

diana.posts.create!(
  content: "Hot take: Code reviews should focus on learning, not nitpicking.",
  published_at: 14.hours.ago
)

# Eve's posts
eve.posts.create!(
  content: "Just finished training a new ML model. 95% accuracy! 🎯",
  published_at: 3.days.ago
)

eve.posts.create!(
  content: "Data visualization tip: Always label your axes. Always.",
  published_at: 1.day.ago
)

eve.posts.create!(
  content: "Python vs R? Both. Use the right tool for the job.",
  published_at: 9.hours.ago
)

puts "✅ Created #{Post.count} posts"

# Summary
puts "\n" + "="*50
puts "🎉 Seed completed successfully!"
puts "="*50
puts "📊 Summary:"
puts "  Users: #{User.count}"
puts "  Posts: #{Post.count}"
puts "  Relationships (follows): #{Relationship.count}"
puts "  Blocks: #{Block.count}"
puts "\n"
puts "🔑 Login credentials:"
puts "  Email: alice@example.com"
puts "  Email: bob@example.com"
puts "  Email: charlie@example.com"
puts "  Email: diana@example.com"
puts "  Email: eve@example.com"
puts "  Password: password123 (for all)"
puts "\n"
puts "📝 Sample relationships:"
puts "  - Alice follows: Bob, Charlie, Diana, Eve"
puts "  - Alice blocked: Charlie"
puts "  - Bob follows: Alice, Charlie"
puts "  - Charlie follows: Alice, Bob (but Alice blocked Charlie!)"
puts "="*50
