class CreateKeywords < ActiveRecord::Migration[8.1]
  def change
    create_table :keywords do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.boolean :enabled, default: true, null: false

      t.timestamps
    end

    add_index :keywords, [ :user_id, :name ], unique: true
  end
end
