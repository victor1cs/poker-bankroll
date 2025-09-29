class CreateTournaments < ActiveRecord::Migration[8.0]
  def change
    create_table :tournaments do |t|
      t.references :user, null: true, foreign_key: true
      t.string :name
      t.text :description
      t.string :local
      t.decimal :buy_in
      t.decimal :prize_pool
      t.integer :position
      t.integer :players_count
      t.datetime :date
      t.string :tournament_type
      t.string :game_type
      t.string :format
      t.string :status
      t.decimal :prize_won

      t.timestamps
    end

    add_index :tournaments, [:user_id, :date]
    add_index :tournaments, :tournament_type
    add_index :tournaments, :status
  end
end
