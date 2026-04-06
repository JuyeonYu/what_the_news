class CreateNewsSources < ActiveRecord::Migration[8.1]
  def change
    create_table :news_sources do |t|
      t.references :user, null: true, foreign_key: true
      t.string :name, null: false
      t.string :url, null: false
      t.integer :source_type, default: 0, null: false
      t.boolean :enabled, default: true, null: false

      t.timestamps
    end

    add_index :news_sources, :source_type
    add_index :news_sources, :enabled
  end
end
