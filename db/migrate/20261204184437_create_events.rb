class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.references :campaign_id, null: false, foreign_key: true
      t.string :name
      t.datetime :submission_starts_at
      t.datetime :submission_ends_at
      t.integer :upload_window_days
      t.string :status

      t.timestamps
    end
  end
end
