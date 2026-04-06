class NewsSource < ApplicationRecord
  enum :source_type, { rss: 0, google_news: 1 }

  belongs_to :user, optional: true
  has_many :articles, dependent: :destroy

  validates :name, presence: true
  validates :url, presence: true

  scope :system_provided, -> { where(user: nil) }
  scope :user_owned, -> { where.not(user: nil) }
  scope :enabled, -> { where(enabled: true) }
end
