class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.references :user, foreign_key: true, null: false
      t.text :content
      t.string :visibility, default: 'public'
      t.integer :likes_count, default: 0
      t.integer :comments_count, default: 0
      t.integer :shares_count, default: 0
      t.datetime :published_at
      t.timestamps
    end

    # add_index :posts, :user_id
    add_index :posts, :visibility
    add_index :posts, :published_at
  end
end
