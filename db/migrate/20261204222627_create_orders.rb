class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :order_number
      t.date :issued_at
      t.references :criterion, null: false, foreign_key: true

      t.timestamps
    end
  end
end
