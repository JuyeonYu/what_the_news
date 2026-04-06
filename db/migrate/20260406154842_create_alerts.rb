class CreateAlerts < ActiveRecord::Migration[8.1]
  def change
    create_table :alerts do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :alert_type, default: 0, null: false
      t.string :endpoint
      t.boolean :enabled, default: true, null: false

      t.timestamps
    end

    add_index :alerts, :alert_type
  end
end
