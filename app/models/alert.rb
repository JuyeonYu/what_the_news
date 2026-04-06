class Alert < ApplicationRecord
  enum :alert_type, { email: 0, webhook: 1 }

  belongs_to :user

  validates :endpoint, presence: true, if: :webhook?

  scope :enabled, -> { where(enabled: true) }
end
