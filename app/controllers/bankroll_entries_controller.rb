class BankrollEntriesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_bankroll_entry, only: [:show, :edit, :update, :destroy]
  before_action :set_user_data, only: [:new, :create, :edit, :update]

  def index
    @bankroll_entries = current_user.bankroll_entries
                                    .includes(:tournament)
                                    .order(entry_date: :desc, created_at: :desc)

    @bankroll_entries = @bankroll_entries.where(entry_type: params[:type]) if params[:type].present?
    @bankroll_entries = @bankroll_entries.where('entry_date >= ?', params[:start_date]) if params[:start_date].present?
    @bankroll_entries = @bankroll_entries.where('entry_date <= ?', params[:end_date]) if params[:end_date].present?
    
    @total_balance    = @bankroll_entries.sum(&:real_amount)
    @entries_count    = @bankroll_entries.count
    @monthly_total    = @bankroll_entries.current_month.sum(&:real_amount)
  end

  def show; end

  def new
    @bankroll_entry = current_user.bankroll_entries.build
    @bankroll_entry.entry_type = params[:type] if params[:type].present?
    @bankroll_entry.entry_date = Date.current
  end

  def create
    @bankroll_entry = current_user.bankroll_entries.build
    result = ::BankrollEntryService.create_or_update_with_prize(@bankroll_entry, bankroll_entry_params)

    if result[:success]
      entries_created = result[:entries].count
      message = if entries_created > 1
        "Movimentação registrada com sucesso! #{entries_created - 1} entrada(s) de prêmio criada(s) automaticamente."
      else
        "Movimentação registrada com sucesso!"
      end
      redirect_to result[:entries].first, notice: message
    else
      @errors = result[:errors]
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    result = ::BankrollEntryService.create_or_update_with_prize(@bankroll_entry, bankroll_entry_params)

    if result[:success]
      entries_count = result[:entries].count { |entry| entry.is_a?(BankrollEntry) }
      destroyed_count = result[:entries].count { |entry| entry.is_a?(Hash) && entry[:destroyed] }
      message = build_update_message(entries_count, destroyed_count)

      redirect_to @bankroll_entry, notice: message
    else
      @errors = result[:errors]
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @bankroll_entry.destroy
    redirect_to bankroll_entries_path, notice: 'Movimentação excluída com sucesso!'
  end

  private

  def set_bankroll_entry
    @bankroll_entry = current_user.bankroll_entries.find(params[:id])
  end

  def set_user_data
    @tournaments = current_user.tournaments.order(date: :desc).limit(20)
    @public_tournaments = Tournament.where(access_type: 'public').order(date: :desc).limit(10)
  end

  def bankroll_entry_params
    params.require(:bankroll_entry).permit(
      :amount, :entry_type, :description, :entry_date, :notes,
      :tournament_id, :position, :players_count, :prize_won
    )
  end

  def build_update_message(entries_count, destroyed_count)
    messages = ["Movimentação atualizada com sucesso!"]

    if entries_count > 1
      messages << "Entrada de prêmio criada/atualizada automaticamente."
    end

    if destroyed_count > 0
      messages << "Entrada de prêmio anterior removida."
    end

    messages.join(" ")
  end
end
