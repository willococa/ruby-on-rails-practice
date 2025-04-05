class CreateFollowingRelationships < ActiveRecord::Migration[8.0]
  def change
    create_table :following_relationships do |t|
      t.references :follower, foreign_key: { to_table: :users }, null: false
      t.references :followed_user, foreign_key: { to_table: :users }, null: false

      t.timestamps
    end

    add_index :following_relationships, [:follower_id, :followed_user_id], unique: true, name: "index_following_on_follower_and_followed"
  end
end
