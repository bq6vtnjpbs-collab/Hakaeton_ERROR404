class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.text :order_number
      t.datetime :issued_at
      t.integer :gratitude_level

      t.timestamps
    end
  end
end
