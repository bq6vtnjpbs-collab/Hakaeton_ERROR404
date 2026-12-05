class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :full_name
      t.string :login
      t.string :password_digest
      t.string :role
      t.string :group_name
      t.string :institute
      t.string :study_direction

      t.timestamps
    end
    add_index :users, :login, unique: true
  end
end
