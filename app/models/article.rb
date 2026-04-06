class Article < ApplicationRecord
  belongs_to :news_source
  has_many :article_keywords, dependent: :destroy
  has_many :keywords, through: :article_keywords

  validates :title, presence: true
  validates :url, presence: true, uniqueness: true

  scope :recent, -> { order(published_at: :desc) }
  scope :today, -> { where(published_at: Time.current.beginning_of_day..) }
end
