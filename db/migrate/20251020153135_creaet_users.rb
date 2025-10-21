class CreaetUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :username, null: false
      t.string :password_digest, null: false
      t.string :full_name
      t.text :bio
      t.string :location
      t.string :website
      t.boolean :verified, default: false
      t.boolean :active, default: true
      t.datetime :last_seen_at
      t.timestamps
    end

    add_index :users, :email, unique: true
    add_index :users, :username, unique: true
  end
end
