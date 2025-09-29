class Serie < ApplicationRecord
  belongs_to :organization, optional: true
  has_many :tournaments, dependent: :destroy

  enum :status, {
    upcoming: 'upcoming',
    active: 'active',
    finished: 'finished'
  }

  validates :name, presence: true
end
