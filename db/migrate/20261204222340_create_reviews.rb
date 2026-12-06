class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.references :document, null: false, foreign_key: true
      t.references :validator, null: false, foreign_key: { to_table: :users }
      t.string :decision
      t.string :comment

      t.timestamps
    end
  end
end
