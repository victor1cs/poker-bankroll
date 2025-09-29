class AddTournamentFieldsToBankrollEntries < ActiveRecord::Migration[8.0]
  def change
    add_column :bankroll_entries, :position, :integer
    add_column :bankroll_entries, :players_count, :integer
    add_column :bankroll_entries, :prize_won, :decimal, precision: 10, scale: 2

    add_index :bankroll_entries, [:tournament_id, :entry_type]
  end
end