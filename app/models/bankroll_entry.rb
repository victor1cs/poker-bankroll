class BankrollEntry < ApplicationRecord
  belongs_to :user
  belongs_to :bankroll
  belongs_to :tournament, optional: true

  before_validation :set_user_bankroll
  after_save :update_bankroll_balance
  after_destroy :update_bankroll_balance

  enum :entry_type, {
    deposit: 'deposit',
    tournament_prize: 'tournament_prize',
    tournament_buy_in: 'tournament_buy_in',
    cash_out: 'cash_out',
    transfer: 'transfer',
    adjustment: 'adjustment'
  }

  validates :amount, presence: true, numericality: true
  validates :entry_date, presence: true
  validates :description, presence: true

  scope :income, -> { where(entry_type: ['deposit', 'tournament_prize']) }
  scope :expense, -> { where(entry_type: ['tournament_buy_in', 'cash_out']) }
  scope :current_month, -> { where(entry_date: Date.current.beginning_of_month..Date.current.end_of_month) }

  def income?
    %w[deposit tournament_prize].include?(entry_type)
  end

  def expense?
    %w[tournament_buy_in cash_out].include?(entry_type)
  end

  def display_amount
    # Para buy-ins, sempre mostrar como negativo
    # Para prêmios e depósitos, sempre positivo
    case entry_type
    when 'tournament_buy_in', 'cash_out'
      -amount.abs
    when 'deposit', 'tournament_prize'
      amount.abs
    else
      amount
    end
  end

  def real_amount
    # Valor real para cálculos de saldo
    display_amount
  end

  private

  def set_user_bankroll
    self.bankroll = user&.bankroll if user&.bankroll
  end

  def update_bankroll_balance
    return unless bankroll

    total = bankroll.bankroll_entries.sum(&:real_amount)
    bankroll.update_column(:current_balance, bankroll.initial_amount + total)
  end
end
