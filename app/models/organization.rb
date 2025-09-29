class Organization < ApplicationRecord
  has_many :series, dependent: :destroy
  has_many :tournaments, dependent: :nullify

  enum :organization_type, {
    casino: 'casino',
    online_platform: 'online_platform',
    event_organizer: 'event_organizer',
    poker_room: 'poker_room',
    club: 'club',
    other: 'other'
  }

  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :cnpj, uniqueness: true, allow_blank: true
end
