class CreateBookings < ActiveRecord::Migration[8.0]
  def change
    create_table :bookings do |t|
      t.references :lead, null: false, foreign_key: true
      t.date :scheduled_date, null: false
      t.time :scheduled_time
      t.integer :status, default: 0, null: false
      t.text :notes
      t.datetime :completed_at
      t.string :technician_name

      t.timestamps
    end
    
  
    add_index :bookings, :status
    add_index :bookings, :scheduled_date
    add_index :bookings, [:lead_id, :status]
  end
end




