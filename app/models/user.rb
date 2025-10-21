class User < ApplicationRecord
  has_secure_password

  validates :username, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true

  scope :by_email_or_username, ->(identifier) {
    where("email = ? OR username = ?", identifier, identifier)
  }
end
