class CreateSeries < ActiveRecord::Migration[8.0]
  def change
    create_table :series do |t|
      t.string :name, null: false
      t.text :description
      t.datetime :start_date
      t.datetime :end_date
      t.string :status, default: 'upcoming'
      t.boolean :is_online, default: false
      t.string :location
      t.references :organization, foreign_key: true, null: true

      t.timestamps
    end

    add_index :series, :status
    add_index :series, [:start_date, :end_date]
  end
end
