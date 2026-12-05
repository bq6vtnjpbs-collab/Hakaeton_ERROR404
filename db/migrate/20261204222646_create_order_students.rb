class CreateOrderStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :order_students do |t|
      t.index [:order_id, :user_id], unique: true
      t.references :order, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
