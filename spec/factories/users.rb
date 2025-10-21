FactoryBot.define do
  factory :user do
    email { "MyString" }
    username { "MyString" }
    password_digest { "MyString" }
    full_name { "MyString" }
    bio { "MyText" }
    verified { false }
    active { false }
    last_seen_at { "2025-10-20 12:15:07" }
  end
end
