class Tournament < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :series, optional: true
  belongs_to :organization, optional: true
  has_many :bankroll_entries, dependent: :nullify

  enum :tournament_type, {
    startup: 'startup',
    highroller: 'highroller',
    freezeout: 'freezeout',
    turbo: 'turbo',
    hyper_turbo: 'hyper_turbo',
    satellite: 'satellite',
    mtt: 'mtt',
    sng: 'sng'
  }

  enum :game_type, {
    holdem: 'holdem',
    omaha: 'omaha'
  }

  enum :format, {
    live: 'live',
    online: 'online'
  }

  enum :access_type, {
    user_private: 'user_private',
    tournament_public: 'tournament_public'
  }

  validates :name, presence: true
  validates :buy_in, presence: true, numericality: { greater_than: 0 }
  validates :date, presence: true
end
