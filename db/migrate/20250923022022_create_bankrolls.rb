class CreateBankrolls < ActiveRecord::Migration[8.0]
  def change
    create_table :bankrolls do |t|
      t.references :user, null: false, foreign_key: true
      t.decimal :initial_amount
      t.decimal :current_balance
      t.string :currency
      t.text :notes

      t.timestamps
    end
  end
end
