class Bankroll < ApplicationRecord
  belongs_to :user
  has_many :bankroll_entries, dependent: :destroy

  enum :currency, {
    brl: 'BRL'
  }

  validates :initial_amount, :current_balance, presence: true, 
            numericality: { greater_than_or_equal_to: 0 }
  validates :user_id, uniqueness: true
end
