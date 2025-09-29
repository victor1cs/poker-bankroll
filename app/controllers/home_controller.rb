class HomeController < ApplicationController
  def index
    if user_signed_in?
      @bankroll = current_user.bankroll
      @current_balance = @bankroll&.current_balance || 0.0
      @recent_entries = current_user.bankroll_entries.order(entry_date: :desc).limit(10)
      @monthly_stats = calculate_monthly_stats
    end
  end

  private

  def calculate_monthly_stats
    return {} unless user_signed_in?

    start_of_month = Date.current.beginning_of_month
    end_of_month = Date.current.end_of_month
    tournaments_this_month = current_user.tournaments.where(date: start_of_month..end_of_month)
    entries_this_month = current_user.bankroll_entries.where(entry_date: start_of_month..end_of_month)
    buy_ins_entries = entries_this_month.where(entry_type: 'tournament_buy_in')
    prize_entries = entries_this_month.where(entry_type: 'tournament_prize')
    total_buy_ins = buy_ins_entries.sum { |entry| entry.amount.abs }
    total_prizes = prize_entries.sum { |entry| entry.amount.abs }
    monthly_result = entries_this_month.sum(&:real_amount)

    {
      tournaments_played: tournaments_this_month.count,
      total_buy_ins: total_buy_ins,
      total_prizes: total_prizes,
      monthly_result: monthly_result,
      itm_count: prize_entries.count
    }
  end
end
