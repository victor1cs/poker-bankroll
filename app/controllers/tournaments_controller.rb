class TournamentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_tournament, only: [:show, :edit, :update, :destroy]

  def index
    @tournaments = current_user.tournaments.includes(:bankroll_entries)
                               .order(date: :desc, created_at: :desc)

    # Filtros
    @tournaments = @tournaments.where('name ILIKE ?', "%#{params[:search]}%") if params[:search].present?
    @tournaments = @tournaments.where(access_type: params[:access_type]) if params[:access_type].present?
    @tournaments = @tournaments.where('date >= ?', params[:start_date]) if params[:start_date].present?
    @tournaments = @tournaments.where('date <= ?', params[:end_date]) if params[:end_date].present?

    # Estatísticas
    @total_tournaments = @tournaments.count
    @total_buy_ins = @tournaments.sum(:buy_in)
    @current_month_tournaments = @tournaments.where(date: Date.current.beginning_of_month..Date.current.end_of_month).count
  end

  def show
    @bankroll_entries = @tournament.bankroll_entries.where(user: current_user).order(:entry_type)
    @total_spent = @bankroll_entries.where(entry_type: 'tournament_buy_in').sum(&:amount)
    @total_won = @bankroll_entries.where(entry_type: 'tournament_prize').sum(&:amount)
    @net_result = @total_won - @total_spent
  end

  def new
    @tournament = current_user.tournaments.build
    @tournament.date = Date.current
    @tournament.access_type = 'user_private'
  end

  def create
    @tournament = current_user.tournaments.build(tournament_params)

    if @tournament.save
      redirect_to @tournament, notice: 'Torneio criado com sucesso!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @tournament.update(tournament_params)
      redirect_to @tournament, notice: 'Torneio atualizado com sucesso!'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @tournament.bankroll_entries.exists?
      redirect_to tournaments_path, alert: 'Não é possível excluir um torneio que possui movimentações associadas.'
    else
      @tournament.destroy
      redirect_to tournaments_path, notice: 'Torneio excluído com sucesso!'
    end
  end

  private

  def set_tournament
    @tournament = current_user.tournaments.find(params[:id])
  end

  def tournament_params
    params.require(:tournament).permit(
      :name, :buy_in, :date, :local, :access_type,
      :players_count, :tournament_type, :game_type, :format, :status, :prize_won
    )
  end
end
