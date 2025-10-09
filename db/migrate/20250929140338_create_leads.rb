class CreateLeads < ActiveRecord::Migration[8.0]
  def change
    create_table :leads do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :email, null: false
      t.string :phone, null: false
      t.references :building, null: false, foreign_key: true
      t.integer :stage, default: 0, null: false
      t.string :interested_plan, null: false
      t.datetime :created_at_stage
      t.text :additional_notes  

      t.timestamps
    end
    
    
    add_index :leads, [:building_id, :email], unique: true  # Un email por edificio
    add_index :leads, :stage                                # Para el Kanban
    add_index :leads, :created_at_stage                     # Para métricas de tiempo
    add_index :leads, :interested_plan                      # Para reportes por plan
  end
end