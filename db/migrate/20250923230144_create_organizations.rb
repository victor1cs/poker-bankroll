class CreateOrganizations < ActiveRecord::Migration[8.0]
  def change
    create_table :organizations do |t|
      t.string :name, null: false
      t.string :cnpj
      t.string :website
      t.string :email
      t.text :description
      t.string :organization_type

      t.timestamps
    end

    add_index :organizations, :cnpj, unique: true
    add_index :organizations, :name
    add_index :organizations, :organization_type
  end
end
