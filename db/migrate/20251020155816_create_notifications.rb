class CreateNotifications < ActiveRecord::Migration[8.0]
  def change
    create_table :notifications do |t|
      t.references :user, foreign_key: true, null: false
      t.references :actor, foreign_key: { to_table: :users }
      t.string :notification_type, null: false
      t.references :notifiable, polymorphic: true
      t.boolean :read, default: false
      t.timestamps
    end

    add_index :notifications, [ :notifiable_type, :notifiable_id ]
    add_index :notifications, :read
    add_index :notifications, :created_at
  end
end
