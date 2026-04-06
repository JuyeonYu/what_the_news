# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_06_154842) do
  create_table "alerts", force: :cascade do |t|
    t.integer "alert_type", default: 0, null: false
    t.datetime "created_at", null: false
    t.boolean "enabled", default: true, null: false
    t.string "endpoint"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["alert_type"], name: "index_alerts_on_alert_type"
    t.index ["user_id"], name: "index_alerts_on_user_id"
  end

  create_table "article_keywords", force: :cascade do |t|
    t.integer "article_id", null: false
    t.datetime "created_at", null: false
    t.integer "keyword_id", null: false
    t.datetime "updated_at", null: false
    t.index ["article_id", "keyword_id"], name: "index_article_keywords_on_article_id_and_keyword_id", unique: true
    t.index ["article_id"], name: "index_article_keywords_on_article_id"
    t.index ["keyword_id"], name: "index_article_keywords_on_keyword_id"
  end

  create_table "articles", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.integer "news_source_id", null: false
    t.datetime "published_at"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.string "url", null: false
    t.index ["news_source_id"], name: "index_articles_on_news_source_id"
    t.index ["published_at"], name: "index_articles_on_published_at"
    t.index ["url"], name: "index_articles_on_url", unique: true
  end

  create_table "keywords", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "enabled", default: true, null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id", "name"], name: "index_keywords_on_user_id_and_name", unique: true
    t.index ["user_id"], name: "index_keywords_on_user_id"
  end

  create_table "news_sources", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "enabled", default: true, null: false
    t.string "name", null: false
    t.integer "source_type", default: 0, null: false
    t.datetime "updated_at", null: false
    t.string "url", null: false
    t.integer "user_id"
    t.index ["enabled"], name: "index_news_sources_on_enabled"
    t.index ["source_type"], name: "index_news_sources_on_source_type"
    t.index ["user_id"], name: "index_news_sources_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "alerts", "users"
  add_foreign_key "article_keywords", "articles"
  add_foreign_key "article_keywords", "keywords"
  add_foreign_key "articles", "news_sources"
  add_foreign_key "keywords", "users"
  add_foreign_key "news_sources", "users"
end
