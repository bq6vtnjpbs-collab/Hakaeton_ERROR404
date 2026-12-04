class CreateAuditLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_logs do |t|
      t.references :user_id, null: false, foreign_key: true
      t.string :action
      t.string :auditable_type
      t.references :auditable_id, null: false, foreign_key: true
      t.string :details

      t.timestamps
    end
  end
end
