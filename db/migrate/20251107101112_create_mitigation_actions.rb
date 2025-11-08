class CreateMitigationActions < ActiveRecord::Migration[8.0]
  def change
    create_table :mitigation_actions do |t|
      t.references :risk, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description, null: false
      t.string :status, null: false, default: "pending"
      t.date :due_date, null: false
      t.references :assigned_to, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :mitigation_actions, :status
    add_index :mitigation_actions, :due_date
    add_index :mitigation_actions, [:risk_id, :status]
  end
end
