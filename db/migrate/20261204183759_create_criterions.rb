class CreateCriterions < ActiveRecord::Migration[8.1]
  def change
    create_table :criterions do |t|
      t.string :activity_area
      t.text :criterion_number
      t.string :name
      t.integer :level
      t.string :scoring_type
      t.integer :points
      t.boolean :divide_by_authors
      t.references :required_documents, null: false, foreign_key: true

      t.timestamps
    end
  end
end
