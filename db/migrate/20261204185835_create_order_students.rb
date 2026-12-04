class CreateOrderStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :order_students do |t|
      t.references :order_id, null: false, foreign_key: true
      t.references :user_id, null: false, foreign_key: true

      t.timestamps
    end
  end
end
