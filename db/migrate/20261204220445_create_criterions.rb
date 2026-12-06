class CreateCriterions < ActiveRecord::Migration[8.1]
  def change
    create_table :criterions do |t|
      t.string :activity_area
      t.string :criterion_number
      t.string :name
      t.string :level
      t.string :scoring_type
      t.integer :points
      t.boolean :divide_by_authors, default: false, null: false
      t.text :required_documents

      t.timestamps
    end
  end
end
