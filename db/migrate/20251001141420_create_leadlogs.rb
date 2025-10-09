class CreateLeadlogs < ActiveRecord::Migration[8.0]
  def change
    create_table :leadlogs do |t|
      t.references :lead, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.text :content, null: false
      t.string :log_type 

      t.timestamps
    end

    add_index :leadlogs, :created_at
    add_index :leadlogs, [:lead_id, :created_at]
    add_index :leadlogs, :log_type
  end
end
