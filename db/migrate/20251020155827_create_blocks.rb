class CreateBlocks < ActiveRecord::Migration[8.0]
  def change
    create_table :blocks do |t|
      t.references :blocker, foreign_key: { to_table: :users }, null: false
      t.references :blocked, foreign_key: { to_table: :users }, null: false
      t.timestamps
    end

    add_index :blocks, [ :blocker_id, :blocked_id ], unique: true
  end
end
