class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_one :bankroll, dependent: :destroy
  has_many :bankroll_entries, dependent: :destroy
  has_many :tournaments, dependent: :destroy

  validates :email, presence: true, uniqueness: true

  after_create :create_bankroll

  private

  def create_bankroll
    create_bankroll!(initial_amount: 0.0, current_balance: 0.0, currency: 'brl')
  end
end
