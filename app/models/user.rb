class User < ApplicationRecord
  has_secure_password

  validates :username, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true
  has_many :active_relationships,
           class_name: "Relationship",
           foreign_key: "follower_id",
           dependent: :destroy

  # Relationships where I'm being followed (my followers)
  has_many :passive_relationships,
           class_name: "Relationship",
           foreign_key: "followed_id",
           dependent: :destroy

  has_many :active_blocks,
           class_name: "Block",
           foreign_key: "blocker_id",
           dependent: :destroy

  # The actual users I'm following (through active_relationships)
  has_many :following,
           through: :active_relationships,
           source: :followed

  has_many :blocks,
           through: :active_blocks,
           source: :blocked

  # The actual users who follow me (through passive_relationships)
  has_many :followers,
           through: :passive_relationships,
           source: :follower

  has_many :posts

  scope :by_email_or_username, ->(identifier) {
    where("email = ? OR username = ?", identifier, identifier)
  }

  def block(other_user)
    blocks << other_user if self != other_user
  end

  def unblock(other_user)
    blocks.delete(other_user)
  end

  def follow(other_user)
    following << other_user if self != other_user
  end

  def following?(other_user)
    followers.include?(other_user)
  end

  def unfollow(other_user)
    following.delete(other_user)
  end
end
