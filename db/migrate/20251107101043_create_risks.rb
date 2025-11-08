class CreateRisks < ActiveRecord::Migration[8.0]
  def change
    create_table :risks do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.string :status, null: false, default: "identified"
      t.string :severity, null: false
      t.string :likelihood, null: false
      t.text :impact, null: false
      t.references :owner, null: false, foreign_key: { to_table: :users }
      t.references :category, null: false, foreign_key: true
      t.references :department, null: false, foreign_key: true

      t.timestamps
    end

    add_index :risks, :status
    add_index :risks, :severity
    add_index :risks, [:department_id, :status]
  end
end
