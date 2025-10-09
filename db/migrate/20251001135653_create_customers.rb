class CreateCustomers < ActiveRecord::Migration[8.0]
  def change
    create_table :customers do |t|
      t.references :lead, null: false, foreign_key: true, index: { unique: true }
      t.string :plan, null: false
      t.decimal :monthly_fee, precision: 10, scale: 2, null: false
      t.date :start_date, null: false
      t.integer :status, default: 0, null: false
      t.date :end_date
      t.text :cancellation_reason

      t.timestamps
    end

    add_index :customers, :status
    add_index :customers, :start_date
  end
end
