class CreateArticleKeywords < ActiveRecord::Migration[8.1]
  def change
    create_table :article_keywords do |t|
      t.references :article, null: false, foreign_key: true
      t.references :keyword, null: false, foreign_key: true

      t.timestamps
    end

    add_index :article_keywords, [ :article_id, :keyword_id ], unique: true
  end
end
