class CreateBankrollEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :bankroll_entries do |t|
      t.references :user, null: false, foreign_key: true
      t.references :bankroll, null: false, foreign_key: true
      t.bigint :tournament_id, null: true
      t.string :entry_type
      t.decimal :amount
      t.text :description
      t.datetime :entry_date
      t.text :notes
      t.string :status

      t.timestamps
    end

    add_index :bankroll_entries, [:user_id, :entry_date]
    add_index :bankroll_entries, [:bankroll_id, :created_at]
    add_index :bankroll_entries, :entry_type
    add_index :bankroll_entries, :status
    add_index :bankroll_entries, :tournament_id
  end
end
