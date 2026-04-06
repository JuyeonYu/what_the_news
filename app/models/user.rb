class User < ApplicationRecord
  has_secure_password

  has_many :keywords, dependent: :destroy
  has_many :news_sources, dependent: :destroy
  has_many :alerts, dependent: :destroy

  validates :email_address, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 8 }, allow_nil: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
