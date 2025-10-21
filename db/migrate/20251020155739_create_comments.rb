class CreateComments < ActiveRecord::Migration[8.0]
  def change
    create_table :comments do |t|
      t.references :post, foreign_key: true, null: false
      t.references :user, foreign_key: true, null: false
      t.text :content, null: false
      t.integer :likes_count, default: 0
      t.timestamps
    end

    add_index :comments, :created_at
  end
end
