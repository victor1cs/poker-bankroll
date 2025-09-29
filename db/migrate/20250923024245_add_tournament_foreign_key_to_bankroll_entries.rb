class AddTournamentForeignKeyToBankrollEntries < ActiveRecord::Migration[8.0]
  def change
    add_foreign_key :bankroll_entries, :tournaments, column: :tournament_id
  end
end
