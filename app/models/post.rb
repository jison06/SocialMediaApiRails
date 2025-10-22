class Post < ApplicationRecord
  belongs_to :user

  validates :content, length: { minimum: 0, maximum: 250 }
  validates :visibility, acceptance: { accept: [ "private", "public" ] }
end
