class Keyword < ApplicationRecord
  belongs_to :user
  has_many :article_keywords, dependent: :destroy
  has_many :articles, through: :article_keywords

  validates :name, presence: true, uniqueness: { scope: :user_id }

  scope :enabled, -> { where(enabled: true) }

  def google_news_url
    GoogleNewsUrlBuilder.build(name)
  end
end
