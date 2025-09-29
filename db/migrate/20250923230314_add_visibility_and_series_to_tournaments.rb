class AddVisibilityAndSeriesToTournaments < ActiveRecord::Migration[8.0]
  def change
    add_column :tournaments, :access_type, :string, default: 'user_private'

    add_reference :tournaments, :series, foreign_key: true, null: true
    add_reference :tournaments, :organization, foreign_key: true, null: true

    change_column_null :tournaments, :user_id, true

    add_index :tournaments, :access_type
    add_index :tournaments, [:access_type, :date]
  end
end
